// ignore_for_file: avoid_print

import 'dart:async';

import 'package:tambak_monitor/aerator.dart';
import 'package:tambak_monitor/bacaan.dart';
import 'package:tambak_monitor/besaran.dart';
import 'package:tambak_monitor/komoditas.dart';
import 'package:tambak_monitor/layanan_monitoring.dart';
import 'package:tambak_monitor/notifikator_palsu.dart';
import 'package:tambak_monitor/petak.dart';
import 'package:tambak_monitor/pompa.dart';
import 'package:tambak_monitor/registry.dart';
import 'package:tambak_monitor/sensor_oksigen.dart';
import 'package:tambak_monitor/sensor_ph.dart';
import 'package:tambak_monitor/sensor_suhu.dart';
import 'package:tambak_monitor/tambak_exception.dart';

/// Mencetak hasil satu pemeriksaan.
void periksa(bool kondisi, String nama) {
  print('${kondisi ? 'LULUS' : 'GAGAL'} — $nama');
}

/// Mengembalikan true jika [aksi] melempar objek bertipe [T].
Future<bool> melempar<T extends Object>(FutureOr<void> Function() aksi) async {
  try {
    await aksi();
  } on T {
    return true;
  } catch (_) {
    return false;
  }
  return false;
}

/// Membuat petak uji dengan [komoditas] dan satu aerator.
Petak buatPetak(String id, Komoditas komoditas) => Petak(
  id: id,
  nama: 'Petak $id',
  komoditas: komoditas,
  aerator: Aerator(id: 'AE-$id'),
);

/// Membuat bacaan uji untuk petak [idPetak].
Bacaan bacaan(String idPetak, Besaran besaran, double nilai) =>
    Bacaan(idPetak: idPetak, idAlat: 'X', besaran: besaran, nilai: nilai);

Future<void> main() async {
  // --- Skenario normal ---
  final suhu = SensorSuhu(id: 'S', tunda: Duration.zero);
  final hasilSuhu = await suhu.baca('T1');
  periksa(hasilSuhu.besaran == Besaran.suhu, 'bacaan suhu normal diterima');

  final udang = Komoditas.udang();
  final bandeng = Komoditas.bandeng();
  periksa(
    udang.oksigenMin != bandeng.oksigenMin,
    'dua named constructor menghasilkan ambang berbeda',
  );

  final rendah = buatPetak('T2', udang);
  rendah.catatBacaan(bacaan('T2', Besaran.oksigen, 2));
  periksa(rendah.aerator.aktif, 'oksigen rendah mengaktifkan aerator');
  periksa(
    rendah.nilai().label == 'Bahaya',
    'oksigen rendah membuat petak bahaya',
  );

  final baik = buatPetak('T3', udang);
  baik.catatBacaan(bacaan('T3', Besaran.suhu, 30));
  periksa(baik.nilai().label == 'Aman', 'bacaan baik membuat petak aman');

  final urutan = [baik, rendah]..sort();
  periksa(urutan.first.id == 'T2', 'petak terburuk berada paling depan');

  final registry = Registry<Petak>()..tambah(baik);
  periksa(registry.cari('T3') == baik, 'registry menemukan petak dari id');

  // --- Skenario gagal ---
  periksa(
    await melempar<BacaanTidakValidException>(
      () => SensorPh(id: 'PH', nilaiDasar: -1, tunda: Duration.zero).baca('T1'),
    ),
    'bacaan pH negatif ditolak',
  );

  final mati = SensorOksigen(id: 'O', tunda: Duration.zero)..merespons = false;
  for (var i = 0; i < 3; i++) {
    await melempar<AlatGagalException>(() => mati.baca('T1'));
  }
  periksa(mati.bermasalah, 'tiga kegagalan berturut menandai alat bermasalah');

  periksa(
    await melempar<DataTidakDitemukanException>(() => registry.cari('ZZ')),
    'pencarian id yang tidak ada gagal',
  );

  periksa(
    await melempar<AturanDilanggarException>(rendah.matikanAerator),
    'aerator tidak boleh dimatikan saat oksigen kurang',
  );

  periksa(
    await melempar<ArgumentError>(() => udang.oksigenMin = -5),
    'ambang oksigen tidak valid ditolak',
  );

  periksa(
    await melempar<ArgumentError>(() => Pompa(id: 'PO').atur(150)),
    'tingkat pompa di luar 0 sampai 100 ditolak',
  );

  // --- Asinkron dan injeksi dependensi ---
  final petakUji = buatPetak('T4', udang);
  final palsu = NotifikatorPalsu();
  final layanan = LayananMonitoring(
    registry: Registry<Petak>()..tambah(petakUji),
    alatPerPetak: {
      'T4': [
        SensorSuhu(id: 'S4', tunda: const Duration(milliseconds: 10)),
        SensorPh(id: 'PH4', tunda: const Duration(milliseconds: 400)),
      ],
    },
    notifikator: palsu,
    batasWaktu: const Duration(milliseconds: 150),
  );
  final putaran = await layanan.bacaSemua();
  periksa(
    putaran.berhasil.length == 1 && putaran.gagal.length == 1,
    'pembacaan berlanjut meski satu alat lambat',
  );
  await layanan.bacaSemua();
  await layanan.bacaSemua();
  periksa(
    palsu.terkirim.any((pesan) => pesan.contains('PH4')),
    'notifikator palsu menerima peringatan alat bermasalah',
  );
}
