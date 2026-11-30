# Architecture Decision Records (ADRs)

Dokumentasi riwayat keputusan arsitektur (Architecture Decision Records) untuk repositori dokumentasi **PakaiWA**. Dokumen ini bersifat *append-only*.

---

## ADR-001: Adopsi Middleman dan Slate sebagai Generator Dokumentasi API

- **Status**: Accepted
- **Date**: 2026-11-30
- **Source**: Codebase evidence & repository history
- **Context**: Tim pengembang membutuhkan dokumentasi API RESTful interaktif dengan layout 3 kolom (navigasi, deskripsi endpoint, dan multi-bahasa code snippet) yang ringan, dapat di-host secara statis, dan terbukti stabil di ekosistem pengembang API.
- **Decision**: Menggunakan Slate (Middleman 4 berbasis Ruby) untuk men-generate static website yang di-deploy ke GitHub Pages.
- **Consequences**:
  - Dokumentasi dapat ditulis dengan Markdown (`source/index.html.md`) yang mudah diulas via Pull Request.
  - Membutuhkan Ruby runtime untuk proses build dan deployment.

---

## ADR-002: Rebranding Ekosistem dari KirimWA / RestWA ke PakaiWA (PakaiWA.web.id)

- **Status**: Accepted
- **Date**: 2026-11-30
- **Source**: Developer interview & codebase changes
- **Context**: Layanan gateway WhatsApp melakukan standardisasi merek dan infrastruktur domain menjadi `PakaiWA.web.id`. Terdapat referensi lama ke `KirimWA`, `Kirimwa.id`, dan `api.restwa.my.id`.
- **Decision**:
  - Mengubah seluruh nama merek, logo, dan teks rujukan menjadi **PakaiWA** / **PakaiWA.web.id**.
  - Mengarahkan endpoint API resmi ke `https://api.pakaiwa.web.id/v1/`.
  - Mengarahkan portal dokumentasi ke `https://pakaiwa.web.id/docs/`.
  - Memperbarui tautan atribusi footer "Documentation Powered by Slate" ke `https://code.lord.io/slate/`.
- **Consequences**:
  - Konsistensi brand di seluruh dokumentasi, contoh payload curl/SDK, dan kebijakan keamanan.

---

## ADR-003: Monkey-Patch Sprockets 4 untuk Mengatasi Regresi Kompilasi SCSS

- **Status**: Accepted
- **Date**: 2026-11-30
- **Source**: Codebase evidence ([`lib/sprockets_patch.rb`](lib/sprockets_patch.rb) & [`config.rb`](config.rb))
- **Context**: Pada upgrade Sprockets 4 bersama Middleman, file stylesheet berekstensi `.scss` tidak terkompilasi menjadi file CSS murni di folder output (`build/`), melainkan tersajikan mentahan atau menyebabkan kesalahan parser CSS pada browser (`CssSyntaxError: Unknown word // @import 'rtl'`).
- **Decision**: Menambahkan monkey patch [`lib/sprockets_patch.rb`](lib/sprockets_patch.rb) yang memotong ekstensi `.scss`/`.sass` pada method `generate_resource`, dan menonaktifkan `minify_css` di `config.rb`.
- **Consequences**:
  - Build dan live asset CSS ter-render dengan sempurna tanpa mengorbankan fungsionalitas hashing asset.
  - Penambahan dependensi gem `sassc` dan Ruby standard libraries (seperti `mutex_m`, `benchmark`) untuk kompatibilitas Ruby 3.3+.

---

## ADR-004: Penegakan Lingkungan Pengembangan Lokal Native (Tanpa Podman/Docker)

- **Status**: Accepted
- **Date**: 2026-11-30
- **Source**: Developer instruction & workspace rule
- **Context**: Pengembang menghendaki build dan debugging lokal dieksekusi secara instan dan native di mesin host tanpa overhead containerization (Podman/Docker).
- **Decision**: Seluruh pengujian dan review lokal dilakukan dengan native CLI `bundle exec middleman serve` atau `bundle exec middleman build`. File Dockerfile dipertahankan hanya sebagai opsi environment terisolasi non-lokal.
- **Consequences**:
  - Waktu start-up dev server jauh lebih cepat.
  - Lingkungan lokal pengembang harus memiliki instalasi Ruby 3.3+ yang terkonfigurasi.
