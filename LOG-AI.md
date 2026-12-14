# Log Penggunaan AI — Kelompok Domain B (Monitoring Kualitas Air Tambak)

Anggota: Mohammad Tegas Dwinanda Kurniawan, Vanesya Angelina, Mohammad Bayu Hidayat

Catatan jujur: hampir seluruh kode proyek ini dibuat dengan bantuan AI. Tegas memberi perintah ke Claude dan membagikan hasilnya ke grup WhatsApp. Vanes dan Bayu mengetik kode itu ke laptop masing-masing, menjalankannya, dan mencari penyebab error dengan AI masing-masing. Setiap anggota mengisi catatan untuk pemakaian AI-nya sendiri.

## A. Catatan Penggunaan

### A.1 Tegas (alat AI: Claude)

| No  | Tanggal   | Anggota | Alat AI | Tujuan                                        | Ringkasan prompt                                                                                     | Hasil dipakai di                                                                                                                                                                                                   | Keputusan          | Alasan dan yang dipelajari                                                                                                                                                    |
| :-: | --------- | ------- | ------- | --------------------------------------------- | ---------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------ | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
|  1  | 11 Des    | Tegas   | Claude  | Menyusun rencana pengerjaan                   | Menempelkan ketentuan Domain B, meminta rancangan dan pembagian tugas untuk tiga anggota             | Pembagian bagian: Tegas (fondasi dan alat ukur), Vanes (petak dan peralatan), Bayu (layanan, asinkron, uji)                                                                                                        | Dipakai apa adanya | Bagian saling bergantung sehingga dikerjakan berurutan. Kami belajar membaca 13 kebutuhan teknis sebagai daftar periksa.                                                      |
|  2  | 11 Des    | Tegas   | Claude  | Menyiapkan project                            | Meminta langkah membuat project Dart konsol, VS Code, Git, dan GitHub dari awal                      | `pubspec.yaml`, `.gitignore`, struktur folder, repositori GitHub                                                                                                                                                   | Dipakai apa adanya | Belajar `dart create`, `git init`, `add`, `commit`, `push`, dan pentingnya membuka folder project yang benar di VS Code.                                                      |
|  3  | 11 Des    | Tegas   | Claude  | Membuat hierarki exception                    | Meminta kelas exception untuk bacaan tidak valid, alat gagal, dan data tidak ditemukan               | `lib/tambak_exception.dart`                                                                                                                                                                                        | Dipakai apa adanya | Belajar beda `Exception` (kegagalan yang diperkirakan) dan `Error` (kesalahan pemrograman), serta exception yang menyimpan data kegagalan.                                    |
|  4  | 11 Des    | Tegas   | Claude  | Membuat model dasar                           | Meminta kelas komoditas, besaran, dan bacaan                                                         | `lib/komoditas.dart`, `lib/besaran.dart`, `lib/bacaan.dart`                                                                                                                                                        | Dipakai apa adanya | Belajar named constructor, field privat dengan setter tervalidasi, enum dengan field, dan `Comparable`. Angka ambang komoditas hanya contoh dari AI (lihat catatan di akhir). |
|  5  | 11 Des    | Tegas   | Claude  | Membuat alat ukur                             | Meminta kelas abstrak alat ukur, interface kalibrasi, dan tiga sensor                                | `lib/alat_ukur.dart`, `lib/bisa_dikalibrasi.dart`, `lib/sensor_suhu.dart`, `lib/sensor_ph.dart`, `lib/sensor_oksigen.dart`                                                                                         | Dipakai apa adanya | Belajar superclass abstract, `@override`, interface yang hanya dipasang ke sebagian subclass, dan aturan tiga kali gagal berturut-turut.                                      |
|  6  | 12 Des    | Tegas   | Claude  | Memperbaiki celah alat lambat                 | Pembacaan alat yang kena batas waktu ternyata belum dihitung sebagai kegagalan                       | `lib/alat_ukur.dart`                                                                                                                                                                                               | Dipakai apa adanya | Belajar bahwa `timeout` harus ikut dihitung dalam aturan kegagalan berturut-turut. Lihat Kejadian 3 di Bagian B.                                                              |
|  7  | 12 Des    | Tegas   | Claude  | Menyesuaikan dengan Modul 11                  | Mengunggah Modul Praktikum 11 dan meminta kode disesuaikan                                           | `analysis_options.yaml`, `uji/uji_project.dart`                                                                                                                                                                    | Diubah             | Versi awal AI memakai aturan lint dan bentuk `periksa()` buatannya sendiri. Kami menggantinya dengan yang ada di modul. Lihat Kejadian 2.                                     |
|  8  | 12-14 Des | Tegas   | Claude  | Meminta kode bagian Vanes                     | Meminta kode mixin, peralatan, petak, dan registry untuk dibagikan ke grup                           | `lib/loggable.dart`, `lib/identitas.dart`, `lib/peralatan.dart`, `lib/aerator.dart`, `lib/pompa.dart`, `lib/bisa_diatur.dart`, `lib/kondisi_petak.dart`, `lib/petak.dart`, `lib/registry.dart`                     | Dipakai apa adanya | Belajar mixin yang dipakai dua kelas, interface kecil selektif, dan generic dengan batas tipe.                                                                                |
|  9  | 12-14 Des | Tegas   | Claude  | Meminta kode bagian Bayu                      | Meminta kode notifikator, layanan monitoring, laporan, main, dan berkas uji                          | `lib/notifikator.dart`, `lib/notifikator_konsol.dart`, `lib/notifikator_palsu.dart`, `lib/hasil_pembacaan.dart`, `lib/layanan_monitoring.dart`, `lib/laporan_tambak.dart`, `lib/main.dart`, `uji/uji_project.dart` | Dipakai apa adanya | Belajar `Future.wait`, `timeout`, `Stream` dengan `async*` dan `await for`, serta injeksi dependensi lewat constructor.                                                       |
| 10  | 14 Des    | Tegas   | Claude  | Menentukan aturan karangan dan fitur khas     | Meminta usulan tiga aturan bisnis dan dua fitur khas, lalu kami memilih memakai usulan itu           | `lib/petak.dart`, `lib/analis_tren.dart`, `lib/jadwal_kalibrasi.dart`, `lib/layanan_monitoring.dart`, `lib/main.dart`                                                                                              | Dipakai apa adanya | Belajar menerjemahkan aturan bisnis ke kode dan menaruhnya di kelas yang tepat.                                                                                               |
| 11  | 11-14 Des | Tegas   | Claude  | Mencari penyebab error Git, Dart, dan VS Code | Menempelkan pesan error dan screenshot, misalnya `not a git repository`, `push rejected`, versi Dart | Tidak ada berkas kode, hanya perintah terminal                                                                                                                                                                     | Dipakai apa adanya | Belajar membaca pesan error Git, menjalankan perintah di folder yang benar, dan `git pull --rebase`.                                                                          |

