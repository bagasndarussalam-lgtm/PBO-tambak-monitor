/// Jenis komoditas tambak beserta ambang batas kualitas airnya.
class Komoditas {
  /// Komoditas udang dengan ambang bawaan.
  Komoditas.udang()
    : nama = 'Udang',
      suhuMin = 28,
      suhuMax = 32,
      _oksigenMin = 4,
      _phMin = 7.5,
      _phMax = 8.5;

  /// Komoditas bandeng dengan ambang bawaan.
  Komoditas.bandeng()
    : nama = 'Bandeng',
      suhuMin = 26,
      suhuMax = 32,
      _oksigenMin = 3,
      _phMin = 7.0,
      _phMax = 8.5;

  /// Nama komoditas.
  final String nama;

  /// Batas bawah suhu air yang baik (°C).
  final double suhuMin;

  /// Batas atas suhu air yang baik (°C).
  final double suhuMax;

  double _oksigenMin;
  double _phMin;
  double _phMax;

  /// Ambang oksigen terlarut minimum (mg/L).
  double get oksigenMin => _oksigenMin;

  /// Mengubah ambang oksigen terlarut minimum (mg/L).
  ///
  /// Melempar [ArgumentError] jika [nilai] tidak di antara 0 dan 20.
  set oksigenMin(double nilai) {
    if (nilai <= 0 || nilai > 20) {
      throw ArgumentError.value(nilai, 'oksigenMin', 'harus 0 < nilai <= 20');
    }
    _oksigenMin = nilai;
  }

  /// Batas bawah pH yang baik.
  double get phMin => _phMin;

  /// Batas atas pH yang baik.
  double get phMax => _phMax;

  /// Lebar rentang pH yang baik (dihitung dari batas bawah dan atas).
  double get lebarRentangPh => _phMax - _phMin;

  /// Mengubah rentang pH yang baik.
  ///
  /// Melempar [ArgumentError] jika rentang tidak berada di 0 sampai 14
  /// atau jika [min] tidak lebih kecil dari [max].
  void ubahRentangPh(double min, double max) {
    if (min < 0 || max > 14 || min >= max) {
      throw ArgumentError('Rentang pH tidak valid: $min sampai $max');
    }
    _phMin = min;
    _phMax = max;
  }

  /// Apakah [oksigen] (mg/L) berada di bawah ambang komoditas ini.
  bool oksigenKurang(double oksigen) => oksigen < _oksigenMin;

  @override
  String toString() => 'Komoditas($nama)';
}
