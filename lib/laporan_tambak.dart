import 'bisa_diatur.dart';
import 'kondisi_petak.dart';
import 'peralatan.dart';
import 'petak.dart';

/// Menyusun laporan dari kondisi petak dan peralatan.
class LaporanTambak {
  /// Petak yang tidak aman, terurut dari kondisi paling buruk.
  List<Petak> petakPerhatian(Iterable<Petak> petak) =>
      petak.where((p) => p.nilai() != KondisiPetak.aman).toList()..sort();

  /// Jumlah petak untuk setiap kondisi.
  Map<KondisiPetak, int> hitungPerKondisi(Iterable<Petak> petak) =>
      petak.fold<Map<KondisiPetak, int>>({}, (peta, p) {
        final kondisi = p.nilai();
        peta[kondisi] = (peta[kondisi] ?? 0) + 1;
        return peta;
      });

  /// Nama komoditas yang dibudidayakan, tanpa duplikat.
  Set<String> komoditasTerpakai(Iterable<Petak> petak) =>
      petak.map((p) => p.komoditas.nama).toSet();

  /// Deskripsi setiap peralatan, apa pun jenisnya.
  List<String> deskripsiPeralatan(Iterable<Peralatan> peralatan) =>
      peralatan.map((p) => p.deskripsi()).toList();

  /// Peralatan yang tingkat kerjanya bisa diatur.
  List<BisaDiatur> yangBisaDiatur(Iterable<Peralatan> peralatan) =>
      peralatan.whereType<BisaDiatur>().toList();

  /// Menyusun teks laporan petak yang perlu perhatian.
  String susun(Iterable<Petak> petak) {
    final penting = petakPerhatian(petak);
    final teks = StringBuffer('LAPORAN PETAK YANG PERLU PERHATIAN\n');
    if (penting.isEmpty) {
      teks.writeln('Semua petak aman.');
    }
    for (final p in penting) {
      teks.writeln('- ${p.nama} (${p.komoditas.nama}): ${p.nilai().label}');
    }
    final jumlah = hitungPerKondisi(petak);
    for (final kondisi in KondisiPetak.values) {
      teks.writeln('${kondisi.label}: ${jumlah[kondisi] ?? 0} petak');
    }
    return teks.toString();
  }
}
