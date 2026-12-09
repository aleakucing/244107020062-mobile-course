# Pengungkapan Penggunaan AI (AI Usage Disclosure)

Dokumen ini mencatat penggunaan alat AI secara transparan selama pengembangan portofolio Pemrograman Mobile (khususnya Minggu 8–10 dan Minggu 13–15).

## 1. Ruang Lingkup Penggunaan AI

- Membantu menyusun kerangka awal boilerplate widget, dokumentasi struktur arsitektur, dan ide kasus uji (*unit/negative test*).
- Membantu review keamanan statis menggunakan potongan kode yang **telah disamarkan** (tanpa token, API key, email, atau data pribadi nyata).

## 2. Contoh Saran AI yang Diterima vs Ditolak

| Konteks | Saran AI | Keputusan | Verifikasi |
|---|---|---|---|
| Minggu 9 (`Riverpod`) | Menggunakan `StateProvider` gaya Riverpod lama & filter case-sensitive | **Ditolak / Dikoreksi** | Disesuaikan dengan API Riverpod 3.x dan filter case-insensitive lalu diuji lewat `flutter test`. |
| Minggu 15 (`TLS`) | Bypass `badCertificateCallback => true` untuk kemudahan staging | **Ditolak** | Melanggar OWASP M5; dikunci ke `false` pada `buildPinnedDio`. |
| Minggu 14–15 (`Sanitasi`) | Pola regex penyamaran email, Bearer token, JWT, dan key-value sensitif | **Diterima** | Diverifikasi melalui `log_sanitizer_test.dart` dan `secure_logger_test.dart`. |

## 3. Batasan & Tanggung Jawab

Seluruh kode dan dokumentasi yang masuk ke repositori telah ditinjau ulang, diformat (`dart format`), dianalisis (`flutter analyze`), dan diuji (`flutter test`) secara mandiri oleh mahasiswa.
