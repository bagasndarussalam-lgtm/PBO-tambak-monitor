import 'bacaan.dart';
import 'besaran.dart';

/// Mendeteksi kecenderungan bacaan sebelum melewati ambang.
class AnalisTren {
  /// Membuat analis. Tren menurun dikenali dari [jumlahBacaan] bacaan
  /// oksigen terakhir yang nilainya terus turun.
  AnalisTren({this.jumlahBacaan = 3}) : assert(jumlahBacaan >= 2);

  /// Jumlah bacaan terakhir yang diperiksa.
  final int jumlahBacaan;

  /// Apakah [jumlahBacaan] bacaan oksigen terakhir dalam [riwayat] terus
  /// menurun.
  bool oksigenMenurun(Iterable<Bacaan> riwayat) {
    final nilai = riwayat
        .where((b) => b.besaran == Besaran.oksigen)
        .map((b) => b.nilai)
        .toList();
    if (nilai.length < jumlahBacaan) {
      return false;
    }
    final akhir = nilai.sublist(nilai.length - jumlahBacaan);
    for (var i = 1; i < akhir.length; i++) {
      if (akhir[i] >= akhir[i - 1]) {
        return false;
      }
    }
    return true;
  }
}
