# Minggu 13: CI/CD Automation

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

Minggu 13 menerapkan otomasi **Continuous Integration & Continuous Delivery (CI/CD)** untuk proyek Flutter menggunakan **GitHub Actions**. Pipeline mencakup pengecekan format kode, analisis statis, pengujian otomatis beserta cakupan (*coverage*), serta alur build artefak Android (`APK` & `AAB`) yang diunggah sebagai artifact workflow.

## Artefak & Struktur File

- [`pubspec.yaml`](./pubspec.yaml) — Konfigurasi proyek `ci_cd_lab` (`version: 1.0.0+1`).
- [`lib/app_version.dart`](./lib/app_version.dart) — Parser & utilitas Semantic Versioning (`major.minor.patch+build`).
- [`lib/main.dart`](./lib/main.dart) — Tampilan ringkasan versi & 4 tahapan pipeline CI/CD.
- [`test/app_version_test.dart`](./test/app_version_test.dart) & [`test/widget_test.dart`](./test/widget_test.dart) — Unit test dan widget test otomatis.
- [`docs/ci-cd-pipeline.md`](./docs/ci-cd-pipeline.md) — Dokumentasi arsitektur pipeline, APK vs AAB, versioning, secrets, dan risiko keamanan tersisa.
- [`docs/workflow-reference.yml`](./docs/workflow-reference.yml) — Contoh referensi workflow single-project Flutter.
- [`../.github/workflows/ci.yml`](../.github/workflows/ci.yml) — Workflow CI aktif untuk seluruh proyek Flutter di repositori ini.
- [`../.github/workflows/android-release-artifact.yml`](../.github/workflows/android-release-artifact.yml) — Workflow build APK & AAB + upload artifact `android-builds`.

## Pemeriksaan Otomatis yang Dijalankan

| Tahap | Perintah | Tujuan |
|---|---|---|
| Dependensi | `flutter pub get` | Memastikan seluruh package ter-resolve. |
| Format | `dart format --output=none --set-exit-if-changed .` | Menolak kode yang belum terformat standar Dart. |
| Analisis Statis | `flutter analyze --fatal-infos` | Menangkap error, warning, dan lint. |
| Pengujian | `flutter test --no-pub --coverage` | Menjalankan seluruh unit & widget test + menghasilkan `lcov.info`. |
| Build Artefak | `flutter build apk --release` & `appbundle --release` | Menghasilkan artefak uji Android pada workflow artifact. |

## Bukti Tampilan Aplikasi & Eksekusi CI/CD

| Tampilan `CiCdStatusApp` pada Android 14 (Infinix X6739) |
| :---: |
| ![CI/CD Automation Lab](screenshots/01-cicd-app-home.png) |
| *Menampilkan versi `1.0.0+1`, rencana rilis `1.1.0+2`, dan 4 tahap pipeline otomatis* |

- **Verifikasi Lokal:** `flutter pub get`, `dart format --output=none --set-exit-if-changed .`, `flutter analyze --fatal-infos` (0 issues), dan `flutter test --no-pub --coverage` (**5/5 tests lulus**, `coverage/lcov.info` terbentuk).
- **Build & Instalasi Perangkat Uji:** `flutter build apk --debug` berhasil dibangun dan dijalankan pada `Infinix X6739` (Android 14 / API 34).
- **Status Bukti GitHub Actions (Jujur):** Tautan run GitHub Actions di bawah perlu diisi setelah commit di-push ke remote GitHub:
  - **Commit SHA:** `[ISI_COMMIT_SHA_SETELAH_PUSH]`
  - **URL Run CI:** `[ISI_URL_GITHUB_ACTIONS_CI]`
  - **URL Run Build Artifact:** `[ISI_URL_GITHUB_ACTIONS_ARTIFACT]`
  - **Panduan Screenshot Tambahan:** Lihat [`screenshots/README.md`](./screenshots/README.md).

## Refleksi (Codelab #13)

1. **Mengapa pemeriksaan format, analisis statis, dan pengujian perlu berjalan otomatis di CI meskipun sudah bisa dijalankan lokal?**
   Karena pemeriksaan lokal bergantung pada disiplin individu dan perbedaan lingkungan perangkat. CI menjamin setiap commit dan Pull Request diverifikasi secara objektif pada lingkungan yang bersih dan konsisten sebelum masuk ke branch utama.
2. **Apa perbedaan peran APK dan AAB dalam alur distribusi Android?**
   `APK` cocok untuk pemasangan langsung dan uji coba cepat di perangkat internal, sedangkan `AAB` (*Android App Bundle*) adalah format standar Google Play Console agar Play Store dapat menghasilkan paket teroptimasi sesuai arsitektur perangkat pengguna.
3. **Mengapa secrets dan keystore tidak boleh disimpan di dalam repositori kode?**
   Karena riwayat Git mudah tersalin dan sulit dibersihkan total jika kredensial pernah ter-commit. Menyimpannya di GitHub Actions Secrets dengan prinsip *least privilege* mencegah kebocoran kunci signing dan penyalahgunaan API.
