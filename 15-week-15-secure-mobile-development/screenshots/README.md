# Bukti Visual Keamanan (Minggu 15)

Seluruh tangkapan layar asli diambil dari perangkat uji `Infinix X6739` (Android 14) tanpa menampilkan token penuh atau kredensial nyata:

- `01-secure-lab-initial.png` — Konfigurasi publik HTTPS (`API_BASE_URL`) dan status awal belum login.
- `02-masked-session-ui.png` — Status setelah login demo dengan preview token tersamarkan (`demo_a...[TERSAMARKAN]`).
- `03-forbidden-403-state.png` — Penanganan respons `403` dengan pesan error umum tanpa detail internal.

> Pengujian dinamis MobSF dan uji MITM ke server TLS live tidak dipalsukan dan tercatat di `docs/risk-register.md`.
