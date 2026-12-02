# Security Review Report (Minggu 15)

## 1. Ringkasan Temuan Berbasis Kode Repositori

| ID | Temuan | Bukti | Dampak | Kemungkinan | Severity | Mitigasi | Status |
|---|---|---|---|---|---|---|---|
| **SEC-001** | Pemisahan penyimpanan non-sensitif vs token autentikasi | `07-week-7-clean-architecture` memakai `shared_preferences` untuk preferensi; `06-week-6-authentication-security-fcm/campus_notify/lib/data/token_store.dart` & `15-week-15-secure-mobile-development/lib/security/token_store.dart` | Pencurian sesi jika token masuk ke `SharedPreferences` | Sedang | **Tinggi** | Gunakan `SecureTokenStore` (`FlutterSecureStorage`) khusus token dan batasi `SharedPreferences` untuk preferensi non-sensitif. | **Diperbaiki** |
| **SEC-002** | Manajemen API key AI & batas keamanan `--dart-define` | `10-week-10-ai-feature-integration/lib/ai_service.dart` & `15-week-15-secure-mobile-development/lib/security/app_config.dart` | Penyalahgunaan kuota/biaya API jika secret tertanam di client | Tinggi | **Kritis** | Jangan commit secret; gunakan `--dart-define` hanya untuk konfigurasi publik (`API_BASE_URL`), dan pindahkan API key privat ke backend proxy sebelum rilis produksi. | **Mitigasi Sebagian** |
| **SEC-003** | Hardening build & jaringan Android belum terlacak karena `**/android/` di-ignore `.gitignore` | `.gitignore` root & `15-week-15-secure-mobile-development/config/android-hardening/` | Backup data lokal atau cleartext HTTP jika default manifest tidak diubah | Sedang | **Tinggi** | Sediakan snippet `AndroidManifest.snippet.xml` (`allowBackup="false"`, `usesCleartextTraffic="false"`) dan `network_security_config.xml`, serta aktifkan `--obfuscate --split-debug-info=build/symbols` saat rilis. | **Mitigasi Sebagian** |
| **SEC-004** | Risiko kebocoran token/PII pada log debug & tampilan UI | `15-week-15-secure-mobile-development/lib/security/secure_logger.dart` & `auth_session_manager.dart` | Eksposur token melalui logcat atau screenshot | Sedang | **Sedang** | Terapkan `SecureLogger.redactSensitive` (hanya `kDebugMode`) dan `maskedAccessPreview()`. | **Diperbaiki** |
| **SEC-005** | Risiko MITM & kendala operasional rotasi sertifikat pada pinning | `15-week-15-secure-mobile-development/lib/security/pinned_dio.dart` | Penyadapan trafik atau kegagalan koneksi saat CA berganti | Sedang | **Tinggi** | Terapkan `buildPinnedDio` dengan `badCertificateCallback = (_, _, _) => false` dan dokumentasikan backup pin sebelum aktivasi produksi. | **Mitigasi Sebagian** |

## 2. Hasil Audit Otomatis Aktual (`15-week-15-secure-mobile-development/`)

### A. Pencarian Pola Sensitif (`Select-String` pada `lib/`)
Perintah yang dijalankan:
```powershell
Select-String -Path lib\*.dart,lib\**\*.dart -Pattern '(api[_-]?key|secret|password|token)' -CaseSensitive:$false
```
- **Hasil:** Seluruh kecocokan hanyalah nama kelas/variabel (`TokenStore`, `accessToken`, `refreshToken`), komentar larangan secret, pola regex redaksi, dan string demo non-produksi (`demo_access_token_do_not_expose`). **Tidak ditemukan kredensial, API key, atau token asli yang di-hardcode.**

### B. Audit Dependensi (`flutter pub outdated`)
- `dio`: ter-resolve pada `5.12.0` (terbaru).
- `flutter_secure_storage`: ter-resolve pada `9.2.4` (versi mayor `11.2.0` tersedia; dependensi transitif `flutter_secure_storage_macos` dan `js` berstatus *discontinued* pada seri `9.x`).
- **Tindak Lanjut:** Jadwalkan upgrade mayor `flutter_secure_storage` ke `^11.2.0` pada sprint berikutnya disertai uji kompatibilitas platform target.

### C. Pemeriksaan Penyimpanan Lokal pada Perangkat Uji (`adb shell run-as`)
Perintah yang dijalankan pada `Infinix X6739` (Android 14 / API 34) setelah instalasi dan login demo `id.ac.polinema.secure_mobile_lab`:
```bash
adb shell "run-as id.ac.polinema.secure_mobile_lab ls -la shared_prefs"
```
- **Hasil Aktual:** Direktori `shared_prefs` kosong (`total 6`, hanya `.` dan `..`). Tidak ada file XML plaintext yang menyimpan access/refresh token.
