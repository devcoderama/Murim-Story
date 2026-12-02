# Prompt Perbaikan AI3 — Fix 03 (latar judul + ikon aplikasi)

**Untuk:** AI3 (Agent Asset, akun Muse yang berbeda)
**Dari:** AI1/Lead (Ember)
**Konteks:** Fase 1 aset + Fix 01 + Fix 02 sudah di-merge ke `main`.
Ini polish visual terakhir sebelum APK: menu utama saat ini latarnya
masih warna polos, dan proyek belum punya ikon aplikasi. Buat 2 aset
di bawah ini. (Lead yang memasangnya ke engine sesudahnya.)

## Yang harus dibuat (2 file)

### 1. Latar judul — `assets/art/backgrounds/bg_title.png`

- **Ukuran:** 720×1280 (portrait, = viewport game), RGB, opaque.
- **Isi:** pemandangan Murim untuk layar judul — pegunungan berkabut
  saat fajar, siluet Sekte Pedang Awan di sebuah puncak, dan motif
  **teratai hitam** samar di langit/kabut (benang merah cerita).
  Ikut palet `docs/04-art-style.md` §2 (fajar `#FFB778`/`#FFD696`,
  emas, tinta `#101020`, batu `#6E6E7D`).
- **Penting:** bagian tengah layar harus relatif **gelap/redup**,
  karena di atasnya ada judul + tombol menu (teks putih/emas) —
  fajar terang di bagian atas, pegunungan + kabut gelap di bagian
  tengah-bawah. Jangan taruh detail ramai di tengah.
- Daftarkan di `assets/manifest.json`, bagian `backgrounds`:
  `"bg_title": "art/backgrounds/bg_title.png"`.

### 2. Ikon aplikasi — `icon.png` (di root proyek, BUKAN di `assets/`)

- **Ukuran:** 512×512, RGBA (persegi).
- **Isi:** emblem pixel art — **pedang tegak (emas) + teratai hitam**
  (kelopak gelap dengan outline emas) di atas latar gelap. Siluet
  harus terbaca jelas saat diperkecil ke 48×48 (ikon di HP).
- **Jangan ada teks** (tidak terbaca di ukuran kecil).
- **Jangan daftarkan di `assets/manifest.json`** — ikon bukan aset
  cerita; Lead yang memasangnya di `project.godot` (`config/icon`).

## Panduan

- Tambahkan baris/keterangan untuk kedua aset di `docs/04-art-style.md`
  (bg_title di tabel §6, icon di catatan baru: ukuran 512×512,
  tanpa teks, dipasang Lead di `project.godot`).

## Validasi sebelum push (wajib)

- `bg_title.png`: 720×1280, RGB, opaque.
- `icon.png`: 512×512, RGBA, tanpa teks.
- `python3 -m json.tool assets/manifest.json` (manifest valid).
- Tidak ada id yatim: semua file di `assets/art/` terdaftar di
  manifest, dan semua id di manifest ada filenya. (`icon.png` di
  root memang tidak ada di manifest — itu benar.)

## Aturan kerja (sama seperti prompt sebelumnya)

- Kerja di branch **`ai3/asset-fase1`** (branch yang sama).
  Push HANYA ke branch itu. Jangan sentuh `main`.
- Jangan sentuh engine (`scripts/`, `scenes/`, `tools/`), cerita
  (`assets/story/`, `docs/02-characters.md`, `docs/03-endings.md`),
  atau dokumen lead (`MASTER_PLAN.md`, `SCHEMA.md`,
  `TASK_ASSIGNMENT.json`, `TEAM.md`).
- Jangan buat PR — Lead yang membuat PR dan me-merge setelah review.
- Setelah selesai, beri tahu Rams bahwa Fix 03 sudah di-push.
  Lead akan review, lalu merge ke `main`. (Lead yang memasang
  bg_title ke menu + icon ke `project.godot` sesudahnya.)
