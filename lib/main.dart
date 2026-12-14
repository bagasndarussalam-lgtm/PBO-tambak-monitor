// ignore_for_file: avoid_print

import 'aerator.dart';
import 'alat_ukur.dart';
import 'jadwal_kalibrasi.dart';
import 'komoditas.dart';
import 'laporan_tambak.dart';
import 'layanan_monitoring.dart';
import 'notifikator_konsol.dart';
import 'petak.dart';
import 'pompa.dart';
import 'registry.dart';
import 'sensor_oksigen.dart';
import 'sensor_ph.dart';
import 'sensor_suhu.dart';

/// Demonstrasi otomatis monitoring kualitas air tambak.
Future<void> main() async {
  final p1 = Petak(
    id: 'P1',
    nama: 'Petak Udang A',
    komoditas: Komoditas.udang(),
    aerator: Aerator(id: 'AE1'),
    pompa: Pompa(id: 'PO1'),
  );

  final p2 = Petak(
    id: 'P2',
    nama: 'Petak Bandeng B',
    komoditas: Komoditas.bandeng(),
    aerator: Aerator(id: 'AE2'),
  );

  final registry = Registry<Petak>()
    ..tambah(p1)
    ..tambah(p2);

  final alatPerPetak = <String, List<AlatUkur>>{
    'P1': [
      SensorSuhu(id: 'S1'),
      SensorPh(id: 'PH1'),
      SensorOksigen(id: 'O1', nilaiDasar: 2.5),
    ],
    'P2': [
      SensorSuhu(id: 'S2', nilaiDasar: 29),
      SensorPh(id: 'PH2', tunda: const Duration(seconds: 2)),
      SensorOksigen(id: 'O2'),
    ],
  };

  final jadwalKalibrasi = JadwalKalibrasi(batasBacaan: 2);

  final layanan = LayananMonitoring(
    registry: registry,
    alatPerPetak: alatPerPetak,
    notifikator: NotifikatorKonsol(),
    batasWaktu: const Duration(milliseconds: 500),
    jadwalKalibrasi: jadwalKalibrasi,
  );

  var nomor = 0;

  await for (final hasil in layanan.pantau(
    jumlahSiklus: 3,
    jeda: const Duration(milliseconds: 200),
  )) {
    nomor++;

    print(
      'Siklus $nomor: ${hasil.berhasil.length} berhasil, '
      '${hasil.gagal.length} gagal',
    );
  }

  print(LaporanTambak().susun(registry.semua));
}
