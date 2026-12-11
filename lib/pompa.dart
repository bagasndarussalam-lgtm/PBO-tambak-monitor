import 'peralatan.dart';

/// Pompa untuk mengganti atau mengalirkan air petak.
class Pompa extends Peralatan {
  /// Membuat pompa dengan pengenal [id] dan kapasitas [kapasitasLpm].
  Pompa({required super.id, this.kapasitasLpm = 100}) : super(nama: 'Pompa');

  /// Kapasitas aliran pompa (liter per menit).
  final double kapasitasLpm;

  @override
  String deskripsi() =>
      'Pompa $id, $kapasitasLpm L/menit, ${aktif ? 'aktif' : 'nonaktif'}';
}
