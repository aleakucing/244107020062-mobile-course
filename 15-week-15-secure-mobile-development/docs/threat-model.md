# Threat Model & Pemetaan OWASP Mobile Top 10 (2024)

## 1. Empat Pertanyaan Threat Modeling

1. **Apa yang sedang kita bangun?**
   Ekosistem aplikasi Flutter portofolio (`clean_notes`, `campus_notify`, `ai_feature_integration`, dan `secure_mobile_lab`) yang mengelola catatan mahasiswa, sesi autentikasi token, komunikasi REST/HTTPS, serta integrasi AI.
2. **Apa yang bisa salah?**
   Kebocoran token sesi melalui `SharedPreferences`/log debug, penyalahgunaan API key AI di sisi client, intersepsi trafik HTTP cleartext atau MITM tanpa pinning, akses tidak sah (403/IDOR), serta ekstraksi data lokal lewat backup Android.
3. **Apa yang kita lakukan untuk menanganinya?**
   Menyimpan token melalui abstraksi `TokenStore` (`FlutterSecureStorage`), memblokir cleartext HTTP & menyiapkan `buildPinnedDio`, menyamarkan log melalui `SecureLogger`, menegakkan validasi HTTPS (`AppConfig`), serta menyiapkan snippet hardening Android (`allowBackup="false"`, `usesCleartextTraffic="false"`, `network_security_config.xml`).
4. **Apakah penanganan kita cukup?**
   Cukup untuk tingkat prototipe/akademik dengan verifikasi unit & widget test, tetapi sebelum rilis produksi tetap diperlukan backend proxy untuk API key AI, uji TLS/pinning ke server live, serta audit build rilis dengan obfuscation (`--obfuscate --split-debug-info=build/symbols`).

## 2. Pemetaan OWASP Mobile Top 10 (2024)

| Kode | Kategori OWASP 2024 | Relevansi pada Proyek Repo | Kontrol / Mitigasi |
|---|---|---|---|
| **M1** | Improper Credential Usage | API key AI (`W10`) & kredensial endpoint | Larangan hardcode secret; `--dart-define` hanya untuk konfigurasi publik; API key berbayar wajib di backend proxy. |
| **M2** | Inadequate Supply Chain Security | Dependensi Pub (`dio`, `flutter_secure_storage`, dll.) | Audit berkala `flutter pub outdated` & CI verifikasi otomatis. |
| **M3** | Insecure Authentication/Authorization | Siklus token `campus_notify` (W6) & `AuthSessionManager` (W15) | Rotasi token 401, pencabutan sesi saat logout/refresh gagal, penanganan 403 tanpa bocor detail internal. |
| **M4** | Insufficient Input/Output Validation | Validasi URL endpoint & input pengguna | `AppConfig.validateHttpsEndpoint` menolak `http://`, URL kosong, dan `user:pass@host`. |
| **M5** | Insecure Communication | Panggilan REST/API jaringan | Wajib HTTPS, `usesCleartextTraffic="false"`, `buildPinnedDio` (`badCertificateCallback = false`). |
| **M6** | Inadequate Privacy Controls | Log debug, telemetry, dan tampilan UI | `SecureLogger.redactSensitive` & `maskedAccessPreview()` mencegah PII/token tampil utuh. |
| **M7** | Insufficient Binary Protections | Build APK/AAB rilis | Rekomendasi `--obfuscate --split-debug-info=build/symbols` dan penonaktifan `debuggable`. |
| **M8** | Security Misconfiguration | `AndroidManifest.xml` default | Snippet `allowBackup="false"`, `networkSecurityConfig`, dan review `exported="false"`. |
| **M9** | Insecure Data Storage | Penyimpanan token vs preferensi biasa | Token disimpan di `FlutterSecureStorage` (Keystore/Keychain), bukan `SharedPreferences`. |
| **M10** | Insufficient Cryptography | Enkripsi penyimpanan & TLS | Mengandalkan OS Keystore/Keychain dan TLS standar platform, tanpa kriptografi buatan sendiri. |

## 3. Tabel Aset Aplikasi & Risiko Awal

| No | Aset Aplikasi | Ancaman Utama | Kontrol Tersedia | Likelihood | Impact | Risiko Awal |
|---|---|---|---|---|---|---|
| 1 | Access & Refresh Token | Pencurian dari storage lokal / backup / log | `SecureTokenStore`, `allowBackup="false"`, `SecureLogger` | Sedang | Tinggi | **Tinggi** |
| 2 | API Key Layanan AI | Ekstraksi dari binary client / repo Git | Tidak di-commit; wajib backend proxy untuk produksi | Tinggi | Tinggi | **Kritis** |
| 3 | Data Catatan Mahasiswa (`clean_notes`) | Akses tidak sah antar perangkat / backup | Penyimpanan lokal terisolasi & `allowBackup="false"` | Rendah | Sedang | **Sedang** |
| 4 | Trafik Jaringan API | Penyadapan MITM / downgrade HTTP | HTTPS wajib, `network_security_config.xml`, `buildPinnedDio` | Sedang | Tinggi | **Tinggi** |
| 5 | Log Aplikasi & Crash Report | Kebocoran PII/token ke logcat atau AI | `SecureLogger` (`kDebugMode` + redaksi) & `LogSanitizer` | Sedang | Sedang | **Sedang** |
| 6 | Keystore Signing Rilis | Kebocoran kunci rilis di repositori | Tidak disimpan di repo; dikelola via GitHub Actions Secrets | Rendah | Kritis | **Tinggi** |
