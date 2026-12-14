# Monitoring Kualitas Air Tambak

Proyek Akhir Pemrograman Berorientasi Objek (Dart), Domain B, Politeknik Negeri Banyuwangi.

Anggota kelompok:

- Mohammad Tegas Dwinanda Kurniawan (362556301056)
- Vanesya Angelina
- Mohammad Bayu Hidayat

## 1. Deskripsi

Aplikasi konsol Dart yang membantu kelompok pembudi daya memantau kualitas air di beberapa petak tambak. Tiap petak punya komoditas (udang atau bandeng) dengan ambang batas yang berbeda. Aplikasi membaca alat ukur suhu, pH, dan oksigen terlarut, menilai kondisi petak (aman, waspada, bahaya), menyalakan aerator saat oksigen kurang, dan menyusun laporan petak yang perlu perhatian dari kondisi terburuk.

Penggunaan AI dalam proyek ini dicatat apa adanya di [LOG-AI.md](LOG-AI.md).

## 2. Cara menjalankan

Prasyarat: Dart SDK 3.14 atau lebih baru.

```powershell
dart pub get
dart run lib/main.dart
dart run uji/uji_project.dart
dart analyze
dart format .
```

- `lib/main.dart` menjalankan demonstrasi otomatis tiga siklus pemantauan dan mencetak laporan.
- `uji/uji_project.dart` menjalankan semua pemeriksaan. Semua baris harus berawalan `LULUS`.

## 3. Aturan bisnis

### Aturan wajib

| Kode | Aturan | Implementasi |
|---|---|---|
| W1 | Oksigen terlarut di bawah ambang komoditas, aerator petak itu wajib aktif | `lib/petak.dart` → `Petak.catatBacaan`, `Petak._terapkanAturanOksigen`; ambang di `lib/komoditas.dart` → `Komoditas.oksigenKurang` |
| W2 | Alat ukur yang gagal merespons tiga kali berturut-turut ditandai bermasalah | `lib/alat_ukur.dart` → `AlatUkur.baca`, `AlatUkur.bermasalah`, konstanta `batasGagal` |
| W3 | Bacaan di luar rentang fisik yang masuk akal ditolak | `lib/besaran.dart` → `Besaran.periksa`, dipanggil dari `AlatUkur.baca` |

### Aturan karangan sendiri

| Kode | Aturan | Implementasi |
|---|---|---|
| K1 | Jika pH di luar batas komoditas pada dua bacaan berturut-turut, petak berstatus bahaya | `lib/petak.dart` → `Petak._perbaruiHitunganPh`, `Petak.nilai`, konstanta `batasPhBerturut` |
| K2 | Aerator yang menyala otomatis karena oksigen kurang baru boleh dimatikan setelah oksigen pulih dua bacaan berturut-turut | `lib/petak.dart` → `Petak.matikanAerator`, konstanta `batasPulih` |
| K3 | Alat bermasalah tidak dipakai untuk menilai petak, dan petaknya minimal berstatus waspada | `lib/petak.dart` → `Petak.tandaiAlatBermasalah`, `Petak.pulihkanAlat`, `Petak._terkiniValid`, `Petak.nilai`; dipicu dari `lib/layanan_monitoring.dart` → `LayananMonitoring._bacaSatu` |

Alasan K1 sampai K3: satu bacaan buruk bisa jadi gangguan sensor sehingga perlu konfirmasi (K1), aerator tidak boleh mati-nyala bergantian ketika oksigen naik turun di sekitar ambang (K2), dan petak tanpa data valid tidak boleh dilaporkan aman (K3).

## 4. Fitur khas kelompok

**F1. Peringatan tren oksigen** (`lib/analis_tren.dart` → `AnalisTren.oksigenMenurun`, dipakai di `LayananMonitoring.periksaPetak`). Jika tiga bacaan oksigen terakhir sebuah petak terus menurun padahal belum di bawah ambang, layanan mengirim peringatan dini sehingga pembudi daya sempat bertindak sebelum petak berstatus bahaya.

**F2. Jadwal kalibrasi** (`lib/jadwal_kalibrasi.dart` → `JadwalKalibrasi`, dipakai di `LayananMonitoring.periksaPetak`). Sensor yang bisa dikalibrasi (pH dan oksigen) dihitung jumlah bacaan berhasilnya, dan layanan memberi peringatan bila sudah waktunya dikalibrasi. Sensor suhu tidak ikut karena tidak mengimplementasikan `BisaDikalibrasi`. Batas bawaan 20 bacaan, dan `main.dart` memakai 2 agar terlihat dalam demonstrasi.

## 5. Diagram kelas

