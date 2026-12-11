import 'identitas.dart';
import 'loggable.dart';

/// Induk semua peralatan penanganan air tambak.
abstract class Peralatan with Loggable implements Identitas {
  /// Membuat peralatan dengan pengenal [id] dan [nama].
  Peralatan({required this.id, required this.nama});

  @override
  final String id;

  /// Nama peralatan.
  final String nama;

  bool _aktif = false;

  /// Apakah peralatan sedang aktif.
  bool get aktif => _aktif;

  /// Mengaktifkan peralatan dan mencatatnya. Tidak berbuat apa-apa jika
  /// sudah aktif.
  void aktifkan() {
    if (_aktif) return;
    _aktif = true;
    catat('$nama ($id) diaktifkan');
  }

  /// Menonaktifkan peralatan dan mencatatnya. Tidak berbuat apa-apa jika
  /// sudah nonaktif.
  void nonaktifkan() {
    if (!_aktif) return;
    _aktif = false;
    catat('$nama ($id) dinonaktifkan');
  }

  /// Deskripsi singkat peralatan untuk laporan.
  String deskripsi();

  @override
  String toString() => '$runtimeType($id)';
}
