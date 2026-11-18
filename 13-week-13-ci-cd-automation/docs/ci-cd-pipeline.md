# Dokumentasi Pipeline CI/CD Flutter

## 1. Alur Pipeline

```mermaid
flowchart LR
  A["Push / Pull Request / Tag v*"] --> B["GitHub Actions Runner (ubuntu-latest)"]
  B --> C["flutter pub get"]
  C --> D["dart format --output=none --set-exit-if-changed ."]
  D --> E["flutter analyze"]
  E --> F["flutter test --no-pub --coverage"]
  F --> G["Build APK & AAB (Workflow Artifact)"]
  G --> H["Upload Artifact android-builds (7 hari)"]
```

## 2. Trigger & Prinsip Least Privilege

- **CI Verifikasi (`.github/workflows/ci.yml`)**: berjalan pada `push` dan `pull_request` ke branch `main` dan `develop`, serta dapat dijalankan manual lewat `workflow_dispatch`.
- **Build Artifact (`.github/workflows/android-release-artifact.yml`)**: berjalan manual lewat `workflow_dispatch` (dengan pilihan folder proyek) atau saat `push` tag rilis `v*`.
- **Permissions**: kedua workflow menggunakan `permissions: { contents: read }` (prinsip *least privilege*).
- **Concurrency**: memakai `group: ${{ github.workflow }}-${{ github.ref }}` dengan `cancel-in-progress: true` agar run lama pada branch yang sama otomatis dibatalkan saat ada commit baru.
- **Keamanan PR Fork**: Pull Request dari fork eksternal tidak diberi akses ke `secrets` agar kredensial tidak bocor lewat skrip PR.

## 3. APK vs AAB & Catatan Folder `android/`

| Artefak | Format | Kegunaan Utama |
|---|---|---|
| `app-release.apk` | Android Package | Pengujian cepat/instalasi langsung pada perangkat uji internal. |
| `app-release.aab` | Android App Bundle | Format wajib distribusi ke Google Play Console (Internal Testing hingga Production). |

Karena `.gitignore` pada repositori portofolio ini mengabaikan folder native (`**/android/`, `**/ios/`, dll.), workflow `android-release-artifact.yml` menjalankan `flutter create --platforms=android --org id.ac.polinema .` pada runner sebelum `flutter build apk --release` dan `flutter build appbundle --release`.

> **Catatan Signing:** Build pada workflow artifact menggunakan konfigurasi default template Flutter untuk verifikasi CI/internal, **bukan** release signing produksi Play Store. Release signing produksi wajib menggunakan keystore yang disimpan terenkripsi di GitHub Actions Secrets pada workflow rilis terbatas.

## 4. Skema Semantic Versioning

- Versi aktif: `1.0.0+1` (`versionName: 1.0.0`, `buildNumber: 1`).
- Rencana rilis patch berikutnya: `1.0.1+2` (tag `v1.0.1`).
- Rencana rilis minor berikutnya: `1.1.0+2` (tag `v1.1.0`).
- Setiap unggahan baru ke Google Play Console mewajibkan `buildNumber` (`versionCode`) selalu bertambah secara monoton.

## 5. Secrets vs Konfigurasi Publik

| Kategori | Contoh | Cara Pengelolaan |
|---|---|---|
| Konfigurasi publik | `API_BASE_URL` staging, nama environment | `--dart-define` atau konfigurasi publik non-sensitif. |
| Rahasia build/rilis | Keystore `.jks`, `KEYSTORE_PASSWORD`, `KEY_ALIAS`, service account Play Console | GitHub Actions Secrets (terenkripsi, tidak pernah di-commit). |
| Rahasia backend/API berbayar | API key LLM, token admin, database credentials | Backend proxy / secret manager server (bukan di aplikasi client). |

## 6. Pemeriksaan Otomatis & Risiko Keamanan Tersisa

**Pemeriksaan yang sudah berjalan otomatis:**
1. `flutter pub get` (validasi resolusi dependensi).
2. `dart format --output=none --set-exit-if-changed .` (konsistensi format).
3. `flutter analyze` / `flutter analyze --fatal-infos` (analisis statis).
4. `flutter test --no-pub --coverage` (unit & widget test + laporan cakupan).
5. Build APK & AAB + upload artifact (`android-release-artifact.yml`).

**Risiko yang masih perlu ditangani sebelum rilis produksi:**
- Penambahan signing produksi berbasis GitHub Actions Secrets + environment protection rules.
- Aktivasi Branch Protection Rules pada branch `main` di pengaturan GitHub agar PR tidak bisa di-merge jika CI merah.
- Pemindaian kerentanan dependensi berkala (`flutter pub outdated` / Dependabot).
- Review manual oleh rekan tim untuk perubahan keamanan & konfigurasi workflow.