```mermaid
classDiagram
  class Identitas {
    <<interface>>
    +id String
  }
  class Loggable {
    <<mixin>>
    +catat(pesan)
    +catatan List
  }
  class BisaDikalibrasi {
    <<interface>>
    +koreksi double
    +kalibrasi(nilaiAcuan, nilaiTerbaca)
  }
  class BisaDiatur {
    <<interface>>
    +tingkat double
    +atur(persen)
  }
  class Notifikator {
    <<interface>>
    +kirim(pesan)
  }
  class Besaran {
    <<enumeration>>
    suhu
    ph
    oksigen
    +periksa(nilai)
  }
  class AlatUkur {
    <<abstract>>
    +id String
    +bermasalah bool
    +ukur() Future
    +baca(idPetak) Future
  }
  class SensorSuhu
  class SensorPh
  class SensorOksigen
  class Peralatan {
    <<abstract>>
    +aktif bool
    +aktifkan()
    +nonaktifkan()
    +deskripsi() String
  }
  class Aerator
  class Pompa
  class Komoditas {
    +udang()
    +bandeng()
    +oksigenKurang(nilai) bool
  }
  class Bacaan {
    +nilai double
    +waktu DateTime
  }
  class Petak {
    +catatBacaan(bacaan)
    +matikanAerator()
    +nilai() KondisiPetak
  }
  class Registry {
    +tambah(item)
    +cari(id)
  }
  class LayananMonitoring {
    +bacaSemua() Future
    +pantau() Stream
    +periksaPetak()
  }
  class LaporanTambak {
    +petakPerhatian(petak)
    +susun(petak) String
  }
  class AnalisTren {
    +oksigenMenurun(riwayat) bool
  }
  class JadwalKalibrasi {
    +perluKalibrasi(alat) bool
  }
  class NotifikatorKonsol
  class NotifikatorPalsu
  class TambakException
  class BacaanTidakValidException
  class AlatGagalException
  class DataTidakDitemukanException
  class AturanDilanggarException

  AlatUkur <|-- SensorSuhu
  AlatUkur <|-- SensorPh
  AlatUkur <|-- SensorOksigen
  BisaDikalibrasi <|.. SensorPh
  BisaDikalibrasi <|.. SensorOksigen
  Peralatan <|-- Aerator
  Peralatan <|-- Pompa
  BisaDiatur <|.. Pompa
  Identitas <|.. Peralatan
  Identitas <|.. Petak
  Loggable <.. Peralatan : with
  Loggable <.. Petak : with
  Notifikator <|.. NotifikatorKonsol
  Notifikator <|.. NotifikatorPalsu
  TambakException <|-- BacaanTidakValidException
  TambakException <|-- AlatGagalException
  TambakException <|-- DataTidakDitemukanException
  TambakException <|-- AturanDilanggarException
  AlatUkur --> Besaran
  AlatUkur ..> Bacaan : menghasilkan
  Bacaan --> Besaran
  Petak --> Komoditas
  Petak --> Aerator
  Petak --> Pompa
  Petak o-- Bacaan
  Registry ..> Identitas : T extends
  LayananMonitoring --> Registry
  LayananMonitoring --> AlatUkur
  LayananMonitoring --> Notifikator
  LayananMonitoring --> AnalisTren
  LayananMonitoring --> JadwalKalibrasi
  LaporanTambak ..> Petak
```

## 6. Peta Konsep ke Kode

| No | Konsep | Lokasi (berkas → kelas/method) | Mengapa dipakai di sini | Penulis utama |
|---|---|---|---|---|
| 1 | Kelas dan objek | `lib/` → `Petak`, `Komoditas`, `Bacaan`, `AlatUkur`, `Peralatan`, `Registry`, `LayananMonitoring`, `LaporanTambak`, `AnalisTren`, `JadwalKalibrasi` (lebih dari 8) | Setiap hal di domain tambak punya kelas sendiri supaya aturannya tidak tercampur di satu tempat | Tegas, Vanes, Bayu |
| 2 | Constructor | `lib/komoditas.dart` → `Komoditas.udang()`, `Komoditas.bandeng()`; initializer list di `Bacaan` (`waktu ?? DateTime.now()`) dan `SensorSuhu` (`_acak`) | Udang dan bandeng punya ambang berbeda, jadi dibuat dua cara membuat objek dengan nilai bawaan masing-masing. Waktu bacaan terisi otomatis kalau tidak diberikan | Tegas |
| 3 | Enkapsulasi | `lib/komoditas.dart` → `_oksigenMin`, setter `oksigenMin`, `ubahRentangPh`, getter terhitung `lebarRentangPh`; `lib/alat_ukur.dart` → `_gagalBerturut`; `lib/pompa.dart` → `_tingkat`, `atur` | Ambang dan hitungan kegagalan tidak boleh diubah sembarangan dari luar, sehingga setiap perubahan lewat method yang memeriksa nilainya | Tegas, Vanes |
| 4 | Pewarisan | `lib/alat_ukur.dart` → `AlatUkur` (abstract) dengan `SensorSuhu`, `SensorPh`, `SensorOksigen`; `lib/peralatan.dart` → `Peralatan` dengan `Aerator`, `Pompa` | Semua sensor punya id, besaran, dan cara menghitung kegagalan yang sama, hanya cara membacanya berbeda, jadi yang sama ditaruh di induk | Tegas, Vanes |
| 5 | Abstract, interface, mixin | `ukur()` dan `deskripsi()` abstrak; interface `BisaDikalibrasi` (hanya `SensorPh`, `SensorOksigen`), `BisaDiatur` (hanya `Pompa`), `Identitas`, `Notifikator`; mixin `Loggable` (dipakai `Peralatan` dan `Petak`) | Tidak semua alat bisa dikalibrasi atau diatur, jadi kemampuan itu dipasang hanya ke yang membutuhkan. Riwayat kejadian dibutuhkan dua kelas yang tidak sejenis, jadi dibuat mixin | Tegas, Vanes, Bayu |
| 6 | Polimorfisme | `lib/laporan_tambak.dart` → `deskripsiPeralatan` memproses `Iterable<Peralatan>` lewat `deskripsi()`; `lib/jadwal_kalibrasi.dart` memakai `is BisaDikalibrasi` hanya untuk menyaring kemampuan | Laporan tidak perlu tahu apakah itu aerator atau pompa, cukup memanggil `deskripsi()` | Bayu, Tegas |
| 7 | Generic dan koleksi | `lib/registry.dart` → `Registry<T extends Identitas>` dengan `Map<String, T>`; `where`, `map`, `fold`, `toSet`, `whereType`, `expand` di `LaporanTambak` dan `LayananMonitoring`; `Comparable` di `Bacaan` (waktu) dan `Petak` (kondisi) | Petak dan peralatan sama-sama perlu dicari lewat id, jadi dibuat satu penyimpanan