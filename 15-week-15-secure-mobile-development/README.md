# Minggu 15: Secure Mobile Development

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

## Ringkasan Praktikum

Minggu 15 menerapkan prinsip **Secure Mobile Development** berbasis **OWASP Mobile Top 10 (2024)** melalui threat modeling, review keamanan kode, risk register, konfigurasi hardening Android, dan implementasi proyek Flutter ter-hardening (`secure_mobile_lab`).

## Perbaikan Keamanan Nyata yang Diterapkan

| Area | Sebelum | Sesudah | Verifikasi |
|---|---|---|---|
| Penyimpanan Token | Risiko penyimpanan di storage biasa / sulit diuji | Abstraksi `TokenStore` + `SecureTokenStore` (`FlutterSecureStorage`) | `test/token_store_test.dart` |
| Siklus Sesi & 401/403 | Risiko sesi menggantung atau bocor detail error | `AuthSessionManager` rotasi 401, hapus sesi saat gagal, pesan 403 umum | `test/auth_session_manager_test.dart` & `test/widget_test.dart` |
| Validasi Endpoint | Risiko `http://` atau kredensial di URL | `AppConfig.validateHttpsEndpoint` wajib HTTPS | `test/app_config_test.dart` |
| Logging & UI | Potensi cetak token/email di log debug | `SecureLogger` (`kDebugMode` + redaksi) & `maskedAccessPreview` | `test/secure_logger_test.dart` |
| Transport TLS | Tanpa pembatasan CA | `buildPinnedDio` (`badCertificateCallback = false`) + `network_security_config.xml` | `test/pinned_dio_test.dart` |

> **Keterbatasan Uji (Jujur):** Pengujian dinamis dengan MobSF dan server TLS staging live untuk uji penolakan sertifikat palsu belum dijalankan pada repositori ini dan dicatat sebagai risiko sisa di [`docs/risk-register.md`](./docs/risk-register.md). Pemeriksaan storage lokal pada perangkat uji `Infinix X6739` (Android 14) melalui `adb shell run-as id.ac.polinema.secure_mobile_lab ls -la shared_prefs` telah dilakukan dan memastikan direktori `shared_prefs` kosong (tidak ada token plaintext).

## Hasil Pengujian & Dokumentasi Tampilan (Infinix X6739, Android 14)

- **Analisis & Pengujian:** `flutter analyze --fatal-infos` (0 issues) dan `flutter test --no-pub --coverage` (**13/13 tests lulus**, mencakup unit test, negative test, dan widget test).

| Kondisi Awal (HTTPS & Belum Login) | Setelah Login (Token Tersamarkan) | Simulasi 403 (Pesan Umum) |
| :---: | :---: | :---: |
| ![Initial](screenshots/01-secure-lab-initial.png) | ![Masked Token](screenshots/02-masked-session-ui.png) | ![Forbidden 403](screenshots/03-forbidden-403-state.png) |
| *Validasi endpoint HTTPS publik* | *Token tampil tersamarkan (`demo_a...[TERSAMARKAN]`)* | *Akses ditolak tanpa bocor detail internal* |

## Dokumentasi & Konfigurasi

- [`docs/threat-model.md`](./docs/threat-model.md) — 4 pertanyaan threat modeling, pemetaan OWASP Mobile Top 10 (2024), dan 6 aset aplikasi.
- [`docs/security-review.md`](./docs/security-review.md) — Temuan keamanan berbasis kode repo + hasil audit aktual.
- [`docs/risk-register.md`](./docs/risk-register.md) — Register risiko sisa & Mini Project Industry Challenge.
- [`docs/ai-security-review.md`](./docs/ai-security-review.md) — Prompt AI tersamarkan, checklist verifikasi, dan Refactoring Challenge.
- [`config/android-hardening/AndroidManifest.snippet.xml`](./config/android-hardening/AndroidManifest.snippet.xml) & [`config/android-hardening/network_security_config.xml`](./config/android-hardening/network_security_config.xml) — Snippet hardening Android.
- [`screenshots/README.md`](./screenshots/README.md) — Panduan bukti visual tersamarkan.

## Refleksi (Codelab #15)

1. **Mengapa `--dart-define` tidak boleh digunakan untuk menyimpan API key privat?**
   Karena nilai `--dart-define` tetap dikompilasi ke dalam binary aplikasi client yang dapat diekstrak melalui reverse engineering; rahasia harus berada di backend proxy.
2. **Mengapa `SharedPreferences` tidak cocok untuk menyimpan access/refresh token?**
   `SharedPreferences` menyimpan data dalam file XML biasa tanpa enkripsi berbasis hardware Keystore/Keychain, sehingga lebih rentan terbaca melalui backup atau perangkat yang dikompromikan.
3. **Apa risiko operasional dari certificate pinning jika tidak direncanakan dengan baik?**
   Jika sertifikat server dirotasi tanpa backup pin yang sudah tertanam di aplikasi, seluruh pengguna aplikasi lama dapat gagal terhubung ke server.
4. **Mengapa negative test penting dalam pengujian keamanan?**
   Karena positive test hanya membuktikan alur normal berjalan, sedangkan negative test membuktikan aplikasi benar-benar menolak input berbahaya (seperti `http://`, 401 gagal refresh, 403, atau byte CA kosong).
