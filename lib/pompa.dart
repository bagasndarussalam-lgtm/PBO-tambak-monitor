import 'bisa_diatur.dart';
import 'peralatan.dart';

/// Pompa untuk mengganti atau mengalirkan air petak. Tingkat kerjanya
/// bisa diatur.
class Pompa extends Peralatan implements BisaDiatur {
  /// Membuat pompa dengan pengenal [id] dan kapasitas [kapasitasLpm].
  Pompa({required super.id, this.kapasitasLpm = 100}) : super(nama: 'Pompa');

  /// Kapasitas aliran pompa pada tingkat 100 persen (liter per menit).
  final double kapasitasLpm;

  double _tingkat = 100;

  @override
  double get tingkat => _tingkat;

  /// Aliran sebenarnya pada tingkat kerja saat ini (liter per menit).
  double get aliranLpm => kapasitasLpm * _tingkat / 100;

  /// Mengatur tingkat kerja pompa menjadi [persen].
  ///
  /// Melempar [ArgumentError] jika [persen] di luar 0 sampai 100.
  @override
  void atur(double persen) {
    if (persen < 0 || persen > 100) {
      throw ArgumentError.value(persen, 'persen', 'harus 0 sampai 100');
    }
    _tingkat = persen;
    catat('Pompa $id diatur ke $persen%');
  }

  @override
  String deskripsi() =>
      'Pompa $id, $aliranLpm L/menit, ${aktif ? 'aktif' : 'nonaktif'}';
}
