import 'aerator.dart';
import 'bacaan.dart';
import 'besaran.dart';
import 'identitas.dart';
import 'komoditas.dart';
import 'kondisi_petak.dart';
import 'loggable.dart';
import 'pompa.dart';
import 'tambak_exception.dart';

/// Satu petak tambak dengan komoditas, peralatan, dan riwayat bacaan.
///
/// Urutan alaminya dari kondisi terburuk, agar laporan petak yang perlu
/// perhatian tinggal diurutkan dengan `sort()`.
class Petak with Loggable implements Identitas, Comparable<Petak> {
  /// Membuat petak dengan [komoditas] dan [aerator]. [pompa] boleh kosong.
  Petak({
    required this.id,
    required this.nama,
    required this.komoditas,
    required this.aerator,
    this.pompa,
  });

  @override
  final String id;

  /// Nama petak.
  final String nama;

  /// Komoditas yang dibudidayakan, penentu ambang kualitas air.
  final Komoditas komoditas;

  /// Aerator milik petak ini.
  final Aerator aerator;

  /// Pompa milik petak ini, jika ada.
  final Pompa? pompa;

  final Map<Besaran, Bacaan> _terkini = {};
  final List<Bacaan> _riwayat = [];

  /// Salinan seluruh bacaan petak, dari yang paling lama.
  List<Bacaan> get riwayat => List.unmodifiable(_riwayat);

  /// Bacaan terbaru untuk [besaran], atau null jika belum ada.
  Bacaan? bacaanTerkini(Besaran besaran) => _terkini[besaran];

  /// Mencatat [bacaan] ke riwayat dan menerapkan aturan oksigen.
  ///
  /// Jika oksigen terlarut di bawah ambang komoditas, aerator wajib aktif.
  /// Melempar [ArgumentError] jika [bacaan] bukan milik petak ini.
  void catatBacaan(Bacaan bacaan) {
    if (bacaan.idPetak != id) {
      throw ArgumentError.value(
        bacaan.idPetak,
        'bacaan.idPetak',
        'bukan bacaan petak $id',
      );
    }
    _riwayat.add(bacaan);
    _terkini[bacaan.besaran] = bacaan;
    catat('Bacaan $bacaan');
    if (bacaan.besaran == Besaran.oksigen &&
        komoditas.oksigenKurang(bacaan.nilai)) {
      aerator.aktifkan();
      catat('Oksigen di bawah ambang, aerator ${aerator.id} diaktifkan');
    }
  }

  /// Mematikan aerator, kecuali oksigen terkini masih di bawah ambang.
  ///
  /// Melempar [AturanDilanggarException] jika oksigen masih kurang.
  void matikanAerator() {
    final oksigen = _terkini[Besaran.oksigen];
    if (oksigen != null && komoditas.oksigenKurang(oksigen.nilai)) {
      throw AturanDilanggarException(
        aturan: 'Aerator wajib aktif selama oksigen di bawah ambang',
        idPetak: id,
      );
    }
    aerator.nonaktifkan();
    catat('Aerator ${aerator.id} dinonaktifkan');
  }

  /// Menilai kondisi petak dari bacaan terkini.
  KondisiPetak nilai() {
    final oksigen = _terkini[Besaran.oksigen];
    if (oksigen != null && komoditas.oksigenKurang(oksigen.nilai)) {
      return KondisiPetak.bahaya;
    }
    var kondisi = KondisiPetak.aman;
    final suhu = _terkini[Besaran.suhu];
    if (suhu != null &&
        (suhu.nilai < komoditas.suhuMin || suhu.nilai > komoditas.suhuMax)) {
      kondisi = KondisiPetak.waspada;
    }
    final ph = _terkini[Besaran.ph];
    if (ph != null &&
        (ph.nilai < komoditas.phMin || ph.nilai > komoditas.phMax)) {
      kondisi = KondisiPetak.waspada;
    }
    return kondisi;
  }

  /// Urutan alami: kondisi paling buruk lebih dulu.
  @override
  int compareTo(Petak other) => other.nilai().index.compareTo(nilai().index);

  @override
  String toString() => 'Petak($id, ${komoditas.nama})';
}
