/// Tingkat kondisi air sebuah petak, dari yang terbaik sampai terburuk.
enum KondisiPetak {
  /// Semua bacaan terkini dalam batas baik.
  aman('Aman'),

  /// Ada bacaan yang mulai keluar dari batas baik.
  waspada('Waspada'),

  /// Oksigen terlarut di bawah ambang komoditas.
  bahaya('Bahaya');

  /// Membuat kondisi dengan [label] untuk laporan.
  const KondisiPetak(this.label);

  /// Nama yang ditampilkan di laporan.
  final String label;
}
