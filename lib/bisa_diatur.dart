/// Kemampuan peralatan untuk diatur tingkat kerjanya (0 sampai 100 persen).
///
/// Hanya diterapkan pada peralatan yang tingkat kerjanya memang bisa diatur.
abstract interface class BisaDiatur {
  /// Tingkat kerja saat ini, dalam persen.
  double get tingkat;

  /// Mengatur tingkat kerja menjadi [persen].
  void atur(double persen);
}
