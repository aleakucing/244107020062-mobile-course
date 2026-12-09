# Arsitektur Aplikasi Portofolio Final (`clean_notes` & Ekosistem Minggu 6–15)

## 1. Diagram Arsitektur Clean Architecture & Lapisan Lintas Modul

```mermaid
flowchart TD
  UI["Presentation Layer\n(Pages, Widgets, Riverpod Providers)"] --> UC["Domain Layer\n(Entities, Use Cases, Repository Interfaces)"]
  DATA["Data Layer\n(Repository Impl, SQLite / SharedPreferences)"] --> UC
  UI -. "Integrasi Modul Lintas Minggu" .-> AUTH["W6 & W15: AuthSessionManager & SecureTokenStore"]
  UI -.-> AI["W10: AI Service & Sanitasi Prompt"]
  UI -.-> PERF["W11: Pagination, Cache & Profiling"]
  UI -.-> MON["W14: TelemetryService & LogSanitizer"]
  CI["W12–W13: Unit/Widget Tests & GitHub Actions CI/CD"] -. "Verifikasi Otomatis" .-> UI
```

## 2. Alur Data End-to-End (Contoh: Tambah & Muat Catatan)

1. **UI (`Presentation`)**: Pengguna memasukkan judul/isi catatan dan menekan simpan.
2. **State Management (Riverpod)**: Provider memanggil use case pada lapisan `Domain` dan mengubah state UI (loading → data/error).
3. **Domain (`Use Case` & `Repository Interface`)**: Memvalidasi aturan bisnis tanpa bergantung pada detail SQLite/HTTP.
4. **Data (`Repository Impl`)**: Menyimpan/membaca catatan melalui penyimpanan lokal (`sqflite`/`shared_preferences`).
5. **Penanganan Error**: Kegagalan I/O ditangkap di lapisan Data/Provider, disamarkan bila dicatat ke telemetry (`LogSanitizer`), dan ditampilkan sebagai pesan ramah pengguna di UI.

## 3. Keputusan Arsitektur & Trade-off

| Keputusan | Alasan Dipilih | Alternatif yang Tidak Dipilih | Trade-off |
|---|---|---|---|
| Clean Architecture (Presentation / Domain / Data) | Memisahkan aturan bisnis dari UI & storage sehingga mudah diuji dengan fake repository. | Satu file `StatefulWidget` monolitik | Jumlah file lebih banyak di awal, tetapi pemeliharaan & pengujian jauh lebih terstruktur. |
| Riverpod untuk State Management | Deklaratif, mudah di-override pada widget test, dan mendukung dependency injection. | `setState` murni lintas halaman | Memerlukan pemahaman kurva belajar provider, namun menghindari *prop drilling*. |
| Abstraksi `TokenStore` & `TelemetryService` | Memungkinkan pengujian offline tanpa ketergantungan keystore perangkat atau dashboard Firebase live. | Memanggil SDK langsung di dalam widget | Menambah lapisan interface, tetapi meningkatkan testabilitas dan keamanan. |
