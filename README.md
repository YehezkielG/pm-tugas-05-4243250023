# Kedai Rasa Medan — Halaman Menu UMKM Kuliner Medan

Aplikasi Flutter satu halaman untuk memperkenalkan UMKM kuliner khas Medan bernama **Kedai Rasa Medan**. Aplikasi ini dibangun dengan **Material Design 3** (`ColorScheme.fromSeed` untuk mode terang dan gelap) sebagai pemenuhan **Tugas Rutin 5** mata kuliah Pemrograman Mobile.

## 1. Identitas Mahasiswa

- **Nama:** Yehezkiel Haganta Tarigan
- **NIM:** 4243250023
- **Kelas:** PSIK 24C
- **Mata Kuliah:** Pemrograman Mobile
- **Tugas:** Tugas Rutin 5 — Halaman Menu UMKM Kuliner Medan

## 2. Fitur Aplikasi

- Menampilkan bagian kepala berisi foto hidangan, tagline, nama usaha, deskripsi singkat, serta tombol **Hubungi Kami** (`FilledButton.icon`) dan **Lihat Menu** (`OutlinedButton.icon`).
- Menampilkan informasi kontak usaha dalam `Card` + `ListTile` (alamat, telepon/WhatsApp, jam operasional, dan Instagram) beserta tombol **Salin Alamat** (`TextButton.icon`).
- Menampilkan 5 daftar menu khas Medan menggunakan widget buatan sendiri `KartuMenu` (Stateless) lengkap dengan nama, kategori (`Chip`), deskripsi, dan harga.
- Menyediakan tombol favorit berikon hati (`TombolFavorit` Stateful) pada setiap menu yang mengubah ikon saat ditekan dan menampilkan `SnackBar`.
- Mendukung pergantian mode terang dan mode gelap melalui `IconButton` di `AppBar` dengan palet warna turunan `ColorScheme.fromSeed` tanpa warna hardcoded di widget.

## 3. Diagram Widget Tree

Diagram berikut menunjukkan hierarki widget pada aplikasi **Kedai Rasa Medan** beserta penanda bagian **StatefulWidget** dan **StatelessWidget**:

```mermaid
flowchart TD
    A["AplikasiUmkm<br/>StatefulWidget"] --> B["MaterialApp"]
    B --> C["HalamanUmkm<br/>StatelessWidget"]
    C --> D["Scaffold"]

    D --> E["AppBar"]
    E --> F["IconButton (Toggle Tema)"]

    D --> G["ListView"]

    G --> H["HeaderUsaha<br/>StatelessWidget"]
    H --> H1["Card"]
    H1 --> H2["Image.network & Info Usaha"]
    H1 --> H3["FilledButton.icon & OutlinedButton.icon"]

    G --> I["KartuKontak<br/>StatelessWidget"]
    I --> I1["Card"]
    I1 --> I2["ListTile Alamat"]
    I1 --> I3["ListTile Telepon"]
    I1 --> I4["ListTile Jam Operasional"]
    I1 --> I5["ListTile Instagram"]

    G --> I6["TextButton.icon (Salin Alamat)"]

    G --> J["Daftar Menu Andalan"]
    J --> K["KartuMenu x 5<br/>StatelessWidget"]
    K --> K1["Card (Text, Chip Kategori, Harga)"]
    K --> L["TombolFavorit<br/>StatefulWidget"]
    L --> L1["IconButton (Ikon Hati)"]
    L1 --> L2["SnackBar"]

    classDef stateful fill:#dbeafe,stroke:#2563eb,color:#1e3a8a
    classDef stateless fill:#dcfce7,stroke:#16a34a,color:#14532d
    class A,L stateful
    class C,H,I,K stateless
```

**Keterangan:**
- **Biru (`StatefulWidget`):** `AplikasiUmkm` dan `TombolFavorit`.
- **Hijau (`StatelessWidget`):** `HalamanUmkm`, `HeaderUsaha`, `KartuKontak`, dan `KartuMenu`.

## 4. Tangkapan Layar Aplikasi

### Mode Terang

![Tampilan Kedai Rasa Medan Mode Terang](screenshots/mode-terang.png)

### Mode Gelap

![Tampilan Kedai Rasa Medan Mode Gelap](screenshots/mode-gelap.png)

### Interaksi Favorit

![Pengujian Tombol Favorit](screenshots/interaksi-favorit.png)

## 5. Penjelasan Arsitektur Flutter & Pemilihan Stateless/Stateful

Dalam arsitektur Flutter, tampilan aplikasi dibangun melalui tiga pohon yang saling bekerja sama. Widget tree merupakan struktur hierarki konfigurasi antarmuka yang bersifat immutable dan dibuat ulang setiap kali metode `build()` dipanggil. Pada aplikasi Kedai Rasa Medan, `AplikasiUmkm` berada di puncak pohon untuk membungkus `MaterialApp` hingga `HalamanUmkm` dan komponen penyusunnya. Element tree adalah struktur instans yang bertahan lama sebagai jembatan antara widget dan layar; pohon ini menyimpan objek `State`, mencocokkan widget baru dengan widget lama, serta berperan sebagai `BuildContext`. Sementara itu, render tree berisi objek `RenderObject` yang menghitung ukuran, mengatur tata letak (layout), dan menggambar (paint) tampilan visual ke layar secara efisien.

Pemilihan `StatefulWidget` diterapkan sekecil mungkin agar pembaruan antarmuka tetap ringan. `AplikasiUmkm` dibuat stateful karena menyimpan state `_themeMode` untuk beralih antara mode terang dan gelap melalui `setState()`. `TombolFavorit` juga bersifat stateful karena mengelola status `_isFavorit` saat ikon hati ditekan, sehingga hanya tombol tersebut yang dibangun ulang tanpa merender ulang seluruh halaman. Sebaliknya, `HalamanUmkm`, `HeaderUsaha`, `KartuKontak`, dan `KartuMenu` menggunakan `StatelessWidget` karena hanya menampilkan data yang dikirim melalui parameter tanpa perubahan state internal. Pemisahan ini menjadikan struktur kode lebih rapi, modular, dan mudah dipelihara.

## 6. Cara Menjalankan & Menguji Aplikasi

Pastikan Flutter SDK sudah terpasang, lalu jalankan perintah berikut:

```bash
flutter pub get
flutter run
```

Untuk memeriksa analisis statis dan menjalankan widget test:

```bash
flutter analyze
flutter test
```

## 7. Pernyataan Penggunaan AI

AI digunakan sebagai asisten pendukung dalam merancang struktur widget, menyesuaikan komponen Material Design 3, menyusun dokumentasi README, serta memverifikasi widget test. Seluruh penyesuaian konten, pengujian, dan validasi hasil akhir dilakukan oleh mahasiswa.
