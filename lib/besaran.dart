import 'tambak_exception.dart';

/// Besaran kualitas air yang diukur, beserta satuan dan rentang fisiknya.
enum Besaran {
  /// Suhu air.
  suhu('Suhu', '°C', 0, 50),

  /// Derajat keasaman air.
  ph('pH', '', 0, 14),

  /// Oksigen terlarut dalam air.
  oksigen('Oksigen terlarut', 'mg/L', 0, 20);

  /// Membuat besaran dengan [label], [satuan], dan rentang fisik yang wajar.
  const Besaran(this.label, this.satuan, this.batasMin, this.batasMax);

  /// Nama yang ditampilkan di laporan.
  final String label;

  /// Satuan pengukuran.
  final String satuan;

  /// Batas bawah rentang fisik yang masuk akal.
  final double batasMin;

  /// Batas atas rentang fisik yang masuk akal.
  final double batasMax;

  /// Menolak [nilai] yang di luar rentang fisik yang masuk akal.
  ///
  /// Melempar [BacaanTidakValidException] jika [nilai] bukan angka atau
  /// berada di luar [batasMin] sampai [batasMax].
  void periksa(double nilai) {
    if (nilai.isNaN || nilai < batasMin || nilai > batasMax) {
      throw BacaanTidakValidException(
        besaran: label,
        nilai: nilai,
        batasMin: batasMin,
        batasMax: batasMax,
      );
    }
  }
}