### A.2 Vanes

| No | Tanggal | Anggota | Alat AI | Tujuan | Ringkasan prompt | Hasil dipakai di | Keputusan | Alasan dan yang dipelajari |
|:---:|---|---|---|---|---|---|---|---|
| 1 | 14 Desember 2026 | Vanes | Gemini | Mengatasi error konfigurasi `git config --global` di PowerShell | Mengirimkan log error `git config --global` dengan username akun GitHub (`key does not contain a section`) | tidak ada | Dipakai apa adanya | Perintah `git config` wajib memakai kunci baku (`user.name` dan `user.email`), bukan langsung memasukkan username akun GitHub. |
| 2 | 14 Desember 2026 | Vanes | Gemini | Mengatasi error versi Dart SDK saat menjalankan `dart pub get` | Mengirimkan log error `dart pub get` karena Dart SDK versi 3.13.1, sedangkan project meminta `^3.14.1` | tidak ada berkas kode (pengaturan Dart SDK di laptop) | Ditolak | Awalnya disarankan menurunkan syarat SDK di `pubspec.yaml`. Kami memilih memperbarui Dart SDK dan menghapus jalur versi lama di PATH, supaya `pubspec.yaml` tetap sama untuk semua anggota. |
| 3 | 14 Desember 2026 | Vanes | Gemini | Menyinkronkan repository GitHub lokal | Mengirimkan error `git clone` (`already exists`), mengecek `git remote -v`, dan menanyakan solusi untuk teman kelompok dengan error serupa | tidak ada | Dipakai apa adanya | Folder yang sudah terhubung ke `origin` cukup ditarik dengan `git pull`, tidak perlu clone ulang. |
| 4 | 14 Desember 2026 | Vanes | Gemini | Merancang struktur class induk dan pewarisan (*inheritance*) untuk sistem monitoring tambak | Menanyakan cara membuat class dasar sensor dan petak tambak menggunakan konsep OOP di Dart | `lib/petak.dart`, `lib/sensor.dart` | Ditolak | Menggunakan `abstract class` dan `extends` memudahkan pengelolaan atribut umum tanpa duplikasi kode. Rancangan ini tidak dipakai di repositori akhir karena kelompok memakai rancangan lain. |
| 5 | 14 Desember 2026 | Vanes | Gemini | Menerapkan *mixin* untuk fitur pencatatan riwayat | Menanyakan cara menambahkan perilaku pencatatan log ke beberapa class berbeda tanpa pewarisan berganda | `lib/mixins/logger_mixin.dart` | Ditolak | `mixin` dengan kata kunci `with` memungkinkan berbagi fungsionalitas lintas class. Di repositori akhir mixin dibuat dengan nama dan isi lain (`lib/loggable.dart`). |
| 6 | 14 Desember 2026 | Vanes | Gemini | Menyusun menu interaktif berbasis CLI untuk simulasi input data tambak | Menanyakan cara membaca input pengguna di terminal Dart dan menampilkannya ke dalam daftar objek | `bin/main.dart` | Ditolak | `stdin.readLineSync()` perlu disertai null-safety dan `int.tryParse()` agar program tidak crash. Menu interaktif tidak dipakai karena `main` di repositori akhir berupa demonstrasi otomatis. |
| 7 | 14 Desember 2026 | Vanes | Gemini | Membuat penanganan eksepsi untuk input sensor tidak valid | Menanyakan cara membuat *custom exception* ketika nilai suhu atau pH air melewati batas ekstrem | `lib/exceptions/sensor_exception.dart` | Ditolak | `implements Exception` dan `try-catch` membuat pesan error lebih informatif. Di repositori akhir hierarki exception ada di `lib/tambak_exception.dart`. |
| 8 | 14 Desember 2026 | Vanes | Gemini | Merapikan dokumentasi struktur folder dan cara menjalankan project | Meminta draf dokumentasi teknis berisi pembagian class OOP dan panduan instalasi | `README.md` | Ditolak | Dokumentasi yang terstruktur memudahkan pembaca memahami arsitektur kode. Draf ini tidak dipakai, README akhir disusun kelompok. |

