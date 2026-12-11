/// Induk semua kegagalan yang dapat diperkirakan di aplikasi tambak.
class TambakException implements Exception {
  /// Membuat exception dengan [pesan] yang menjelaskan kegagalan.
  TambakException(this.pesan) : waktu = DateTime.now();

  /// Penjelasan singkat tentang kegagalan.
  final String pesan;

  /// Waktu kegagalan terjadi.
  final DateTime waktu;

  @override
  String toString() => '$runtimeType: $pesan';
}

/// Bacaan alat ukur yang berada di luar rentang fisik yang masuk akal.
class BacaanTidakValidException extends TambakException {
  /// Membuat exception untuk bacaan [nilai] pada besaran [besaran].
  BacaanTidakValidException({
    required this.besaran,
    required this.nilai,
    required this.batasMin,
    required this.batasMax,
  }) : super(
         'Bacaan $besaran = $nilai di luar rentang '
         '$batasMin sampai $batasMax',
       );

  /// Nama besaran yang diukur, misalnya "pH".
  final String besaran;

  /// Nilai bacaan yang ditolak.
  final double nilai;

  /// Batas bawah rentang fisik yang masuk akal.
  final double batasMin;

  /// Batas atas rentang fisik yang masuk akal.
  final double batasMax;
}

/// Alat ukur gagal merespons.
class AlatGagalException extends TambakException {
  /// Membuat exception untuk alat [idAlat] yang gagal [kegagalanBerturut] kali.
  AlatGagalException({required this.idAlat, required this.kegagalanBerturut})
    : super(
        'Alat $idAlat gagal merespons '
        '$kegagalanBerturut kali berturut-turut',
      );

  /// Pengenal alat ukur yang gagal.
  final String idAlat;

  /// Jumlah kegagalan berturut-turut sampai saat ini.
  final int kegagalanBerturut;
}

/// Data yang dicari tidak ada, misalnya petak dengan kode tertentu.
class DataTidakDitemukanException extends TambakException {
  /// Membuat exception untuk [jenisData] dengan kunci [kunci].
  DataTidakDitemukanException({required this.jenisData, required this.kunci})
    : super('$jenisData dengan kunci "$kunci" tidak ditemukan');

  /// Jenis data yang dicari, misalnya "Petak".
  final String jenisData;

  /// Kunci pencarian yang tidak ketemu.
  final String kunci;
}

/// Tindakan ditolak karena melanggar aturan bisnis.
class AturanDilanggarException extends TambakException {
  /// Membuat exception untuk [aturan] yang dilanggar di petak [idPetak].
  AturanDilanggarException({required this.aturan, required this.idPetak})
    : super('Aturan dilanggar di petak $idPetak: $aturan');

  /// Aturan bisnis yang dilanggar.
  final String aturan;

  /// Kode petak tempat pelanggaran terjadi.
  final String idPetak;
}
