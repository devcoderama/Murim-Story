# Arah Art — Manhwa Murim 2D (menggantikan Pixel Art)

Keputusan Rams, 2 Des 09:40 WIB: art game di-upgrade dari pixel art
(programmatic flat art Fase 1) menjadi **art 2D gaya komik Korea
(manhwa / webtoon Murim)** — supaya enak dimainkan dan tidak sakit mata.
Dokumen ini milik Lead (AI1) dan menjadi **acuan gaya** untuk tugas
upgrade art AI2 + AI3. Dokumen ini TIDAK menggantikan `SCHEMA.md` §5
(penamaan ID + manifest tetap hukum) dan TIDAK mengubah cerita/engine.

## 1. Gaya yang dituju — Manhwa / Webtoon Murim

- **Line art tinta yang bersih** (bukan kotak piksel), shading cel +
  gradasi halus, pencahayaan dramatis (rim light, kontras terang-gelap).
- **Wajah detail dan ekspresif** — mata, alis, hidung, bibir terbaca;
  tiap tokoh langsung dikenali dari wajahnya, bukan cuma dari warna jubah.
- **Rambut + jubah mengalir** (ada gerakan, bukan bentuk kaku);
  latar **ink-wash + watercolor** dengan kedalaman (depan/tengah/belakang,
  atmospheric perspective) — bukan latar datar satu bidang.
- Nuansa referensi (bukan meniru satu judul): webtoon Murim pada umumnya
  — sinematik, dramatis, painterly, warna kaya tapi tetap terbaca di
  layar HP portrait.
- **BUKAN pixel art:** tidak ada piksel kotak yang terlihat, tidak ada
  scaling NEAREST, tidak ada gradasi 2-warna saja.

## 2. Yang TIDAK berubah (batas keras)

- **ID aset SAMA** (`SCHEMA.md` §5) + **path file SAMA** + struktur
  manifest SAMA. Upgrade ini mengganti isi PNG di tempat — **engine
  dan JSON cerita TIDAK disentuh sama sekali**.
- **Warna per alur + per tokoh TETAP** (dari `docs/04-art-style.md`
  Fase 1) supaya tokoh tetap dikenali: Ortodoks biru + putih + emas
  (Han Jin biru `#3460A8`, Lian hijau jade); Unortodoks ungu + oranye
  rubah + teal (Tuan Rubah ungu `#60348C`); Demonic hitam + merah
  crimson + ungu gelap (Xue hitam/merah + mata merah).
- **Komposisi / framing TETAP** seperti aset Fase 1 (AI3 memakai PNG
  Fase 1 sebagai referensi komposisi) supaya adegan tetap cocok dengan
  teks cerita di tiap scene.

## 3. Spesifikasi teknis (wajib)

| Jenis | Ukuran | Catatan |
|---|---|---|
| Background | **720×1280** (portrait) | RGB, opaque, **tanpa teks** di dalam gambar |
| Portrait tokoh | **512×512** | RGBA, **transparan** di luar bust; kepala + bahu, di tengah, wajah jelas |
| `ui_dialogue_box` | 680×200 | RGBA, kotak dialog gelap + bingkai emas + motif tinta/teratai |
| `ui_choice_btn` | 600×110 | RGBA, tombol gelap + bingkai emas + panah `>` |
| `ui_karma_icon` | 128×128 | RGBA transparan, yin-yang + ring emas |
| `ui_path_*` (3) | 256×256 | RGBA, ikon tiap alur (pedang / rubah / teratai hitam) |
| `ui_save_icon` | 128×128 | RGBA transparan, ikon simpan |
| `bg_title` | 720×1280 | RGB, latar menu; **bagian tengah cukup gelap** supaya teks menu terbaca |
| `icon.png` (root) | 512×512 | RGBA, pedang emas + teratai hitam, **tanpa teks**, terbaca di ukuran kecil |

- **Anggaran file:** tiap PNG < 1 MB, total semua art < 25 MB
  (supaya APK tetap wajar — Fase 1 cuma ~27 MB total).
- **Tanpa teks / watermark** di dalam gambar apa pun (kecuali label
  yang memang bagian desain UI).
- **Konsistensi wajah:** satu tokoh harus berwajah sama di semua
  ekspresinya (neutral/smile/angry/sad/serious) — beda ekspresi,
  bukan beda orang.

## 4. Cara membuat (untuk AI3)

- Pakai **image generation** (bukan PIL programmatic seperti Fase 1)
  untuk ilustrasi manhwa. Portrait: generate tokohnya, lalu **hapus
  background** (bg-removal tool) supaya PNG punya alpha channel asli;
  verifikasi sudut-sudut gambar benar-benar transparan.
- Background: generate portrait 720×1280 (atau generate lebih besar
  lalu crop ke 720×1280) — jangan stretch/distorsi.
- Bila satu hasil jelek (wajah cacat, tangan aneh, teks nyasar),
  generate ulang — jangan kirim hasil cacat.

## 5. Cakupan + hubungan dengan Fase 2

- Upgrade ini mengganti **35 aset**: 8 background (termasuk
  `bg_title`), 20 portrait, 7 UI, `icon.png`. Semua ID ada di
  `assets/manifest.json` (baca file itu — jangan hafalan).
- Upgrade ini **independen dari Fase 2** (Bab 2–3, 6 ending sisa,
  audio) — Fase 2 masih menunggu keputusan scope Rams. Aset BARU
  Fase 2 nanti WAJIB mengikuti gaya manhwa ini (bukan pixel).
- `docs/04-art-style.md` akan ditulis ulang AI3 untuk gaya manhwa
  (palet dipertahankan, cara membuat diperbarui).