Catatan Vanes: Baris 4-8 berasal dari percobaan awal dengan Gemini sebelum kelompok memakai rancangan di repositori ini, sehingga berkasnya tidak ada di repositori akhir. Kode di repositori akhir dibuat dengan bantuan Claude lewat Tegas, lalu diketik dan dijalankan oleh Vanes di laptopnya sendiri.              |

### A.3 Bayu

| No | Tanggal | Anggota | Alat AI | Tujuan | Ringkasan prompt | Hasil dipakai di | Keputusan | Alasan dan yang dipelajari |
|:---:|---|---|---|---|---|---|---|---|
| 1 | 01-12-2026 | Bayu | ChatGPT | Menentukan bagian pengerjaan project Tambak Monitor | Meminta bantuan terkait pengerjaan bagian Bayu dalam project Tambak Monitor. | `lib/` (berkas spesifik belum ditentukan) | Diubah | Bagian Bayu diarahkan pada alat ukur, peralatan, pengolahan data pengukuran, proses asinkron, dan pengujian. |
| 2 | 01-12-2026 | Bayu | ChatGPT | Menyiapkan struktur project dan repository | Prompt asli: tidak ada. Percakapan membahas struktur folder project dan GitHub. | `lib/main.dart`, `lib/alat_ukur.dart`, `lib/bacaan.dart`, `lib/exceptions.dart`, `lib/komoditas.dart`, `lib/monitoring_service.dart`, `lib/peralatan.dart`, `lib/petak_tambak.dart`, `lib/sensor_oksigen.dart`, `lib/sensor_ph.dart`, `lib/sensor_suhu.dart`, `uji/uji_project.dart` | Ditolak | Berkas-berkas tersebut tercatat masuk dalam commit project awal. Dipelajari bahwa struktur folder dan berkas perlu disiapkan sebelum project dikirim ke GitHub. Rancangan ini tidak dipakai di repositori akhir karena kelompok memakai rancangan yang lain. |
| 3 | 01-12-2026 | Bayu | ChatGPT | Menyimpan hasil pekerjaan ke GitHub | Prompt asli: tidak ada pada catatan yang tersedia. Percakapan membahas proses commit dan push project. | Seluruh berkas project `lib/` dan `uji/uji_project.dart` | Ditolak | Commit eccb1a5 berhasil dibuat pada branch branch-bayu, berisi 20 file dengan 776 penambahan baris. Branch dan commit itu tidak ada di repositori akhir kelompok. |
| 4 | 02-12-2026 | Bayu | ChatGPT | Memastikan project sudah tersimpan di GitHub | Mengirimkan hasil git status untuk memeriksa kondisi repository. | Seluruh project Tambak Monitor | Dipakai apa adanya | Hasil menunjukkan branch branch-bayu sudah sesuai dengan origin/branch-bayu dan working tree bersih. |

