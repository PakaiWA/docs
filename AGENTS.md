# AGENTS.md

Panduan operasional dan instruksi standar untuk asisten AI dan AI pair-programmers yang berinteraksi di repositori dokumentasi pengembang **PakaiWA**.

---

## 1. Project Memory & Architectural Baseline

Seluruh baseline memori arsitektur, inventaris kode, dan riwayat keputusan teknis tersimpan di dalam folder `.context/`. Selalu rujuk dokumen-dokumen berikut sebelum melakukan perubahan struktural:

- **Navigasi & Modul**: [CODEBASE_MAP.md](.context/CODEBASE_MAP.md) — Peta tanggung jawab file dan dependensi.
- **Arsitektur Sistem**: [ARCHITECTURE.md](.context/ARCHITECTURE.md) — Diagram alur kompilasi Middleman, Sprockets 4 patch, dan deployment.
- **Konteks & Batasan Domain**: [PROJECT_CONTEXT.md](.context/PROJECT_CONTEXT.md) — Glosarium, aktor, domain resmi (`pakaiwa.web.id`), dan aturan sistem.
- **Catatan Keputusan Arsitektur**: [DECISIONS.md](.context/DECISIONS.md) — Riwayat ADR (bersifat *append-only*).
- **Hutang Teknis & Tugas**: [TODO.md](.context/TODO.md) — Inventaris debt, anotasi vendor, dan rencana perbaikan.

---

## 2. Core Operational Rules

1. **Development Lokal Native (Tanpa Podman/Docker)**:
   - Dilarang menjalankan atau memaksakan penggunaan Podman/Docker untuk workflow pengujian lokal.
   - Gunakan native Ruby CLI:
     ```bash
     bundle exec middleman serve --watcher-disable
     bundle exec middleman build
     ```
2. **Commit Workflow**:
   - Selalu gunakan Conventional Commits (`docs(...)`, `fix(...)`, `feat(...)`, `refactor(...)`, `chore(...)`).
   - Ikuti instruksi mode instan jika user meminta:
     - `commit A` / `commit 1/1` -> Commit per-file satu per satu secara atomik.
     - `commit B` / `commit all` -> Single combined commit.
3. **Workspace Boundary & Transparency**:
   - DILARANG KERAS memodifikasi atau membuat file di luar repositori ini (`~`, `/`, root sistem) tanpa izin eksplisit dari developer.
4. **Link Formatting & Obsidian Compatibility**:
   - Tautan file dalam dokumentasi Markdown WAJIB menggunakan path relatif (contoh: `[.context/ARCHITECTURE.md](.context/ARCHITECTURE.md)`).
   - Jangan menautkan link langsung ke nama direktori kosong (tanpa file note) agar tidak memicu error *"Folder already exists"* di Obsidian.
