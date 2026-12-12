// ignore_for_file: avoid_print

import 'notifikator.dart';

/// Notifikator yang menampilkan peringatan di konsol.
class NotifikatorKonsol implements Notifikator {
  @override
  void kirim(String pesan) {
    print('[PERINGATAN] $pesan');
  }
}
