# AI-Assisted Security Review & Refactoring Challenge

## 1. Template Prompt AI 5-Slot (Kode Tersamarkan)

1. **Peran:** Bertindaklah sebagai peninjau keamanan aplikasi Flutter berdasarkan OWASP Mobile Top 10 (2024).
2. **Konteks:** Modul autentikasi & jaringan klien Flutter (tanpa kredensial asli, seluruh URL dan token diganti placeholder).
3. **Kode Tersamarkan:** Cuplikan `TokenStore`, `AuthSessionManager`, `AppConfig`, dan `buildPinnedDio`.
4. **Tugas:** Identifikasi potensi kebocoran token, kesalahan validasi URL, dan risiko konfigurasi TLS, lalu beri saran perbaikan minimal.
5. **Batasan:** Jangan menyarankan menonaktifkan verifikasi TLS (`badCertificateCallback => true`) dan jangan mengasumsikan API key di `--dart-define` aman dari reverse engineering.

## 2. AI Verification Checklist (6 Butir)

- [x] Tidak ada kredensial, token asli, atau PII yang dikirim dalam prompt.
- [x] Setiap temuan AI dicocokkan ulang dengan kode aktual di repositori.
- [x] Saran yang melemahkan keamanan (mis. bypass sertifikat di debug/release) ditolak.
- [x] Perubahan kode diverifikasi dengan `flutter analyze --fatal-infos`.
- [x] Perubahan kode dibuktikan dengan unit/widget test (termasuk negative test).
- [x] Keterbatasan uji live (perangkat fisik, server TLS, MobSF) dicatat secara jujur.

## 3. Temuan yang Diterima vs Ditolak/Dikoreksi

| Saran AI | Keputusan | Alasan Verifikasi Manual |
|---|---|---|
| Tolak `http://` dan `user:pass@host` pada `AppConfig.validateHttpsEndpoint` | **Diterima** | Mencegah cleartext traffic dan kebocoran kredensial di URL; dibuktikan lewat `app_config_test.dart`. |
| Simpan token dengan `FlutterSecureStorage` melalui interface `TokenStore` | **Diterima** | Memisahkan implementasi storage agar mudah diuji dengan `FakeTokenStore` tanpa memodifikasi kode produksi. |
| Gunakan `badCertificateCallback = (_, _, _) => true` sementara untuk staging | **Ditolak** | Membuka celah MITM jika terbawa ke rilis; diganti menjadi selalu `false` pada `buildPinnedDio`. |

## 4. Refactoring Challenge

- **Temuan Prioritas Tinggi:** Potensi kebocoran token penuh pada UI/log dan sesi tidak dibersihkan saat refresh token (401) gagal.
- **Refactor yang Dilakukan:**
  1. Memisahkan `AuthSessionManager` dengan `TokenStore` abstrak dan `maskedAccessPreview()`.
  2. Memastikan respons `401` yang gagal refresh otomatis memanggil `logout()` (`onRevoke` + `tokenStore.clear()`).
  3. Menambahkan `SecureLogger.redactSensitive()` agar log debug tidak pernah mencetak token/email mentah.
- **Bukti Verifikasi:** `test/auth_session_manager_test.dart`, `test/secure_logger_test.dart`, dan `test/widget_test.dart` seluruhnya lulus.
