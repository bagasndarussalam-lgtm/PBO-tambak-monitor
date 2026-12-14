# Refleksi Individu — Mohammad Tegas Dwinanda Kurniawan, 362556301056

1. **Keputusan desain yang paling sulit**

Keputusan desain yang cukup sulit adalah menentukan struktur pewarisan pada kelas `AlatUkur` dan penerapannya pada `SensorSuhu`, `SensorPh`, serta `SensorOksigen`. Saya mempertimbangkan agar setiap sensor dibuat secara terpisah, tetapi akhirnya menggunakan kelas induk `AlatUkur` supaya bagian yang memiliki fungsi sama dapat digunakan bersama. Sementara itu, setiap sensor tetap memiliki implementasi pembacaan masing-masing melalui metode abstrak.

2. **Bagian kode anggota lain yang paling sulit saya pahami**

Bagian yang cukup sulit saya pahami adalah kode layanan pemantauan yang dikerjakan Bayu, terutama penggunaan `Future.wait`, `Stream`, dan `Dependency Injection`. Awalnya saya belum memahami bagaimana beberapa proses pembacaan sensor dapat dijalankan secara asynchronous. Saya mulai memahaminya dengan membaca alur kode dan mencoba mengikuti hubungan antara layanan pemantauan dengan objek sensor.

3. **Kejadian AI keliru yang paling berkesan bagi saya**

Kejadian yang paling berkesan adalah ketika AI memberikan saran perubahan pada file `lib/alat_ukur.dart`, tetapi potongan kode yang diberikan tidak lengkap. Perubahan tersebut menghilangkan beberapa struktur penting sehingga muncul 28 masalah di VS Code dan menyebabkan kesalahan pada file sensor lainnya. Masalah akhirnya diperbaiki dengan memeriksa kembali keseluruhan file, memperbaiki struktur kode, kemudian menjalankan `dart analyze` sampai tidak ditemukan masalah.

4. **Jika project ini diulang, apa yang akan saya rancang berbeda, dan mengapa?**

Jika proyek ini diulang, saya ingin lebih teliti dalam memeriksa kebenaran aturan bisnis, khususnya nilai ambang batas kualitas air untuk setiap komoditas. Nilai tersebut sebaiknya dibandingkan dengan referensi budidaya perikanan yang tepercaya, bukan hanya menggunakan contoh dari AI. Saya juga ingin melakukan integrasi kode secara bertahap agar kesalahan dapat ditemukan lebih awal.

5. **Pernyataan**

Saya menyatakan bahwa refleksi ini saya tulis sendiri tanpa bantuan AI, tetapi untuk susunan dan isi code berasal dari ai sesuai yang saya tulis di log ai
