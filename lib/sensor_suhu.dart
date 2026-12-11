import 'dart:async';
import 'dart:math';

import 'alat_ukur.dart';
import 'besaran.dart';

/// Sensor suhu air. Tidak bisa dikalibrasi.
class SensorSuhu extends AlatUkur {
  /// Membuat sensor suhu dengan hasil ukur sekitar [nilaiDasar].
  SensorSuhu({
    required super.id,
    this.nilaiDasar = 30,
    this.tunda = const Duration(milliseconds: 100),
    this.variasi = 0.2,
    Random? acak,
  }) : _acak = acak ?? Random(),
       super(besaran: Besaran.suhu);

  /// Nilai tengah hasil simulasi (°C).
  final double nilaiDasar;

  /// Lama alat menjawab.
  final Duration tunda;

  /// Besar simpangan acak di sekitar [nilaiDasar].
  final double variasi;

  /// Jika false, alat tidak merespons (untuk simulasi kegagalan).
  bool merespons = true;

  final Random _acak;

  @override
  Future<double> ukur() async {
    await Future<void>.delayed(tunda);
    if (!merespons) {
      throw TimeoutException('Sensor suhu $id tidak merespons');
    }
    return nilaiDasar + (_acak.nextDouble() - 0.5) * variasi;
  }
}
