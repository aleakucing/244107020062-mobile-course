# Strategi & Ringkasan Pengujian (Minggu 16)

## 1. Piramida Pengujian

1. **Unit Test**: Menguji logika domain, parser Semantic Versioning (W13), sanitasi log & telemetry (W14), serta validasi HTTPS, `TokenStore`, `AuthSessionManager`, `SecureLogger`, dan `buildPinnedDio` (W15).
2. **Fake Repository / In-Memory Test**: Menguji alur layanan tanpa jaringan atau perangkat fisik (`FakeTokenStore`, `InMemoryAnalyticsTracker`, `InMemoryCrashReporter`).
3. **Widget Test**: Memverifikasi perilaku UI utama pada setiap proyek tanpa memerlukan emulator berat.
4. **Static Analysis & Format Gate**: `dart format --output=none --set-exit-if-changed .` dan `flutter analyze`.

## 2. Status Pengujian Proyek Terbaru (Hasil Verifikasi Aktual)

| Proyek | Format | Static Analysis | Automated Tests (`--coverage`) | Status |
|---|---|---|---|---|
| `13-week-13-ci-cd-automation` | Lulus (`0 changed`) | `flutter analyze --fatal-infos` (0 issues) | **5/5 tests lulus** (`app_version_test`, `widget_test`) | Terverifikasi lokal + perangkat Android 14 |
| `14-week-14-deployment-monitoring` | Lulus (`0 changed`) | `flutter analyze --fatal-infos` (0 issues) | **7/7 tests lulus** (`log_sanitizer_test`, `telemetry_service_test`, `widget_test`) | Terverifikasi lokal + perangkat Android 14 |
| `15-week-15-secure-mobile-development` | Lulus (`0 changed`) | `flutter analyze --fatal-infos` (0 issues) | **13/13 tests lulus** (6 file unit, negative & widget test) | Terverifikasi lokal + perangkat Android 14 (`adb run-as`) |

## 3. Status CI/CD

- [`.github/workflows/ci.yml`](../../.github/workflows/ci.yml) menjalankan matrix `07`, `10`, `11`, `12`, `13`, `14`, `15` untuk `pub get`, `dart format`, `flutter analyze`, dan `flutter test --no-pub --coverage`.
- [`.github/workflows/android-release-artifact.yml`](../../.github/workflows/android-release-artifact.yml) membangun `app-release.apk` & `app-release.aab` dan mengunggah artifact `android-builds`.

## 4. Celah Pengujian yang Masih Terbuka (Jujur)

- Pengujian E2E pada perangkat fisik untuk alur penuh lintas layar.
- Uji certificate pinning terhadap server TLS staging dengan sertifikat palsu/kadaluarsa.
- Verifikasi dashboard live Firebase Crashlytics & Google Play Internal Testing.
