import 'notifikator.dart';

/// Notifikator untuk pengujian: menyimpan pesan, tidak menampilkan apa pun.
class NotifikatorPalsu implements Notifikator {
  final List<String> _terkirim = [];

  /// Pesan yang sudah dikirim, dari yang paling lama.
  List<String> get terkirim => List.unmodifiable(_terkirim);

  @override
  void kirim(String pesan) => _terkirim.add(pesan);
}
