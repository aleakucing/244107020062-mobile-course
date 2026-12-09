# Ringkasan Kesiapan Rilis & Keamanan (Minggu 13–15)

## 1. CI/CD Automation (Minggu 13)
- Pipeline CI (`.github/workflows/ci.yml`) memverifikasi format, analisis statis, dan pengujian otomatis + coverage pada proyek Flutter di repositori.
- Pipeline artifact (`.github/workflows/android-release-artifact.yml`) membangun `app-release.apk` dan `app-release.aab` serta mengunggahnya sebagai artifact selama 7 hari.

## 2. Deployment & Monitoring (Minggu 14)
- Kandidat rilis beta dinaikkan ke `1.0.0+2`.
- Telemetry dirancang non-sensitif (`beta_feedback_sent` dengan `screen_name`) dan seluruh log disamarkan melalui `LogSanitizer` sebelum digunakan pada proses triage/AI.
- Integrasi live ke Firebase Crashlytics & Google Play Internal Testing terdokumentasi di `14-week-14-deployment-monitoring/docs/firebase-setup.md` dan menunggu akun proyek nyata.

## 3. Secure Mobile Development (Minggu 15)
- Pemetaan OWASP Mobile Top 10 (2024) M1–M10, threat model, security review, dan risk register selesai disusun.
- Kontrol utama yang diimplementasikan: `SecureTokenStore`, `AuthSessionManager` (rotasi 401 & penanganan 403), `AppConfig.validateHttpsEndpoint`, `SecureLogger`, `buildPinnedDio`, serta snippet hardening Android (`allowBackup="false"`, `usesCleartextTraffic="false"`, `network_security_config.xml`).

## 4. Risiko Sisa Sebelum Produksi
1. API key layanan AI masih perlu dipindahkan ke backend proxy.
2. Release signing produksi perlu dikonfigurasi lewat GitHub Actions Secrets + branch protection.
3. Pengujian dinamis (perangkat fisik, server TLS staging live, dan dashboard Firebase nyata) perlu dijalankan pada sprint pra-rilis.
