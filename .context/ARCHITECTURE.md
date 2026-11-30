# Architecture Overview

Dokumen arsitektur teknis untuk situs dokumentasi pengembang **PakaiWA** ([PakaiWA.web.id](https://pakaiwa.web.id/docs/)).

---

## 1. System Context & Component Architecture

Situs dokumentasi PakaiWA dibangun menggunakan arsitektur **Static Site Generation (SSG)** berbasis Ruby Middleman (fork Slate). Seluruh konten di-*compile* menjadi HTML, CSS, JavaScript, dan font statis murni yang di-host di GitHub Pages.

```mermaid
graph TD
    subgraph Development & Content
        MD["Source Content (source/index.html.md)"]
        ERB["Layout & Templates (source/layouts/layout.erb)"]
        SCSS["Stylesheets (source/stylesheets/)"]
        JS["Scripts (source/javascripts/)"]
        Patch["lib/sprockets_patch.rb"]
    end

    subgraph Build Pipeline
        MM["Middleman 4.x (Ruby 3.3)"]
        RC["Redcarpet Markdown Engine"]
        SP["Sprockets 4 Asset Pipeline"]
        RG["Rouge Syntax Highlighter"]
    end

    subgraph Deployment & Ingress
        GHAction["GitHub Actions (deploy.yml)"]
        GHPages["GitHub Pages (branch gh-pages)"]
        CDN["Cloudflare / Domain pakaiwa.web.id"]
        Client["Browser Pengembang (Developer)"]
    end

    MD --> RC
    ERB --> MM
    SCSS --> SP
    JS --> SP
    Patch -.-> SP
    RC --> MM
    RG --> MM
    SP --> MM
    MM -->|bundle exec middleman build| Dist["Static Files (build/)"]
    Dist --> GHAction
    GHAction --> GHPages
    GHPages --> CDN
    CDN --> Client
```

---

## 2. Request & Compilation Lifecycle

1. **Source Parsing**:
   - Redcarpet mem-parsing `source/index.html.md` dan include files (`source/includes/_*.md`).
   - Ekstensi [`lib/nesting_unique_head.rb`](lib/nesting_unique_head.rb) mengidentifikasi level heading (H1, H2, H3), menghasilkan ID slug yang unik, dan mengekstrak data navigasi untuk Table of Contents (TOC).
   - Rouge mem-format blok kode multi-bahasa (`curl`, `javascript`, `python`, `php`, `go`, dll.) dengan tema [`lib/monokai_sublime_slate.rb`](lib/monokai_sublime_slate.rb).

2. **Asset Pipeline & Sprockets Patching**:
   - SCSS dikompilasi menjadi CSS statis.
   - Karena Middleman-Sprockets memiliki inkompatibilitas dengan Sprockets 4 (di mana ekstensi `.scss` tidak otomatis dikonversi ke path `.css`), [`lib/sprockets_patch.rb`](lib/sprockets_patch.rb) memotong ekstensi saat `generate_resource` dipanggil, memastikan CSS ter-bundle dengan benar (misal `stylesheets/screen.css`).

3. **HTML Assembly**:
   - Middleman merender [`source/layouts/layout.erb`](source/layouts/layout.erb) dengan menyuntikkan TOC dinamis, tabs bahasa, dan hasil render markdown ke dalam struktur 3 kolom Slate.

4. **Static Distribution**:
   - Hasil kompilasi disimpan di folder `build/` dan dipublikasikan ke branch `gh-pages` oleh GitHub Actions.

---

## 3. Runtime Environment & Development Model

- **Ruby Runtime**: Ruby 3.3+ via Bundler 4+.
- **Local Dev Server**: Middleman builtin Rack server (`bundle exec middleman serve --watcher-disable` atau `slate.sh serve`).
- **Container Strategy**: Tersedia `Dockerfile` dan `Vagrantfile` opsional, namun development lokal diutamakan **native Ruby** tanpa Podman/Docker atas arahan tim developer.
- **Port**: Default port development `4567` (`http://localhost:4567`).

---

## 4. Error Handling & Build Stability

| Resiko / Skenario | Dampak | Mitigasi / Mekanisme |
| :---------------- | :----- | :------------------- |
| **Sprockets 4 SCSS Mismatch** | CSS tidak ter-render (mentahan SCSS ter-serve) | [`lib/sprockets_patch.rb`](lib/sprockets_patch.rb) memotong ekstensi sebelum diteruskan ke Sprockets. |
| **SassC Minify Failure** | Build gagal jika `activate :minify_css` aktif | `minify_css` dinonaktifkan di `config.rb`; kompilasi SCSS dan asset hashing ditangani langsung oleh Sprockets. |
| **Ruby 3.4 Gem Deprecations** | `LoadError` pada gem bawaan (benchmark, mutex_m, bigdecimal, base64) | Dideklarasikan secara eksplisit di [`Gemfile`](Gemfile). |
| **Security Vulnerabilities** | Flagged Dependabot PRs | Nokogiri diupgrade ke `~> 1.18.8` dan Rack `3.2.9` di Gemfile.lock. |

---

## 5. Security & Isolation

- **Zero Server-Side State**: Tidak ada backend database atau session storage pada repositori ini; seluruh logika dinamis dieksekusi client-side (JavaScript untuk tab switching dan filter search).
- **External API Target**: Dokumentasi merujuk ke gateway API WhatsApp di `https://api.pakaiwa.web.id/v1/` dengan autentikasi `Authorization: Bearer <token>`.
- **Content Security Policy**: Script dan style di-host lokal (tanpa CDN pihak ketiga eksternal yang tidak terkontrol).
