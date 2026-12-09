# Expo Readiness Checklist, Q&A Guide & Rubrik Penilaian (Minggu 16)

## 1. Checklist Kesiapan Expo (3 Kategori)

### A. Produk & Demo
- [x] Alur fitur utama proyek (`clean_notes` & modul pendukung W6–W15) terdokumentasi jelas.
- [ ] Build demo siap dijalankan langsung di perangkat/emulator saat hari expo.
- [ ] Video cadangan (*fallback demo*) disiapkan bila koneksi/perangkat bermasalah.

### B. Repository & Engineering
- [x] Struktur direktori Minggu 01–16 rapi dan seluruh tautan di root `README.md` valid.
- [x] Workflow CI (`.github/workflows/ci.yml`) dan artifact build (`.github/workflows/android-release-artifact.yml`) terkonfigurasi.
- [x] Dokumentasi arsitektur, pengujian, AI usage, rilis, dan keamanan tersedia.
- [ ] Tautan run GitHub Actions hijau & screenshot bukti diisi setelah push terakhir.

### C. Kesiapan Rilis & Bukti
- [x] Keterbatasan uji live (Firebase/Play Console/MobSF/perangkat fisik) dicatat jujur tanpa fabrikasi.
- [ ] Presentasi tim & penyerahan peer assessment diisi sesuai pelaksanaan expo nyata.

---

## 2. Susunan Presentasi Expo

1. **Demo Produk (6–8 menit):** Tunjukkan masalah, alur inti aplikasi, dan penanganan error/offline.
2. **Presentasi Teknis (4–5 menit):** Jelaskan Clean Architecture, strategi testing, pipeline CI/CD, dan hardening keamanan.
3. **Tanya Jawab Individu (5–8 menit):** Setiap anggota menjawab pertanyaan teknis sesuai kontribusinya.

---

## 3. Panduan 6 Pertanyaan Q&A Individu & Referensi Repo

1. **Bagaimana alur data dari UI ke storage/API?** → Rujuk [`docs/architecture.md`](./architecture.md) dan `07-week-7-clean-architecture/`.
2. **Mengapa memilih arsitektur & state management ini?** → Rujuk tabel keputusan di [`docs/architecture.md`](./architecture.md).
3. **Bagaimana pengujian memastikan fitur tidak regresi?** → Rujuk [`docs/testing.md`](./testing.md) dan `12-week-12-testing-quality-assurance/`.
4. **Apa yang diperiksa otomatis oleh CI/CD?** → Rujuk [`.github/workflows/ci.yml`](../../.github/workflows/ci.yml) dan `13-week-13-ci-cd-automation/docs/ci-cd-pipeline.md`.
5. **Bagaimana aplikasi melindungi token, log, dan komunikasi jaringan?** → Rujuk `15-week-15-secure-mobile-development/lib/security/` dan `docs/security-review.md`.
6. **Bagian mana yang dibantu AI dan bagaimana verifikasinya?** → Rujuk [`docs/ai-usage.md`](./ai-usage.md).

---

## 4. Template Penyerahan Individu

- **Nama / NIM:** Muchammad Ibrahim Al Amin / 244107020062
- **Ringkasan Kontribusi:** `[Isi ringkasan modul/fitur yang dikerjakan pada proyek tim]`
- **Tautan Bukti (PR / Commit / Test / Docs):** `[Isi tautan PR/commit setelah push]`
- **Refleksi Singkat:** `[Isi pembelajaran paling berdampak]`
- **1 Perbaikan Lanjutan:** Memindahkan API key layanan AI ke backend proxy dan menghubungkan Firebase Crashlytics live.

---

## 5. Model Penilaian & Template Peer Assessment

- **Bobot Nilai:** **60%** Produk & Engineering Tim + **35%** Kontribusi & Pemahaman Individu + **5%** Peer Assessment.
- **Konversi Peer Assessment:** `((rata-rata − 1) ÷ 3) × 5` (skala 1–4, atau tulis *"tidak cukup bukti"* bila tidak dapat menilai).

| Nama Anggota | Kontribusi Teknis (1–4) | Kualitas & Review (1–4) | Komunikasi & Kolaborasi (1–4) | Ketepatan Waktu (1–4) | Rata-rata | Catatan |
|---|---:|---:|---:|---:|---:|---|
| `[ISI_NAMA_ANGGOTA_1]` | - | - | - | - | - | `[Isi saat expo]` |
| `[ISI_NAMA_ANGGOTA_2]` | - | - | - | - | - | `[Isi saat expo]` |
