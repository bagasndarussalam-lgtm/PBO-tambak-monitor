/// Pengirim peringatan. Layanan hanya bergantung pada abstraksi ini.
abstract interface class Notifikator {
  /// Mengirim [pesan] peringatan.
  void kirim(String pesan);
}
