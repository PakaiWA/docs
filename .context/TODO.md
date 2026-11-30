# Project TODO & Technical Debt

Daftar inventaris teknis, catatan TODO/FIXME dari kode, dan rekomendasi perbaikan untuk repositori dokumentasi **PakaiWA**.

---

## 1. Immediate Tasks
_Tugas prioritas terkait kestabilan dan verifikasi dokumentasi._
- [ ] Verifikasi visual rendering berkala pada `https://pakaiwa.web.id/docs/` setelah deployment GitHub Actions selesai.
- [ ] Audit responsivitas tampilan mobile layout Slate pada perangkat smartphone.

---

## 2. Existing Code Annotations (TODO / FIXME)
_Catatan yang ditemukan langsung pada file pustaka front-end JavaScript bawaan Slate:_
- `source/javascripts/lib/_jquery.js:794`: `// TODO: identify versions`
- `source/javascripts/lib/_jquery.js:808`: `// TODO: identify versions`
- `source/javascripts/lib/_jquery.js:4398`: `// 4. _Never_ expose "private" data to user code (TODO: Drop _data, _removeData)`
- `source/javascripts/lib/_jquery.js:4466`: `// TODO: Now that all calls to _data and _removeData have been replaced`
- `source/javascripts/lib/_energize.js:126`: `// TODO: test and/or remove? Does this work?`
- `source/javascripts/lib/_energize.js:167`: `// TODO: why does this use capture?`

*Catatan*: Seluruh anotasi di atas merupakan komentar bawaan dari third-party vendor library (jQuery & Energize) dan tidak mempengaruhi fungsionalitas inti dokumentasi.

---

## 3. Technical Debt & Structural Improvements
_Prakarsa jangka panjang untuk modernisasi dan pemeliharaan repositori:_
- [ ] **Modernisasi Vendor JS**: Pustaka jQuery dan Energize adalah versi lama yang di-bundle secara statis. Pertimbangkan mengevaluasi vanilla JavaScript modern atau pembaruan minor jika ada temuan audit keamanan.
- [ ] **Automated Broken Link Checker**: Menambahkan GitHub Actions workflow untuk mengecek broken link internal dan eksternal secara otomatis pada setiap PR.
- [ ] **Redundancy Cleanup**: Tinjau kembali `Dockerfile` dan `Vagrantfile` apakah masih dibutuhkan untuk lingkungan staging, atau dapat disederhanakan/dihapus jika tim sepenuhnya beralih ke native local dev.
