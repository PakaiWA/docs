# Project Context

Konteks tingkat tinggi, batasan sistem, dan terminologi domain untuk situs dokumentasi pengembang **PakaiWA** ([PakaiWA.web.id](https://pakaiwa.web.id/docs/)).

---

## 1. Project Purpose
Repositori ini berfungsi sebagai pusat dokumentasi teknis publik dan panduan integrasi REST API bagi para pengembang aplikasi, engineer, dan mitra bisnis yang ingin mengintegrasikan layanan WhatsApp Gateway PakaiWA. Dokumentasi mencakup:
- Alur autentikasi dengan API Bearer Token.
- Manajemen Multi-Device WhatsApp (QR Code scan, status koneksi, pairing).
- Pengiriman pesan teks, pesan gambar, dan dokumen PDF/media.
- Konfigurasi Webhook untuk penerimaan event dan update status pesan masuk secara realtime.

---

## 2. System Boundary

### In-Scope (Milik Repositori Ini)
- Template, styling, dan skrip interaktif antarmuka dokumentasi pengembang.
- Spesifikasi endpoint REST API, parameter query/body, contoh curl, dan contoh kode multi-bahasa (Shell, Ruby, Python, PHP, Java, Go, Node.js).
- Pipeline CI/CD GitHub Actions untuk build dan publikasi otomatis ke GitHub Pages.
- Panduan keamanan dan responsible vulnerability disclosure ([SECURITY.md](SECURITY.md)).

### Out-of-Scope (Sistem Eksternal)
- Backend gateway WhatsApp dan worker engine pengiriman pesan (di-host di `https://api.pakaiwa.web.id`).
- Portal pendaftaran akun, dashboard billing, dan manajemen subscription user (di-host di `https://pakaiwa.web.id`).
- WhatsApp Business Cloud / Baileys engine runtime.

---

## 3. Main Actors

- **Pengembang Aplikasi (Developer)**: Membaca dokumentasi, menyalin contoh kode, mempelajari format JSON request & response, dan menguji integrasi API WhatsApp.
- **Maintainer / Technical Writer**: Memperbarui spesifikasi endpoint, menambahkan contoh bahasa baru, dan memelihara layout Slate.
- **GitHub Actions (Bot CI/CD)**: Memeriksa integritas build, menjalankan code scanning CodeQL, dan mempublikasikan artifact static site ke `gh-pages`.

---

## 4. Domain Glossary

| Istilah | Definisi |
| :------ | :------- |
| **PakaiWA** | Merek dan platform WhatsApp Gateway berbasis API di Indonesia. |
| **Device ID** | Identifier unik untuk setiap nomor WhatsApp yang dipasangkan ke dalam sistem PakaiWA. |
| **API Token** | Kredensial rahasia (Bearer token) untuk mengautentikasi setiap panggilan REST API. |
| **Pairing Code / QR Code** | Mekanisme otorisasi WhatsApp Multi-Device untuk menautkan sesi WhatsApp pengguna ke gateway. |
| **Webhook** | Endpoint HTTP milik pengguna yang didaftarkan ke PakaiWA untuk menerima notifikasi push otomatis ketika pesan diterima atau status berubah. |
| **Slate** | Framework dokumentasi API statis yang membagi layar menjadi 3 kolom terstruktur. |

---

## 5. External Systems & Domains

- **Official Website**: `https://pakaiwa.web.id`
- **Documentation URL**: `https://pakaiwa.web.id/docs/`
- **API Gateway Ingress**: `https://api.pakaiwa.web.id/v1/`
- **Hosting Provider**: GitHub Pages via Custom Domain / DNS CNAME.
- **Support & Security Contact**: `support@pakaiwa.web.id` / `kelvin.kanggara@gmail.com`

---

## 6. Runtime Environment & Constraints

- **OS / Mesin Host**: macOS / Linux.
- **Ruby**: Versi 3.3+.
- **Build Tool**: Bundler 4.x + Middleman 4.5.
- **Containerization**: Podman/Docker dihindari untuk siklus development harian; wajib menggunakan native CLI `bundle exec`.
- **Output Format**: Pure static assets (HTML, CSS, JS, SVG, WOFF).

---

## 7. Coding & Delivery Standards

- **Commit Messages**: Mengikuti format Conventional Commits (`docs`, `feat`, `fix`, `refactor`, `chore`, dll.).
- **Per-file Granularity**: Mendukung mode instan `commit A` / `commit B` via skill `ka-git-commit`.
- **Link Formatting**: Gunakan relative Markdown path untuk navigasi yang kompatibel dengan Obsidian dan IDE (`[CODEBASE_MAP.md](.context/CODEBASE_MAP.md)`).
