import 'bacaan.dart';
import 'besaran.dart';
import 'tambak_exception.dart';

/// Induk semua alat ukur kualitas air.
///
/// Subclass cukup mengisi [ukur]. Pencatatan kegagalan dan penolakan
/// bacaan di luar rentang fisik ditangani di [baca].
abstract class AlatUkur {
  /// Membuat alat ukur dengan pengenal [id] untuk [besaran] tertentu.
  AlatUkur({required this.id, required this.besaran});

  /// Jumlah kegagalan berturut-turut sebelum alat ditandai bermasalah.
  static const int batasGagal = 3;

  /// Pengenal unik alat ukur.
  final String id;

  /// Besaran yang diukur alat ini.
  final Besaran besaran;

  int _gagalBerturut = 0;

  /// Jumlah kegagalan berturut-turut sampai saat ini.
  int get gagalBerturut => _gagalBerturut;

  /// Apakah alat sudah gagal merespons [batasGagal] kali berturut-turut.
  bool get bermasalah => _gagalBerturut >= batasGagal;

  /// Mengambil nilai mentah dari alat, dengan simulasi waktu tunggu.
  ///
  /// Melempar [Exception] jika alat tidak merespons.
  Future<double> ukur();

  /// Membaca alat untuk petak [idPetak] dan mengembalikan [Bacaan] valid.
  ///
  /// Jika [batasWaktu] diberikan dan alat lebih lambat dari itu, hal ini
  /// dihitung sebagai kegagalan merespons.
  ///
  /// Melempar [AlatGagalException] jika alat tidak merespons, dan
  /// [BacaanTidakValidException] jika nilainya di luar rentang fisik.
  Future<Bacaan> baca(String idPetak, {Duration? batasWaktu}) async {
    final double nilai;
    try {
      final pengukuran = ukur();
      nilai = batasWaktu == null
          ? await pengukuran
          : await pengukuran.timeout(batasWaktu);
    } on Exception {
      _gagalBerturut++;
      throw AlatGagalException(idAlat: id, kegagalanBerturut: _gagalBerturut);
    }
    _gagalBerturut = 0;
    besaran.periksa(nilai);
    return Bacaan(idPetak: idPetak, idAlat: id, besaran: besaran, nilai: nilai);
  }

  @override
  String toString() => '$runtimeType($id)';
}
