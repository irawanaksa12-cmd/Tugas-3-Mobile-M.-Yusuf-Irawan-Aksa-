# Air Quality Checker

Aplikasi Android Flutter untuk mencari kualitas udara berdasarkan nama kota.

## Fitur
- Cari kota menggunakan nama kota.
- Menampilkan US AQI dan kategori kualitas udara.
- Menampilkan PM2.5, PM10, CO, NO2, SO2, dan O3.
- Menampilkan waktu data.
- Memiliki loading, error state, dan tombol Coba Lagi.
- Menggunakan Open-Meteo Geocoding API dan Air Quality API.

## Teknologi
- Flutter / Dart
- HTTP package
- Open-Meteo API (tanpa API key untuk penggunaan yang sesuai ketentuan layanan)

## Struktur kode
- `models`: model immutable dan parsing JSON.
- `services`: seluruh komunikasi HTTP/API.
- `ui/screens`: halaman dan pengelolaan state.
- `ui/widgets`: komponen UI reusable.

## Persiapan Android
Paket ZIP ini berisi source code aplikasi dan konfigurasi Flutter inti. Setelah mengekstrak ZIP, buka terminal pada folder project dan jalankan:

```bash
flutter create . --platforms=android
flutter pub get
```

Jika perintah `flutter create` menanyakan apakah file akan ditimpa, pilih untuk mempertahankan file `lib` dan `pubspec.yaml` yang sudah ada. Perintah tersebut akan membuat file platform Android yang diperlukan oleh versi Flutter yang terpasang di laptop.

Buka `android/app/src/main/AndroidManifest.xml`, lalu tambahkan izin internet di dalam tag `<manifest>` dan sebelum tag `<application>`:

```xml
<uses-permission android:name="android.permission.INTERNET"/>
```

## Menjalankan aplikasi
Pastikan emulator Android sudah aktif, lalu:

```bash
flutter devices
flutter run
```

## Memeriksa kualitas kode
```bash
flutter analyze
```

## API yang digunakan
- Geocoding: https://geocoding-api.open-meteo.com/v1/search
- Air Quality: https://air-quality-api.open-meteo.com/v1/air-quality

Dokumentasi:
- https://open-meteo.com/en/docs/geocoding-api
- https://open-meteo.com/en/docs/air-quality-api

## Catatan data
Aplikasi menggunakan US AQI (skala 0–500). Data Open-Meteo merupakan hasil pemodelan atmosfer, bukan pembacaan langsung dari alat sensor di setiap lokasi. Perhatikan lisensi, atribusi, dan ketentuan penggunaan Open-Meteo sebelum distribusi aplikasi.
