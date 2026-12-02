# Risk Register & Mini Project Industry Challenge (Minggu 15)

## 1. Register Risiko Sisa (*Residual Risk*)

| ID | Risiko Sisa | Kontrol yang Diterapkan | Keputusan | Justifikasi Tertulis | Pemilik | Target Tinjau |
|---|---|---|---|---|---|---|
| **RSK-01** | Ekstraksi `--dart-define` jika disalahgunakan untuk secret | Dokumentasi larangan + `AppConfig` hanya untuk URL publik | **Mitigasi Sebagian** | Nilai publik (`API_BASE_URL`) aman; API key berbayar tetap wajib dipindahkan ke backend proxy sebelum rilis publik. | Pengembang Mobile & Backend | Sebelum rilis beta eksternal |
| **RSK-02** | Kegagalan koneksi saat sertifikat server dirotasi (pinning) | `buildPinnedDio` + komentar backup pin di `network_security_config.xml` | **Mitigasi Sebagian** | Pinning aktif membutuhkan koordinasi jadwal rotasi CA dengan tim infrastruktur. | Pengembang Mobile & DevOps | Setiap pembaruan sertifikat TLS |
| **RSK-03** | Folder `android/` tidak terlacak di repo portofolio | Snippet hardening terdokumentasi di `config/android-hardening/` | **Diterima** | Sesuai konvensi `.gitignore` mata kuliah; wajib diterapkan ulang saat proyek masuk repositori produksi. | Pengembang Mobile | Saat migrasi ke repo rilis |
| **RSK-04** | Belum dilakukan pengujian dinamis (MobSF / perangkat root / MITM live) | Unit & widget test keamanan + audit statis `flutter analyze` | **Diterima** | Keterbatasan perangkat & server staging live pada lingkungan praktikum; tidak dipalsukan. | QA & Pengembang Mobile | Sprint pra-rilis produksi |
| **RSK-05** | Kebocoran token melalui log atau tampilan debug | `SecureLogger` (`kDebugMode` + redaksi) & `maskedAccessPreview` | **Diperbaiki** | Terverifikasi melalui unit test redaksi dan widget test UI. | Pengembang Mobile | Setiap PR fitur autentikasi |

---

## 2. Mini Project / Industry Challenge

**Skenario:** Aplikasi kampus untuk pengumuman akademik dan catatan mahasiswa (`campus_notify` + `clean_notes`).

- **3 Aset Paling Kritis:**
  1. Token autentikasi sesi mahasiswa (access & refresh token).
  2. API key layanan AI/notifikasi eksternal.
  3. Data pribadi & catatan akademik mahasiswa.
- **2 Kontrol Wajib Sebelum Rilis:**
  1. Penyimpanan token eksklusif di `FlutterSecureStorage` + pencabutan sesi saat logout/401 gagal.
  2. Pemaksaan HTTPS (`usesCleartextTraffic="false"`) dan pemindahan seluruh API key privat ke backend proxy.
- **2 Risiko yang Diterima Secara Sadar (dengan Alasan):**
  1. Tidak menerapkan anti-tampering/root-detection agresif pada versi awal karena tingginya false positive pada perangkat mahasiswa dan keterbatasan jadwal sprint.
  2. Certificate pinning ditunda hingga backend kampus memiliki SOP rotasi sertifikat & backup pin agar tidak menyebabkan downtime massal.
- **Rencana Verifikasi 1 Sprint:**
  - Hari 1–2: Terapkan `SecureTokenStore`, `SecureLogger`, dan snippet `AndroidManifest`/`network_security_config`.
  - Hari 3: Jalankan unit & widget test keamanan + `flutter analyze --fatal-infos`.
  - Hari 4: Uji manual alur login, 401 refresh, 403 forbidden, dan logout pada perangkat uji.
  - Hari 5: Review dependensi (`flutter pub outdated`) dan pembaruan risk register.
- **Trade-off Keamanan vs Kegunaan vs Jadwal:**
  Menambahkan MFA perangkat atau pinning ketat meningkatkan keamanan, tetapi menambah friksi login dan risiko putus koneksi jika infrastruktur belum siap. Memprioritaskan secure storage, HTTPS wajib, redaksi log, dan backend proxy memberikan penurunan risiko terbesar dalam batas jadwal 1 sprint.
