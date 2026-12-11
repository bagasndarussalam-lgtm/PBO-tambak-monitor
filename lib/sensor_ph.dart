import 'dart:async';
import 'dart:math';

import 'alat_ukur.dart';
import 'besaran.dart';
import 'bisa_dikalibrasi.dart';

/// Sensor pH air. Bisa dikalibrasi.
class SensorPh extends AlatUkur implements BisaDikalibrasi {
  /// Membuat sensor pH dengan hasil ukur sekitar [nilaiDasar].
  SensorPh({
    required super.id,
    this.nilaiDasar = 8,
    this.tunda = const Duration(milliseconds: 150),
    this.variasi = 0.1,
    Random? acak,
  }) : _acak = acak ?? Random(),
       super(besaran: Besaran.ph);

  /// Nilai tengah hasil simulasi.
  final double nilaiDasar;

  /// Lama alat menjawab.
  final Duration tunda;

  /// Besar simpangan acak di sekitar [nilaiDasar].
  final double variasi;

  /// Jika false, alat tidak merespons (untuk simulasi kegagalan).
  bool merespons = true;

  final Random _acak;
  double _koreksi = 0;

  @override
  double get koreksi => _koreksi;

  @override
  void kalibrasi({required double nilaiAcuan, required double nilaiTerbaca}) {
    besaran
      ..periksa(nilaiAcuan)
      ..periksa(nilaiTerbaca);
    _koreksi = nilaiAcuan - nilaiTerbaca;
  }

  @override
  Future<double> ukur() async {
    await Future<void>.delayed(tunda);
    if (!merespons) {
      throw TimeoutException('Sensor pH $id tidak merespons');
    }
    return nilaiDasar + (_acak.nextDouble() - 0.5) * variasi + _koreksi;
  }
}
