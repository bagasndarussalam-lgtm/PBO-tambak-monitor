/// Kemampuan alat ukur untuk dikalibrasi terhadap nilai acuan.
///
/// Hanya diterapkan pada alat yang memang bisa dikalibrasi.
abstract interface class BisaDikalibrasi {
  /// Koreksi yang ditambahkan ke setiap hasil ukur.
  double get koreksi;

  /// Menghitung koreksi baru dari [nilaiAcuan] dan [nilaiTerbaca].
  void kalibrasi({required double nilaiAcuan, required double nilaiTerbaca});
}
