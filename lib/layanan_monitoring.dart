import 'alat_ukur.dart';
import 'hasil_pembacaan.dart';
import 'kondisi_petak.dart';
import 'notifikator.dart';
import 'petak.dart';
import 'registry.dart';
import 'tambak_exception.dart';

/// Membaca seluruh alat ukur di semua petak dan memantau kondisinya.
class LayananMonitoring {
  /// Membuat layanan. [notifikator] disuntikkan lewat constructor.
  LayananMonitoring({
    required this.registry,
    required this.alatPerPetak,
    required this.notifikator,
    this.batasWaktu = const Duration(seconds: 1),
  });

  /// Daftar petak yang dipantau.
  final Registry<Petak> registry;

  /// Alat ukur milik tiap petak, dengan id petak sebagai kunci.
  final Map<String, List<AlatUkur>> alatPerPetak;

  /// Pengirim peringatan (abstraksi).
  final Notifikator notifikator;

  /// Batas waktu tunggu untuk setiap alat ukur.
  final Duration batasWaktu;

  /// Membaca semua alat di semua petak secara bersamaan.
  ///
  /// Kegagalan satu alat tidak menghentikan alat lain.
  Future<HasilPembacaan> bacaSemua() async {
    final hasil = HasilPembacaan();
    final tugas = <Future<void>>[];
    for (final petak in registry.semua) {
      for (final alat in alatPerPetak[petak.id] ?? const <AlatUkur>[]) {
        tugas.add(_bacaSatu(petak, alat, hasil));
      }
    }
    await Future.wait(tugas);
    return hasil;
  }

  Future<void> _bacaSatu(
    Petak petak,
    AlatUkur alat,
    HasilPembacaan hasil,
  ) async {
    try {
      final bacaan = await alat.baca(petak.id, batasWaktu: batasWaktu);
      petak.catatBacaan(bacaan);
      hasil.tambahBerhasil(bacaan);
    } on AlatGagalException catch (e) {
      hasil.tambahGagal(e);
      if (alat.bermasalah) {
        notifikator.kirim(
          'Alat ${alat.id} di petak ${petak.id} ditandai bermasalah',
        );
      }
    } on TambakException catch (e) {
      hasil.tambahGagal(e);
    }
  }

  /// Mengirim peringatan untuk setiap petak yang berstatus bahaya.
  void periksaPetak() {
    for (final petak in registry.semua) {
      if (petak.nilai() == KondisiPetak.bahaya) {
        notifikator.kirim(
          'BAHAYA di ${petak.nama} (${petak.komoditas.nama}), aerator '
          '${petak.aerator.aktif ? 'aktif' : 'nonaktif'}',
        );
      }
    }
  }

  /// Memantau berulang sebanyak [jumlahSiklus] kali, dengan [jeda] antar
  /// siklus, dan mengalirkan hasil tiap siklus.
  Stream<HasilPembacaan> pantau({
    required int jumlahSiklus,
    Duration jeda = const Duration(seconds: 1),
  }) async* {
    for (var i = 0; i < jumlahSiklus; i++) {
      final hasil = await bacaSemua();
      periksaPetak();
      yield hasil;
      await Future<void>.delayed(jeda);
    }
  }
}
