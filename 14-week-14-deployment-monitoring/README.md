# Minggu 14: Deployment & Monitoring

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

Minggu 14 menyiapkan kandidat rilis beta (`1.0.0+2`), abstraksi **telemetry non-sensitif** (*Analytics* & *Crash Reporting*), utilitas **sanitasi log** sebelum analisis berbantuan AI, serta dokumentasi laporan rilis dan integrasi Firebase.

> **Catatan Kejujuran Keterbatasan:** Integrasi live ke Google Play Console dan dashboard Firebase belum dihubungkan karena membutuhkan akun eksternal dan `google-services.json` proyek nyata. Seluruh perilaku telemetry, error handler, dan sanitasi log diverifikasi secara lokal melalui unit & widget test tanpa memalsukan bukti dashboard.

## Artefak & Struktur File

- [`pubspec.yaml`](./pubspec.yaml) — Kandidat rilis beta `deployment_monitoring_lab` versi `1.0.0+2`.
- [`lib/release_info.dart`](./lib/release_info.dart) — Metadata kandidat rilis (`versionName`, `buildNumber`, `commitRef`, `track`).
- [`lib/log_sanitizer.dart`](./lib/log_sanitizer.dart) — Penyamaran email, Bearer token, JWT, `api_key`/`password`, nomor telepon, dan penyaringan parameter PII.
- [`lib/telemetry_service.dart`](./lib/telemetry_service.dart) — Abstraksi `AnalyticsTracker`, `CrashReporter`, implementasi in-memory, `TelemetryService`, dan pola `installErrorHandlers`.
- [`lib/main.dart`](./lib/main.dart) — UI demo kandidat rilis, tombol kirim umpan balik beta (`beta_feedback_sent`), simulasi error non-fatal, dan uji sanitasi log.
- [`test/log_sanitizer_test.dart`](./test/log_sanitizer_test.dart), [`test/telemetry_service_test.dart`](./test/telemetry_service_test.dart), [`test/widget_test.dart`](./test/widget_test.dart) — Pengujian otomatis.
- [`docs/release-report.md`](./docs/release-report.md) — Laporan rilis beta, kerangka triage, dan keputusan rilis.
- [`docs/firebase-setup.md`](./docs/firebase-setup.md) — Panduan integrasi nyata FlutterFire (Crashlytics & Analytics).
- [`screenshots/README.md`](./screenshots/README.md) — Daftar bukti visual perangkat uji & distribusi live.

## Hasil Verifikasi & Dokumentasi Tampilan (Infinix X6739, Android 14)

- **Analisis & Pengujian:** `flutter analyze --fatal-infos` (0 issues) dan `flutter test --no-pub --coverage` (**7/7 tests lulus**, `coverage/lcov.info` terbentuk).

| Tampilan Awal Kandidat Rilis `1.0.0+2` & Sanitasi Log | Setelah Pemicu Event Beta & Error Non-Fatal |
| :---: | :---: |
| ![Beta Release Home](screenshots/01-beta-release-home.png) | ![Telemetry Recorded](screenshots/02-telemetry-recorded.png) |
| *Metadata rilis beta dan hasil penyamaran log otomatis* | *Event `beta_feedback_sent` & error `NON-FATAL` tercatat lokal* |

## Refleksi (Codelab #14)

1. **Mengapa `buildNumber` harus selalu dinaikkan pada setiap kandidat rilis beta?**
   Google Play Console menolak paket baru dengan `versionCode`/`buildNumber` yang sama atau lebih kecil dari rilis sebelumnya, dan kenaikan `buildNumber` memudahkan pelacakan laporan crash per build.
2. **Mengapa data pribadi (PII) tidak boleh dikirim ke event analytics atau log crash?**
   Log dan dashboard monitoring sering diakses banyak pihak serta disimpan pihak ketiga; mengirim email, token, atau nomor telepon melanggar prinsip privasi dan membuka risiko kebocoran akun.
3. **Kapan tim harus memilih menahan atau melakukan rollback rilis beta?**
   Ketika ditemukan crash pada alur inti, kegagalan autentikasi/transaksi, atau kebocoran data sensitif yang berdampak pada sebagian besar pengguna uji.
