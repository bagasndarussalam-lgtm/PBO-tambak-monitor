import 'alat_ukur.dart';
import 'bisa_dikalibrasi.dart';

/// Menghitung kapan alat yang bisa dikalibrasi perlu dikalibrasi ulang.
///
/// Alat yang tidak mengimplementasikan [BisaDikalibrasi], seperti sensor
/// suhu, tidak pernah dijadwalkan.
class JadwalKalibrasi {
  /// Membuat jadwal. Alat perlu kalibrasi setelah [batasBacaan] bacaan
  /// berhasil sejak kalibrasi terakhir.
  JadwalKalibrasi({this.batasBacaan = 20}) : assert(batasBacaan > 0);

  /// Jumlah bacaan berhasil sebelum alat perlu dikalibrasi.
  final int batasBacaan;

  final Map<String, int> _hitungan = {};

  /// Mencatat satu bacaan berhasil dari [alat].
  void catatBacaan(AlatUkur alat) {
    if (alat is BisaDikalibrasi) {
      _hitungan[alat.id] = bacaanSejakKalibrasi(alat.id) + 1;
    }
  }

  /// Jumlah bacaan berhasil dari alat [idAlat] sejak kalibrasi terakhir.
  int bacaanSejakKalibrasi(String idAlat) => _hitungan[idAlat] ?? 0;

  /// Apakah [alat] sudah waktunya dikalibrasi.
  bool perluKalibrasi(AlatUkur alat) =>
      alat is BisaDikalibrasi && bacaanSejakKalibrasi(alat.id) >= batasBacaan;

  /// Alat dari [daftar] yang perlu dikalibrasi.
  List<AlatUkur> yangPerluKalibrasi(Iterable<AlatUkur> daftar) =>
      daftar.where(perluKalibrasi).toList();

  /// Menandai alat [idAlat] sudah dikalibrasi, sehingga hitungan kembali 0.
  void tandaiSudahKalibrasi(String idAlat) {
    _hitungan[idAlat] = 0;
  }
}
