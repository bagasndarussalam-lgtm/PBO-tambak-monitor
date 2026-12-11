import 'identitas.dart';
import 'tambak_exception.dart';

/// Penyimpanan objek ber-[Identitas] yang bisa dicari berdasarkan id.
class Registry<T extends Identitas> {
  final Map<String, T> _isi = {};

  /// Jumlah objek tersimpan.
  int get jumlah => _isi.length;

  /// Semua objek tersimpan, sesuai urutan dimasukkan.
  Iterable<T> get semua => _isi.values;

  /// Menyimpan [item]. Melempar [ArgumentError] jika id sudah dipakai.
  void tambah(T item) {
    if (_isi.containsKey(item.id)) {
      throw ArgumentError.value(item.id, 'item.id', 'sudah terdaftar');
    }
    _isi[item.id] = item;
  }

  /// Mencari objek dengan [id].
  ///
  /// Melempar [DataTidakDitemukanException] jika tidak ada.
  T cari(String id) {
    final item = _isi[id];
    if (item == null) {
      throw DataTidakDitemukanException(jenisData: '$T', kunci: id);
    }
    return item;
  }
}
