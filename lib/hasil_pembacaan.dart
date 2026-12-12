import 'bacaan.dart';
import 'tambak_exception.dart';

/// Hasil satu putaran pembacaan: yang berhasil dan yang gagal.
class HasilPembacaan {
  final List<Bacaan> _berhasil = [];
  final List<TambakException> _gagal = [];

  /// Bacaan yang berhasil diperoleh.
  List<Bacaan> get berhasil => List.unmodifiable(_berhasil);

  /// Kegagalan yang terjadi selama putaran ini.
  List<TambakException> get gagal => List.unmodifiable(_gagal);

  /// Mencatat [bacaan] yang berhasil.
  void tambahBerhasil(Bacaan bacaan) => _berhasil.add(bacaan);

  /// Mencatat [kegagalan] yang terjadi.
  void tambahGagal(TambakException kegagalan) => _gagal.add(kegagalan);
}
