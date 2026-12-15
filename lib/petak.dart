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

  /// Aturan 1: jumlah bacaan pH berturut-turut di luar batas yang membuat
  /// petak berstatus bahaya.
  static const int batasPhBerturut = 2;

  /// Aturan 2: jumlah bacaan oksigen berturut-turut yang sudah pulih sebelum
  /// aerator yang menyala otomatis boleh dimatikan.
  static const int batasPulih = 2;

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
  final Set<String> _alatBermasalah = {};
  int _phLuarBerturut = 0;
  int _oksigenPulihBerturut = 0;
  bool _aeratorOtomatis = false;

  /// Salinan seluruh bacaan petak, dari yang paling lama.
  List<Bacaan> get riwayat => List.unmodifiable(_riwayat);

  /// Pengenal alat ukur yang saat ini ditandai bermasalah.
  Set<String> get alatBermasalah => Set.unmodifiable(_alatBermasalah);

  /// Bacaan terbaru untuk [besaran], atau null jika belum ada.
  Bacaan? bacaanTerkini(Besaran besaran) => _terkini[besaran];

  /// Mencatat [bacaan] ke riwayat dan menerapkan aturan pH dan oksigen.
  ///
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
    switch (bacaan.besaran) {
      case Besaran.ph:
        _perbaruiHitunganPh(bacaan.nilai);
      case Besaran.oksigen:
        _terapkanAturanOksigen(bacaan.nilai);
      case Besaran.suhu:
        break;
    }
  }

  void _perbaruiHitunganPh(double nilai) {
    final diLuar = nilai < komoditas.phMin || nilai > komoditas.phMax;
    _phLuarBerturut = diLuar ? _phLuarBerturut + 1 : 0;
  }

  void _terapkanAturanOksigen(double nilai) {
    if (komoditas.oksigenKurang(nilai)) {
      _oksigenPulihBerturut = 0;
      _aeratorOtomatis = true;
      aerator.aktifkan();
      catat('Oksigen di bawah ambang, aerator ${aerator.id} diaktifkan');
    } else {
      _oksigenPulihBerturut++;
    }
  }

  /// Mematikan aerator.
  ///
  /// Melempar [AturanDilanggarException] jika oksigen terkini masih di bawah
  /// ambang, atau jika aerator menyala otomatis dan oksigen belum pulih
  /// selama [batasPulih] bacaan berturut-turut.
  void matikanAerator() {
    final oksigen = _terkini[Besaran.oksigen];
    if (oksigen != null && komoditas.oksigenKurang(oksigen.nilai)) {
      throw AturanDilanggarException(
        aturan: 'Aerator wajib aktif selama oksigen di bawah ambang',
        idPetak: id,
      );
    }
    if (_aeratorOtomatis && _oksigenPulihBerturut < batasPulih) {
      throw AturanDilanggarException(
        aturan: 'Aerator baru boleh dimatikan setelah oksigen pulih '
            '$batasPulih bacaan berturut-turut',
        idPetak: id,
      );
    }
    aerator.nonaktifkan();
    _aeratorOtomatis = false;
    catat('Aerator ${aerator.id} dinonaktifkan');
  }

  /// Aturan 3: menandai alat [idAlat] bermasalah. Bacaan alat itu tidak
  /// dipakai untuk menilai petak.
  void tandaiAlatBermasalah(String idAlat) {
    if (_alatBermasalah.add(idAlat)) {
      catat('Alat $idAlat ditandai bermasalah');
    }
  }

  /// Mencabut tanda bermasalah dari alat [idAlat] setelah alat merespons lagi.
  void pulihkanAlat(String idAlat) {
    if (_alatBermasalah.remove(idAlat)) {
      catat('Alat $idAlat pulih');
    }
  }

  Bacaan? _terkiniValid(Besaran besaran) {
    final bacaan = _terkini[besaran];
    if (bacaan == null || _alatBermasalah.contains(bacaan.idAlat)) {
      return null;
    }
    return bacaan;
  }

  /// Menilai kondisi petak dari bacaan terkini yang berasal dari alat sehat.
  ///
  /// Bahaya jika oksigen di bawah ambang, atau pH di luar batas selama
  /// [batasPhBerturut] bacaan berturut-turut. Waspada jika suhu atau pH keluar
  /// dari batas, atau ada alat bermasalah. Selain itu aman.
  KondisiPetak nilai() {
    final oksigen = _terkiniValid(Besaran.oksigen);
    if (oksigen != null && komoditas.oksigenKurang(oksigen.nilai)) {
      return KondisiPetak.bahaya;
    }
    final ph = _terkiniValid(Besaran.ph);
    if (ph != null && _phLuarBerturut >= batasPhBerturut) {
      return KondisiPetak.bahaya;
    }
    var kondisi = _alatBermasalah.isEmpty
        ? KondisiPetak.aman
        : KondisiPetak.waspada;
    final suhu = _terkiniValid(Besaran.suhu);
    if (suhu != null &&
        (suhu.nilai < komoditas.suhuMin || suhu.nilai > komoditas.suhuMax)) {
      kondisi = KondisiPetak.waspada;
    }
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