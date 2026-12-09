# Minggu 16: Final Project Expo

> **Mata Kuliah:** Pemrograman Mobile | **Semester:** Genap 2025/2026

## Identitas Mahasiswa

| Atribut | Detail |
|---|---|
| **Nama Lengkap** | Muchammad Ibrahim Al Amin |
| **NIM** | 244107020062 |
| **Kelas** | TI-3F |
| **Program Studi** | D-IV Teknik Informatika |
| **Jurusan** | Teknologi Informasi |
| **Institusi** | Politeknik Negeri Malang |

---

## Ringkasan Produk Portofolio Final

Sesuai Codelab #16, Minggu 16 berfokus pada **konsolidasi dokumentasi, verifikasi kesiapan expo, dan evaluasi akhir** tanpa menambahkan fitur Flutter baru. Portofolio ini mengonsolidasikan aplikasi utama `clean_notes` ([`07-week-7-clean-architecture/`](../07-week-7-clean-architecture/)) beserta evolusi modul praktikum Minggu 6–15:

- **Masalah & Pengguna:** Membantu mahasiswa mencatat, mengelola, dan mengamankan informasi akademik secara lokal dengan dukungan autentikasi, optimasi performa, pengujian otomatis, CI/CD, monitoring, dan hardening keamanan.
- **Stack Utama:** Flutter, Dart (`^3.13.1`), Riverpod, SQLite/SharedPreferences, Dio, `flutter_secure_storage`, dan GitHub Actions.
- **Cara Menjalankan:** Masuk ke direktori proyek target (mis. `07-week-7-clean-architecture/` atau `15-week-15-secure-mobile-development/`), lalu jalankan `flutter pub get` dan `flutter test` / `flutter run`.
- **Batasan Jujur:** Integrasi live ke Google Play Console, dashboard Firebase, backend proxy AI produksi, dan penilaian peer assessment tim belum diisi secara otomatis karena memerlukan akun eksternal dan sesi expo langsung.

## Paket Dokumentasi Expo

- [`docs/architecture.md`](./docs/architecture.md) — Diagram Clean Architecture, alur data end-to-end, dan keputusan arsitektur.
- [`docs/testing.md`](./docs/testing.md) — Strategi piramida pengujian, hasil verifikasi aktual, status CI, dan celah pengujian.
- [`docs/ai-usage.md`](./docs/ai-usage.md) — Pengungkapan jujur penggunaan AI, saran yang diterima/ditolak, dan cara verifikasi.
- [`docs/expo-readiness-checklist.md`](./docs/expo-readiness-checklist.md) — Checklist 3 kategori, susunan presentasi, panduan 6 pertanyaan Q&A individu, template penyerahan, dan rubrik penilaian (60% / 35% / 5%).
- [`docs/release-and-security-summary.md`](./docs/release-and-security-summary.md) — Ringkasan terpadu kesiapan rilis & keamanan dari Minggu 13–15.
- [`screenshots/README.md`](./screenshots/README.md) — Panduan bukti visual pendukung expo.

## Cuplikan Demo Produk (`clean_notes` pada Android 14)

| Demo Aplikasi Utama `clean_notes` (Infinix X6739) |
| :---: |
| ![Demo Aplikasi Utama](screenshots/01-app-demo-flow.png) |
| *Tampilan nyata daftar catatan offline-first sebagai basis demo expo* |

## Tautan Bukti Minggu Terkait

- Minggu 12 (Testing & QA): [`../12-week-12-testing-quality-assurance/`](../12-week-12-testing-quality-assurance/)
- Minggu 13 (CI/CD Automation): [`../13-week-13-ci-cd-automation/`](../13-week-13-ci-cd-automation/)
- Minggu 14 (Deployment & Monitoring): [`../14-week-14-deployment-monitoring/`](../14-week-14-deployment-monitoring/)
- Minggu 15 (Secure Mobile Development): [`../15-week-15-secure-mobile-development/`](../15-week-15-secure-mobile-development/)

## Refleksi (Codelab #16)

1. **Apa pelajaran terpenting dari menggabungkan arsitektur, testing, CI/CD, dan keamanan?**
   Kualitas aplikasi tidak bisa ditempelkan di akhir; memisahkan lapisan kode sejak awal membuat pengujian otomatis, otomasi CI, dan audit keamanan jauh lebih mudah dilakukan.
2. **Mengapa dokumentasi keterbatasan secara jujur penting saat expo?**
   Kejujuran teknis membantu penguji menilai pemahaman nyata terhadap risiko produksi, sekaligus membedakan mana yang sudah terverifikasi dan mana yang masih memerlukan infrastruktur eksternal.
3. **Bagaimana cara mempersiapkan diri untuk sesi Q&A individu?**
   Menguasai alur data end-to-end, memahami alasan di balik setiap keputusan arsitektur/keamanan, dan mampu menunjukkan file kode serta hasil pengujiannya secara langsung.
4. **Apa satu perbaikan prioritas jika proyek ini dilanjutkan ke produksi?**
   Menyediakan backend proxy untuk seluruh API key privat serta mengaktifkan signing rilis dan Firebase Crashlytics live pada pipeline rilis terbatas.
