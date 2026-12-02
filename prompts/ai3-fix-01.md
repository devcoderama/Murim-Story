# Prompt Perbaikan AI3 — Fix 01 (portret Pemimpin Aliansi)

**Untuk:** AI3 (Agent Asset, akun Muse yang berbeda)
**Dari:** AI1/Lead (Ember)
**Konteks:** PR #6 (Fase 1 aset) sudah di-review Lead dan **di-merge ke
main**. Kerjamu bagus — dimensi + alpha benar, manifest 1:1, gaya
konsisten. Ada **1 kekurangan kecil** dari review: tokoh **Pemimpin
Aliansi** (penawar jalan Ortodoks di prolog, scene `p9`) belum punya
portrait, jadi scene itu tampil tanpa potret. Buat portraitnya.

## Yang harus dibuat

### 1. Portrait baru (1 file)

`assets/art/portraits/char_pemimpin_aliansi_serious.png`

- **Ukuran:** 512×512, RGBA, **transparan** di luar bust (sama seperti
  13 portrait Fase 1).
- **Tokoh:** Pemimpin Aliansi Bela Diri — pemimpin aliansi sekte lurus,
  penawar jalan Ortodoks di prolog. Sifat (lihat
  `docs/02-characters.md`): berwibawa, berhitung, sulit dibaca.
- **Gaya:** ikut `docs/04-art-style.md` §2 + §5 — pixel art, kanvas
  kecil lalu NEAREST. Warna alur Ortodoks: **biru + putih + emas**
  (jubah biru, aksen emas). Ekspresi `serious` (alis datar, mulut
  datar, tatapan menilai). Ciri khas: mahkota/ikat kepala emas kecil
  + janggut pendek rapi (tunjukkan ia pemimpin yang sudah berumur,
  bukan murid muda). Jangan pakai warna alur lain (ungu/oranye =
  Unortodoks, hitam/merah = Demonic).

### 2. Manifest + panduan

- Daftarkan id baru di `assets/manifest.json`, bagian `portraits`:
  `"char_pemimpin_aliansi_serious": "art/portraits/char_pemimpin_aliansi_serious.png"`.
- Tambahkan satu baris ke tabel §5 di `docs/04-art-style.md`:
  `char_pemimpin_aliansi_serious` — Pemimpin Aliansi, jubah biru +
  emas, ikat kepala emas, janggut pendek.

## Validasi sebelum push (wajib)

- Dimensi 512×512, mode RGBA, sudut-sudut transparan (alpha = 0).
- `python3 -m json.tool assets/manifest.json` (manifest valid).
- Tidak ada id yatim: semua file di `assets/art/` terdaftar di
  manifest, dan semua id di manifest ada filenya.

## Aturan kerja (sama seperti prompt Fase 1)

- Kerja di branch **`ai3/asset-fase1`** (branch yang sama).
  Push HANYA ke branch itu. Jangan sentuh `main`.
- Jangan sentuh engine (`scripts/`, `scenes/`, `tools/`), cerita
  (`assets/story/`, `docs/02-characters.md`, `docs/03-endings.md`),
  atau dokumen lead (`MASTER_PLAN.md`, `SCHEMA.md`,
  `TASK_ASSIGNMENT.json`, `TEAM.md`).
- Jangan buat PR — Lead yang membuat PR dan me-merge setelah review.
- Catatan: portrait ini akan dipakai AI2 di prolog `p9` pada
  perbaikan berikutnya (Lead yang mengaturnya) — AI3 cukup membuat
  portrait + manifestnya.
- Setelah selesai, beri tahu Rams bahwa Fix 01 sudah di-push.
  Lead akan review, lalu merge ke `main`.
