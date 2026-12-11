import 'peralatan.dart';

/// Aerator yang menambah oksigen terlarut di petak.
class Aerator extends Peralatan {
  /// Membuat aerator dengan pengenal [id] dan daya [dayaWatt].
  Aerator({required super.id, this.dayaWatt = 500}) : super(nama: 'Aerator');

  /// Daya listrik aerator (watt).
  final double dayaWatt;

  @override
  String deskripsi() =>
      'Aerator $id, $dayaWatt W, ${aktif ? 'aktif' : 'nonaktif'}';
}
