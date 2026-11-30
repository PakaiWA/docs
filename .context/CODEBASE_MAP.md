# Codebase Navigation Map

Peta navigasi dan inventaris arsitektural untuk repositori dokumentasi pengembang **PakaiWA** ([PakaiWA.web.id](https://pakaiwa.web.id/docs/)).

---

## 1. Root & Build Configuration
- **Responsibility**: Mengatur orkestrasinya static site generator (Middleman / Slate), dependensi Ruby, Docker setup, dan deploy scripts.
- **Entry / Key Files**:
  - [`config.rb`](config.rb) — Konfigurasi utama Middleman: asset pipeline (Sprockets), Markdown engine (Redcarpet), routing, dan integrasi patch CSS.
  - [`Gemfile`](Gemfile) & [`Gemfile.lock`](Gemfile.lock) — Deklarasi dependensi Ruby (Middleman, Nokogiri 1.18.8, Rack, Rouge, SassC).
  - [`lib/sprockets_patch.rb`](lib/sprockets_patch.rb) — Monkey-patch untuk Sprockets 4 (`generate_resource`) agar ekstensi `.scss`/`.sass` diproses dengan tepat menjadi CSS di build output.
  - [`slate.sh`](slate.sh) — Shell helper script untuk menjalankan build / serve di container Docker/Podman atau lokal.
  - [`deploy.sh`](deploy.sh) — Script deployment Git tree ke branch `gh-pages`.
  - [`Dockerfile`](Dockerfile) & [`Vagrantfile`](Vagrantfile) — Konfigurasi container runtime alternatif.
- **Dependencies**: Ruby 3.3+, Bundler 4+, Middleman 4.x, Sprockets 4.x.
- **Consumers**: CI/CD Pipelines (`.github/workflows/`), Developer CLI (`bundle exec middleman`).
- **Key Notes**: Menghindari pemakaian Docker/Podman pada development lokal atas arahan tim developer; build dan serve dijalankan native melalui `bundle exec`.

---

## 2. Documentation Source (`source/`)
- **Responsibility**: Konten dokumentasi REST API, contoh kode interaktif multi-bahasa, struktur layout ERB, dan aset front-end (CSS/JS/Fonts/Images).
- **Entry / Key Files**:
  - [`source/index.html.md`](source/index.html.md) — Halaman dokumentasi utama dalam format Markdown. Berisi pengenalan API, autentikasi Bearer Token, manajemen device (WhatsApp multi-device), pengiriman pesan teks & media (dokumen/gambar), webhook event handling, dan skema respons.
  - [`source/layouts/layout.erb`](source/layouts/layout.erb) — Template HTML induk Slate. Merender sidebar, tab bahasa interaktif (Shell, Ruby, Python, PHP, Java, Go, Node.js), search bar, dan footer credit link ke Slate.
  - [`source/includes/`](source/includes/) — File parsial Markdown yang di-*include* ke dalam dokumentasi utama (misal: [`source/includes/_errors.md`](source/includes/_errors.md)).
- **Subdirectories**:
  - `source/stylesheets/` — SCSS stylesheets Slate (`screen.css.scss`, `print.css.scss`, `rtl.css.scss`, font definitions).
  - `source/javascripts/` — JavaScript front-end untuk tab switcher, search fuzzy (lunr.js), dynamic TOC, dan scroll spy.
  - `source/images/` — Logo PakaiWA, favicon, diagram, dan navbar icons.
  - `source/fonts/` — Web fonts lokal (Slate icons).
- **Dependencies**: Markdown (Redcarpet), Lunr.js, jQuery, Fontello.
- **Consumers**: Browser pengunjung [https://pakaiwa.web.id/docs/](https://pakaiwa.web.id/docs/).

---

## 3. Custom Ruby Extensions (`lib/`)
- **Responsibility**: Ekstensi helper Ruby untuk rendering Markdown, syntax highlighting, tabel konten, dan perbaikan pipeline Sprockets.
- **Entry / Key Files**:
  - [`lib/sprockets_patch.rb`](lib/sprockets_patch.rb) — Mengatasi regresi Sprockets 4 di mana middleman-sprockets tidak mengkompilasi file `.scss` jika extension tidak ditrim.
  - [`lib/nesting_unique_head.rb`](lib/nesting_unique_head.rb) & [`lib/unique_head.rb`](lib/unique_head.rb) — Custom Markdown HTML renderer untuk menghasilkan ID heading yang stabil dan unik untuk navigasi anchor link.
  - [`lib/multilang.rb`](lib/multilang.rb) — Helper pemisah dan selector blok kode multi-bahasa.
  - [`lib/toc_data.rb`](lib/toc_data.rb) — Generator struktur Table of Contents (TOC) hirarkis dari heading markdown.
  - [`lib/monokai_sublime_slate.rb`](lib/monokai_sublime_slate.rb) — Rouge syntax highlighting theme (Monokai Sublime varian Slate).
- **Dependencies**: Middleman Core, Redcarpet, Rouge.
- **Consumers**: `config.rb` saat proses rendering Middleman.

---

## 4. CI/CD & Automation (`.github/workflows/`)
- **Responsibility**: Validasi build otomatis pada setiap commit / PR dan deployment otomatis ke GitHub Pages.
- **Entry / Key Files**:
  - [`.github/workflows/build.yml`](.github/workflows/build.yml) — Validasi testing dan build halaman Slate pada branch PR dan push. Menggunakan Ruby 3.3 dan `bundler-cache: true`.
  - [`.github/workflows/deploy.yml`](.github/workflows/deploy.yml) — Build dan publish ke branch `gh-pages` saat perubahan di-merge ke branch `main`.
  - [`.github/workflows/dev_deploy.yml`](.github/workflows/dev_deploy.yml) — Deploy lingkungan dev/staging.
  - [`.github/workflows/publish.yml`](.github/workflows/publish.yml) — Publishing package/artifact jika diperlukan.
- **Consumers**: GitHub Actions runner.
