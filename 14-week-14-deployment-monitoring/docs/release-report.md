# Laporan Rilis Beta & Monitoring (Minggu 14)

## 1. Identitas Kandidat Rilis

- **Nama Proyek:** `deployment_monitoring_lab`
- **Versi:** `1.0.0+2` (kenaikan `buildNumber` dari `+1` ke `+2`)
- **Commit / Tag:** `[ISI_COMMIT_SHA_ATAU_TAG_SETELAH_PUSH]`
- **Status Pemeriksaan Lokal:** `flutter pub get`, `dart format`, `flutter analyze --fatal-infos`, dan `flutter test --coverage` lulus.

## 2. Jalur Distribusi & Keterbatasan Jujur

- **Jalur Utama yang Direncanakan:** Google Play Console — Track **Internal Testing** (menggunakan artefak `.aab` bertanda tangan rilis).
- **Alternatif Akademik:** Firebase App Distribution (untuk distribusi cepat ke daftar email tester internal).
- **Keterbatasan Saat Ini (Jujur):** Akun Google Play Console berbayar, proyek Firebase live (`google-services.json` / `firebase_options.dart`), dan sesi distribusi ke perangkat beta eksternal **belum dihubungkan** pada repositori ini. Oleh karena itu, bukti dashboard live tidak disertakan dan tidak disimulasikan secara palsu; seluruh abstraksi telemetry, penyamaran log, dan error handler diuji secara lokal melalui unit & widget test.

## 3. Skema Event Analytics Non-Sensitif

| Event Name | Parameter | Contoh Nilai | Larangan PII |
|---|---|---|---|
| `beta_feedback_sent` | `screen_name` | `home` | Dilarang mengirim `email`, `user_id`, `phone`, `token`, `password`, `api_key`. |

`LogSanitizer.sanitizeParameters` secara otomatis membuang key sensitif dan menyamarkan pola email/token pada nilai string sebelum diteruskan ke tracker.

## 4. Hasil Uji Telemetry

| Pengujian | Mode | Status | Catatan |
|---|---|---|---|
| Event `beta_feedback_sent` | Simulasi lokal (`InMemoryAnalyticsTracker`) | Lulus (unit + widget test) | Parameter sensitif otomatis terhapus. |
| Error non-fatal (`non_fatal_beta_check`) | Simulasi lokal (`InMemoryCrashReporter`) | Lulus (unit + widget test) | Pesan error tersamarkan sebelum dicatat. |
| Error fatal (`FlutterError.onError` / `PlatformDispatcher`) | Abstraksi siap sambung | Teruji di unit test | Pengujian dashboard Firebase Crashlytics live menunggu konfigurasi FlutterFire. |

## 5. Kerangka Triage & Keputusan Rilis

| Kategori Temuan | Dampak | Keputusan Rilis |
|---|---|---|
| Crash pada alur utama / kebocoran data | Kritis (*Blocker*) | **Tahan / Rollback** — perbaiki sebelum rilis ulang (`buildNumber` naik). |
| Error non-fatal pada alur sekunder | Sedang | **Lanjut dengan catatan** — jadwalkan perbaikan di patch berikutnya. |
| Masalah tampilan minor | Rendah | **Lanjut** — catat di backlog. |

### Template Laporan Bug Tester Beta
- **Versi Aplikasi:** `1.0.0+2`
- **Perangkat & OS:** `[Isi merek/model & versi Android]`
- **Langkah Reproduksi:** `1. ... 2. ...`
- **Hasil Aktual vs Diharapkan:** `[Isi]`
- **Lampiran Log:** Wajib sudah melalui `LogSanitizer`.

## 6. Penggunaan AI & Sanitasi Log

Sebelum menempelkan potongan stack trace atau log jaringan ke alat AI untuk membantu triage:
- **Contoh log mentah (jangan dikirim):** `GET https://api.example.ac.id/profile?api_key=demo123 Authorization: Bearer eyJhbGciOiJIUzI1NiJ9.payload.sig user=mahasiswa@polinema.ac.id`
- **Hasil setelah `LogSanitizer.sanitize`:** `GET https://api.example.ac.id/profile?api_key=[REDACTED] Authorization: Bearer [REDACTED_TOKEN] user=[REDACTED_EMAIL]`
- **Verifikasi manual:** Selalu periksa ulang teks hasil sanitasi sebelum dikirim ke layanan eksternal.
