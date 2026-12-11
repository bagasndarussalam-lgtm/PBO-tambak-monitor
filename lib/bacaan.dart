import 'besaran.dart';

/// Satu bacaan dari sebuah alat ukur pada sebuah petak.
///
/// Urutan alaminya mengikuti waktu pencatatan, dari yang paling lama.
class Bacaan implements Comparable<Bacaan> {
  /// Membuat bacaan. Jika [waktu] kosong, dipakai waktu sekarang.
  Bacaan({
    required this.idPetak,
    required this.idAlat,
    required this.besaran,
    required this.nilai,
    DateTime? waktu,
  }) : waktu = waktu ?? DateTime.now();

  /// Kode petak tempat bacaan diambil.
  final String idPetak;

  /// Kode alat ukur yang menghasilkan bacaan.
  final String idAlat;

  /// Besaran yang diukur.
  final Besaran besaran;

  /// Nilai hasil pengukuran.
  final double nilai;

  /// Waktu bacaan dicatat.
  final DateTime waktu;

  @override
  int compareTo(Bacaan other) => waktu.compareTo(other.waktu);

  @override
  String toString() =>
      '$idPetak/${besaran.label}: $nilai ${besaran.satuan}'.trimRight();
}
