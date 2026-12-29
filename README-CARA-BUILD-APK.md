# My Networth — Project Android APK (100% Offline)

Project Android WebView murni (tanpa Node.js, tanpa Capacitor, tanpa izin internet) untuk membungkus **My Networth — Catatan Keuangan & Aset Offline** menjadi file **APK Android**.

## Fitur Native yang Sudah Aktif
- **100% Offline & Privasi Aman**: Tidak meminta izin `INTERNET`.
- **Penyimpanan `localStorage` aktif**: Transaksi, emas, target, utang/piutang, dan riwayat Undo/Redo tersimpan di perangkat.
- **Cadangkan JSON & Unduh PDF**: Menggunakan jembatan `AndroidBridge` langsung ke folder **Download** HP (tidak gagal diam-diam seperti WebView biasa).
- **Upload Cadangan JSON**: `onShowFileChooser` dibuka dengan tipe `*/*` agar file `.json` selalu bisa dipilih di file manager HP (HiOS, Itel, dll).
- **Pratinjau / Cetak A4**: Terhubung ke menu Print / Simpan sebagai PDF bawaan Android.
- **Tombol Back Pintar**: Menutup modal terlebih dahulu -> kembali ke tab Beranda -> baru keluar aplikasi.
- **Status Bar & Ikon Aplikasi**: Warna emerald `#059669` sesuai tampilan My Networth.

## Langkah Build APK Lewat GitHub Actions
1. Ekstrak file `My-Networth-APK-Project.zip`.
2. Buat repository baru di GitHub (misal: `my-networth-apk`, boleh Private atau Public).
3. Upload **seluruh isi folder** (termasuk folder `.github`, `app`, file `build.gradle`, `settings.gradle`, `gradle.properties`).
   - Pastikan folder `.github/workflows/build-apk.yml` ikut terupload (aktifkan opsi *Tampilkan file tersembunyi* bila perlu).
   - Paling mudah lewat laptop (GitHub Desktop / `git push`), atau lewat Termux di HP.
4. Buka tab **Actions** di repository GitHub.
5. Pilih workflow **Build My Networth APK** -> tunggu proses sampai centang hijau (sekitar 1–3 menit).
6. Klik hasil run tersebut -> bagian **Artifacts** -> unduh **My-Networth-APK** -> ekstrak ZIP -> install `app-debug.apk` di HP.

## Catatan Migrasi Data dari Chrome
Data di Chrome dan data di dalam APK terpisah:
1. Buka My Networth di Chrome -> **Pengaturan** -> **Cadangkan Data** (simpan file `.json`).
2. Install APK My Networth -> **Pengaturan** -> **Upload Cadangan** -> pilih file `.json` tersebut.

## Catatan Target Play Store
Konfigurasi `app/build.gradle` ini diset ke `compileSdk 34` / `targetSdk 34` agar cepat dikompilasi untuk instalasi pribadi (`app-debug.apk`). Bila nanti hendak dipublikasikan ke Google Play Store, sesuaikan `compileSdk`/`targetSdk` dengan batas minimum Play Store terbaru dan tambahkan signing keystore untuk `bundleRelease` (`.aab`).
