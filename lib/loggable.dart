/// Kemampuan mencatat riwayat kejadian dengan penanda waktu.
///
/// Dipakai oleh beberapa kelas yang sama-sama perlu riwayat tindakan.
mixin Loggable {
  final List<String> _catatan = [];

  /// Salinan riwayat kejadian, dari yang paling lama.
  List<String> get catatan => List.unmodifiable(_catatan);

  /// Menambahkan [pesan] ke riwayat dengan waktu sekarang.
  void catat(String pesan) {
    _catatan.add('${DateTime.now().toIso8601String()} $pesan');
  }
}
