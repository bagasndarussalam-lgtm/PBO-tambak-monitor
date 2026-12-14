import 'alat_ukur.dart';
import 'analis_tren.dart';
import 'besaran.dart';
import 'hasil_pembacaan.dart';
import 'jadwal_kalibrasi.dart';
import 'kondisi_petak.dart';
import 'notifikator.dart';
import 'petak.dart';
import 'registry.dart';
import 'tambak_exception.dart';

/// Membaca seluruh alat ukur di semua petak dan memantau kondisinya.
class LayananMonitoring {
  /// Membuat layanan monitoring dengan registry, alat, dan notifikator.
  LayananMonitoring({
    required this.registry,
    required this.alatPerPetak,
    required this.notifikator,
    this.batasWaktu = const Duration(seconds: 1),
    AnalisTren? analisTren,
    JadwalKalibrasi? jadwalKalibrasi,
  }) : analisTren = analisTren ?? AnalisTren(),
       jadwalKalibrasi = jadwalKalibrasi ?? JadwalKalibrasi();

  /// Daftar petak yang dipantau.
  final Registry<Petak> registry;

  /// Alat ukur milik setiap petak.
  final Map<String, List<AlatUkur>> alatPerPetak;

  /// Pengirim peringatan.
  final Notifikator notifikator;

  /// Batas waktu pembacaan sensor.
  final Duration batasWaktu;

  /// Penganalisis tren oksigen.
  final AnalisTren analisTren;

  /// Pengelola jadwal kalibrasi.
  final JadwalKalibrasi jadwalKalibrasi;

  /// Membaca semua alat di semua petak secara bersamaan.
  ///
  /// Kegagalan satu alat tidak menghentikan pembacaan alat lainnya.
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

  /// Membaca satu alat dan menyimpan hasilnya.
  Future<void> _bacaSatu(
    Petak petak,
    AlatUkur alat,
    HasilPembacaan hasil,
  ) async {
    try {
      final bacaan = await alat.baca(petak.id, batasWaktu: batasWaktu);

      petak.catatBacaan(bacaan);
      jadwalKalibrasi.catatBacaan(alat);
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

  /// Memeriksa kondisi petak, tren oksigen, dan jadwal kalibrasi.
  void periksaPetak() {
    for (final petak in registry.semua) {
      // Memeriksa kondisi kualitas air.
      if (petak.nilai() == KondisiPetak.bahaya) {
        notifikator.kirim(
          'BAHAYA di ${petak.nama} (${petak.komoditas.nama}), aerator '
          '${petak.aerator.aktif ? 'aktif' : 'nonaktif'}',
        );
      }

      // Mengambil riwayat bacaan oksigen saja.
      final riwayatOksigen = petak.riwayat
          .where((bacaan) => bacaan.besaran == Besaran.oksigen)
          .toList();

      // Memeriksa apakah tren oksigen mengalami penurunan.
      if (analisTren.oksigenMenurun(riwayatOksigen)) {
        notifikator.kirim(
          'Peringatan dini: tren oksigen menurun di ${petak.nama}',
        );
      }

      // Memeriksa alat yang sudah waktunya dikalibrasi.
      for (final alat in alatPerPetak[petak.id] ?? const <AlatUkur>[]) {
        if (jadwalKalibrasi.perluKalibrasi(alat)) {
          notifikator.kirim(
            'Alat ${alat.id} di ${petak.nama} perlu dikalibrasi',
          );
        }
      }
    }
  }

  /// Memantau berulang sebanyak [jumlahSiklus] kali dengan jeda tertentu.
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