Catatan Bayu: Baris 1-4 berasal dari percobaan awal di luar repositori ini, sebelum kelompok memakai rancangan yang sekarang. Branch `branch-bayu`, commit `eccb1a5`, dan berkas seperti `exceptions.dart`, `monitoring_service.dart`, dan `petak_tambak.dart` tidak ada di repositori akhir. Kode di repositori akhir dibuat dengan bantuan Tegas, lalu diketik dan dijalankan oleh Bayu di laptopnya sendiri.

## B. Kejadian Saran AI Keliru atau Kurang Tepat (minimal 2)

### Kejadian 1

- **Apa yang disarankan AI**: mengganti isi method `baca` di `lib/alat_ukur.dart` dengan potongan kode baru.
- **Mengapa keliru atau kurang tepat**: potongan itu tertempel tidak utuh, sehingga kerangka `try ... on Exception` dan deklarasi `ukur()` hilang. Berkas menjadi rusak dan merambat ke tiga berkas sensor. Instruksi "ganti sebagian method" terlalu mudah salah tempel.
- **Bagaimana kami menyadarinya**: panel Problems di VS Code menampilkan 28 masalah, dan `dart analyze` melaporkan bahwa method di `sensor_ph.dart` dan `sensor_suhu.dart` tidak meng-override method induk.
- **Apa yang kami lakukan**: meminta isi lengkap `lib/alat_ukur.dart`, mengganti seluruh isi berkas, menjalankan ulang `dart analyze` sampai bersih, lalu baru commit dan push. Kami juga belajar tidak men-commit selama `dart analyze` belum bersih.

### Kejadian 2

- **Apa yang disarankan AI**: `analysis_options.yaml` bawaan `lints/recommended` dan fungsi `periksa()` buatan AI sendiri untuk berkas uji.
- **Mengapa keliru atau kurang tepat**: ketentuan project meminta aturan lint dan pola `periksa()` dari Modul Praktikum 11, dan AI belum memiliki isi modul itu.
- **Bagaimana kami menyadarinya**: dari pertanyaan apakah modul 11 sudah dikirim. Kami lalu mengunggah modulnya dan membandingkan dengan kode.
- **Apa yang kami lakukan**: mengganti `analysis_options.yaml` dengan delapan aturan dari modul dan menulis ulang `periksa(bool kondisi, String nama)` sesuai Langkah 3 modul.

### Kejadian 3

- **Apa yang disarankan AI**: desain awal `AlatUkur.baca` yang menghitung kegagalan hanya dari exception biasa.
- **Mengapa keliru atau kurang tepat**: alat yang terlalu lambat dan kena `timeout` tidak ikut dihitung dalam aturan "tiga kali gagal berturut-turut".
- **Bagaimana kami menyadarinya**: bukan kelompok yang menemukannya. AI sendiri menyadarinya saat menyusun kode `LayananMonitoring`, lalu memberi tahu kami.
- **Apa yang kami lakukan**: menambahkan parameter `batasWaktu` pada `baca`, dengan `timeout` yang ikut dihitung sebagai kegagalan, lalu menyesuaikan `LayananMonitoring`.

### Kejadian 4

- **Apa yang disarankan AI**: urutan langkah yang berlanjut ke berkas berikutnya setelah `dart analyze` bersih, tanpa memastikan `lib/tambak_exception.dart` sudah di-commit dan di-push.
- **Mengapa keliru atau kurang tepat**: berkas itu hanya ada di laptop Tegas, padahal `alat_ukur.dart` dan `besaran.dart` mengimpornya.
- **Bagaimana kami menyadarinya**: hasil `git pull` di laptop Vanes menampilkan delapan berkas dan tidak menyebut `tambak_exception.dart`.
- **Apa yang kami lakukan**: Tegas menjalankan `git add`, `git commit`, dan `git push` untuk berkas itu, lalu Vanes `git pull` ulang.

## C. Bagian yang Dikerjakan Tanpa AI

| Bagian (berkas → kelas/method)                            | Anggota |
| --------------------------------------------------------- | ------- |
| Tidak ada bagian kode yang dikerjakan sepenuhnya tanpa AI | -       |

Catatan kontribusi non-kode (bukan bagian kode): memilih arah proyek dan memutuskan memakai usulan aturan dan fitur (Tegas); mengatur repositori GitHub dan mengundang anggota (Tegas); menjalankan `dart analyze`, `dart format`, uji, dan perintah Git di laptop masing-masing (semua anggota).

## Catatan Tambahan

- Angka ambang kualitas air di `lib/komoditas.dart` (oksigen, pH, suhu udang dan bandeng) berasal dari contoh AI dan belum diverifikasi ke sumber. Akan diverifikasi dan dicatat sumbernya di README sebelum pengumpulan.
