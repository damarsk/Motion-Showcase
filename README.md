# DaCinema — Katalog Favorit Mini

## Identitas
- **Nama Lengkap:** Damar Syahada Kusuma
- **NIM:** 103022500007

## Tema
**Katalog Favorit Mini** — katalog film favorit pribadi dengan tampilan ala aplikasi bioskop.

## Deskripsi Aplikasi
DaCinema adalah aplikasi Flutter satu halaman (statis) yang menampilkan katalog film favorit. Halaman tersusun dari atas ke bawah:

1. **Header** — logo toko, nama aplikasi, dan tagline.
2. **Banner "Menarik untuk Ditonton"** — banner film unggulan dengan judul dari model data.
3. **Statistik (3 kolom)** — jumlah film, jumlah genre, dan rata-rata rating yang dihitung otomatis dari daftar film.
4. **Daftar Film** — kartu film berisi gambar, judul, tahun rilis, rating, badge "Top Rated" untuk rating tinggi, dan tombol aksi.
5. **Tombol Aksi Utama** — tombol "See More" di bagian bawah.

Seluruh data film, banner, dan teks label diambil dari model data Dart (`Movie`, `Cinema`, dan `Map` `appInfo`), bukan ditulis langsung di widget.

## Screenshot
![Screenshot Aplikasi DaCinema](assets/screenshots/demo.jpeg)

## Struktur Project
```
lib/
├── main.dart
├── data/
│   ├── cinema_data.dart
│   └── movie_data.dart
├── models/
│   ├── cinema.dart
│   └── movie.dart
├── theme/
│   └── colors.dart
├── utils/
│   └── cinema_helpers.dart
└── widgets/
    ├── banner.dart
    ├── button.dart
    ├── header.dart
    ├── movieList.dart
    └── stats.dart
```

## Teknologi
- Flutter (Dart)
- `google_fonts` — font Londrina Solid, Poppins, Montserrat
- `material_ui` — komponen UI
- `flutter_screenutil` — penyesuaian ukuran layar

## Cara Menjalankan
```bash
flutter pub get
flutter run
```
