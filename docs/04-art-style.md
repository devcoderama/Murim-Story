# Panduan Gaya Visual — Murim Pixel Story (Art Upgrade Manhwa)

Dokumen ini milik AI3 (Agent Asset). Aturan penamaan + manifest tetap
tunduk pada `SCHEMA.md` §5 — dokumen ini hanya menjelaskan **gaya** agar
aset konsisten. Sumber kebenaran gaya: `docs/06-art-direction-manhwa.md`
dan `docs/07-visual-bible.md` (AI2). **Palet, ukuran, ID, dan path tidak
berubah dari Fase 1** — yang berubah hanya gaya gambar: dari pixel art
menjadi **manhwa / webtoon**.

## 1. Gaya umum (manhwa)

- **Manhwa / webtoon Murim**: clean ink line art, cel shading +
  gradasi halus, rim light dramatis, rambut dan jubah mengalir.
  Background memakai ink-wash + watercolor dengan kedalaman
  foreground / midground / background.
- **BUKAN pixel art**: tidak ada piksel kotak yang terlihat, tidak
  ada `NEAREST`. Semua aset digambar ulang penuh ke gaya manhwa
  (bukan upscale / filter dari aset pixel Fase 1).
- Komposisi dan framing **sama seperti Fase 1** (aset pixel Fase 1
  dipakai sebagai referensi komposisi, bukan sebagai sumber gambar).
- Suasana: malam gelap + api / fajar hangat / aula megah. Kontras
  tinggi, siluet terbaca dari jauh di layar HP portrait.
- **Tanpa teks dan tanpa watermark** di gambar apa pun.
- Bahasa UI + komentar: Indonesia.

## 2. Palet (tidak berubah dari Fase 1)

| Nama | Hex | Pakai untuk |
|---|---|---|
| Tinta / Ink | `#101020` | garis, bayangan, latar UI |
| Malam | `#181C3A` | langit malam |
| Malam 2 | `#262C56` | langit malam bawah |
| Fajar 1 | `#FFB778` | langit fajar atas |
| Fajar 2 | `#FFD696` | langit fajar bawah |
| Langit siang | `#87BEE6` | langit pasar |
| Emas | `#D4A017` | aksen UI, bingkai, ornamen |
| Emas terang | `#F0C85A` | highlight emas, jendela |
| Krem | `#F5E6C8` | spanduk, kertas, kerah |
| Merah | `#B22222` | pilar, lampion, aksen |
| Crimson / iblis | `#8C1428` | kultus, mata iblis |
| Jade / hijau sekte | `#2E8B57` | jubah Lian, pinus |
| Pinus | `#1C4E34` | pohon |
| Kayu | `#784820` | bangunan, lantai |
| Kayu gelap | `#543218` | batang, kusen |
| Batu | `#6E6E7D` | gunung jauh |
| Ungu kultus | `#482060` | aula kultus |
| Kulit | `#F4C8A0` | wajah tokoh |
| Kulit 2 | `#E8B48C` | wajah tokoh tua / demonic |
| Putih | `#F0F0EB` | baju, mata, salju |

Warna sekte / alur (jangan tukar):

- **Ortodoks** — biru + putih + emas. Han Jin biru `#3460A8`,
  Feng biru gelap, Lian hijau jade. Han Jin **tetap berjubah biru
  di semua alur** (termasuk alur Demonic — ia orang luar di kultus).
- **Unortodoks** — ungu + oranye rubah + teal. Tuan Rubah ungu
  `#60348C` + telinga rubah oranye, Mei teal.
- **Demonic** — hitam + merah crimson + ungu gelap. Xue hitam/merah
  + mata merah, Mo hitam, Tetua Kultus ungu gelap + tudung.

## 3. Ukuran (wajib, sesuai SCHEMA §5)

| Jenis | Ukuran | Catatan |
|---|---|---|
| Background | **720×1280** (portrait, = viewport game) | RGB, opaque |
| Portrait tokoh | **512×512** | RGBA, **transparan** di luar bust |
| `ui_dialogue_box` | 680×200 | RGBA, panel tinta gelap + bingkai emas + ornamen teratai emas di sudut, tengah kosong |
| `ui_choice_btn` | 600×110 | RGBA, tombol tinta gelap + bingkai emas + chevron emas di kanan, tengah kosong |
| `ui_karma_icon` | 128×128 | RGBA transparan, yin-yang hitam/putih + ring emas tipis |
| `ui_path_ortodoks` | 256×256 | RGBA transparan, pedang emas + gunung berlapis + ring emas |
| `ui_path_unortodoks` | 256×256 | RGBA transparan, kepala rubah oranye + aksen tinta ungu |
| `ui_path_demonic` | 256×256 | RGBA transparan, teratai hitam + outline emas + ring emas |
| `ui_save_icon` | 128×128 | RGBA transparan, gulungan + pita / segel emas |

## 4. Cara membuat aset (Art Upgrade — yang dipakai)

Aset manhwa dibuat dengan **image generation** (bukan programatik),
lalu diproses dengan skrip Python + Pillow (`process.py` di workspace
AI3, bukan di repo). Tidak ada gambar yang digambar ulang dengan tangan
di atas hasil generate — hasil cacat di-generate ulang, bukan diperbaiki.

- **Background**: generate 1152×2048 (9:16), lalu `resize(720, 1280,
  LANCZOS)`. RGB, opaque.
- **Portrait**: generate 1600×1600 di atas latar **magenta solid
  `#FF00FF`**, lalu hapus latar jadi transparan (lihat bawah),
  lalu `resize(512, 512, LANCZOS)`. RGBA, bust kepala + bahu di
  tengah, sudut alpha = 0.
  - Ekspresi lain satu tokoh memakai portrait pertama tokoh itu
    sebagai referensi wajah, supaya wajahnya identik — hanya
    mata + alis + mulut yang berubah (lihat §5).
- **UI emblem** (`ui_karma_icon`, `ui_path_*`, `ui_save_icon`):
  generate 1600×1600 di atas latar magenta solid, hapus latar
  (chroma-key + unspill, lihat bawah), crop ke bounding box,
  pad jadi persegi, lalu resize ke ukuran §3.
- **UI panel** (`ui_dialogue_box`, `ui_choice_btn`): generate di
  atas latar putih, ubah putih jadi alpha (threshold luminansi
  235 + feather), crop ke rasio target tanpa stretch, resize.
- **Icon aplikasi**: generate 1600×1600, ubah putih jadi alpha,
  resize 512×512 RGBA.

### Hapus latar (background removal)

- Portrait: **chroma-key magenta** — latar generator tidak
  bit-exact (sudut ~`(252, 0, 248)`), jadi pakai jarak warna
  dengan toleransi 70 + soft falloff, lalu **unspill** pada
  piksel tepi: `E = (C − (1−a)·M) / a`, lalu **despill**
  (piksel magenta di tepi diganti warna tetangga yang bersih),
  lalu scale 0,94 di atas kanvas transparan supaya keempat
  sudut transparan (jubah mencapai sudut bawah frame penuh).
  **rembg (u2net) dicoba dan DITOLAK**: modelnya memakan rambut
  terang (rambut putih Xue jadi abu tipis) dan menghilangkan
  telinga rubah Tuan Rubah — chroma-key menjaga semua ciri khas.
  Sisa rona magenta tipis di ujung rambut terbaca sebagai rim
  light dramatis, sesuai §1.
- UI emblem: **chroma-key magenta** yang sama (toleransi 70 +
  soft falloff + unspill).
- Verifikasi: sudut portrait alpha = 0, tidak ada sisa magenta
  di tepi rambut / jubah, emblem UI tidak kehilangan warna
  (ungu rubah, emas, crimson tetap utuh).

### Budget ukuran file

- Tiap PNG **< 1 MB**, total art **< 25 MB**.
- Background RGB 720×1280 polos biasanya 0,97–1,52 MB — bila
  melebihi budget: `MedianFilter(3)` + quantize adaptif 256 warna
  (Floyd-Steinberg dither), disimpan kembali sebagai **RGB**
  (piksel sama dengan versi palet, hanya mode yang RGB).
- Portrait 512×512 RGBA dan UI kecil jauh di bawah budget tanpa
  quantize.

## 5. Portrait — tokoh & ekspresi (ikut Visual Bible §4–§5)

Satu tokoh = satu warna jubah + satu ciri khas yang sama di **semua**
ekspresinya. Hanya mata + alis + mulut (+ garis wajah tipis) yang
berubah antar ekspresi. Wajah, rambut, dan jubah identik.

| ID | Tokoh | Jubah | Ciri khas |
|---|---|---|---|
| `char_hanjin_neutral` | Han Jin, 17 th, murid Sekte Pedang Awan | biru | sanggul + pin emas |
| `char_hanjin_angry` | Han Jin | biru | alis miring tajam ke dalam, mata menyipit, mulut datar |
| `char_hanjin_sad` | Han Jin | biru | alis naik ke dalam, mata berkaca menunduk, mulut melengkung ke bawah |
| `char_hanjin_serious` | Han Jin | biru | alis datar tegas, tatapan lurus ke penonton |
| `char_hanjin_smile` | Han Jin | biru | senyum lega / kemenangan, mata tersenyum |
| `char_guru_old` | Guru (sekarat di prolog) | cokelat | rambut + janggut putih, kerut halus — `old` adalah penanda usia, bukan emosi |
| `char_lian_smile` | Lian, kakak seperguruan | jade | rambut panjang + jepit emas, senyum hangat tulus (mata melengkung) |
| `char_lian_neutral` | Lian | jade | sama, mata terbuka |
| `char_lian_serious` | Lian | jade | rambut panjang + jepit emas, alis datar, tatapan memperingatkan |
| `char_feng_serious` | Feng, rival | biru gelap | ikat kepala merah, alis cenderung terangkat / menantang |
| `char_tuan_rubah_smile` | Tuan Rubah, makelar | ungu | telinga rubah oranye, senyum licik / jenaka yang tidak pernah sepenuhnya jujur |
| `char_mei_neutral` | Mei, pengembara | teal | sanggul + pin emas |
| `char_mei_smile` | Mei | teal | sanggul + pin emas, senyum geli / terharu yang ringan, bukan senyum lebar |
| `char_dao_serious` | Dao, target jadi kawan | abu gelap | bekas luka di pipi, tatapan waspada |
| `char_xue_neutral` | Xue, nona muda kultus | hitam | rambut putih panjang + mata merah, wajah dingin |
| `char_xue_smile` | Xue | hitam | rambut putih panjang + mata merah, senyum **tipis** dan singkat — bukan senyum lebar |
| `char_xue_sad` | Xue | hitam | rambut putih panjang + mata merah, alis naik ke dalam, mata memohon |
| `char_mo_angry` | Mo, rival kultus | hitam | rambut spike + mata merah (harus tetap terbaca), alis miring tajam |
| `char_pemimpin_aliansi_serious` | Pemimpin Aliansi | biru + emas | ikat kepala emas, janggut pendek (bukan panjang seperti Guru) |
| `char_tetua_kultus_serious` | Tetua Kultus | ungu gelap | tudung (wajah sebagian tertutup, mata tetap terbaca) — `old` TIDAK dipakai untuknya |

Aturan ekspresi (Visual Bible §4):

- `neutral`: mata terbuka, alis datar rileks, mulut tertutup lurus.
- `smile` berbeda tiap tokoh (lihat tabel di atas) — tidak ada
  senyum lebar bergigi di Fase 1.
- `angry`: alis miring tajam ke dalam, mata menyipit tajam, mulut
  datar tegang (bukan berteriak), garis dahi.
- `sad`: alis naik ke dalam, mata menunduk / berkaca (tanpa air
  mata mengalir), mulut melengkung ke bawah.
- `serious`: alis datar tegas, tatapan lurus ke penonton, mulut
  tertutup rapat, ketegangan dingin.
- `shocked`: **tidak ada di Fase 1** (0 scene memakai) — jangan
  digambar.
- `old`: **bukan emosi** — penanda usia, hanya untuk Guru.

## 6. Background — adegan Fase 1 (gaya manhwa, komposisi sama)

| ID | Adegan |
|---|---|
| `bg_sect_burn_night` | Sekte terbakar malam hari, api + bara + bulan pucat di balik asap |
| `bg_mountain_dawn` | Pegunungan fajar berlapis, pinus, kabut lembah, reruntuhan hitam di foreground (prolog) |
| `bg_alliance_hall` | Aula aliansi paling terang: pilar merah, spanduk krem, singgasana emas, lantai kayu |
| `bg_cult_hall` | Aula kultus: patung iblis, deret lilin merah, dupa, ungu + crimson, siluet murid tanpa wajah detail, tanpa cahaya siang |
| `bg_market_day` | Pasar siang: kios warna-warni, kerumunan siluet, tepi gang — tidak pernah kosong |
| `bg_forest_night` | Hutan malam: pinus gelap berlapis, bulan, kunang-kunang |
| `bg_village_dusk` | Desa senja: rumah + asap cerobong, sungai, lampion |
| `bg_title` | Latar judul: pegunungan fajar berkabut, siluet Sekte Pedang Awan di puncak, teratai hitam samar di langit; tengah gelap untuk judul + tombol menu |

## 7. Aturan membuat aset lanjutan (Fase 2)

1. Nama file **lowercase snake_case** persis SCHEMA §5 —
   `bg_<lokasi>_<waktu>`, `char_<nama>_<ekspresi>`, `ui_<nama>`.
   Nama salah = engine tidak membaca aset.
2. Pakai palet §2 di atas, jangan tambah warna baru tanpa catat di sini.
3. Background selalu 720×1280, portrait selalu 512×512 transparan.
4. Satu tokoh = satu warna jubah + satu ciri khas yang sama di semua
   ekspresinya (jangan ganti warna jubah antar ekspresi).
5. Ekspresi baru hanya dari daftar SCHEMA §5, dan ikuti panduan
   ekspresi `docs/07-visual-bible.md` §4 (arti senyum tiap tokoh,
   `old` hanya untuk Guru, `shocked` tidak dipakai di Fase 1).
6. **Daftarkan di `assets/manifest.json`** — semua file di
   `assets/art/` harus terdaftar, semua id di JSON cerita harus ada
   di manifest. File tanpa entri manifest = id yatim.
7. Validasi sebelum commit: cek dimensi (`PIL.Image.size`),
   portrait transparan (sudut alpha = 0), `python3 -m json.tool
   assets/manifest.json`, tiap PNG < 1 MB, total art < 25 MB,
   dan pastikan tidak ada id yatim.
8. Jangan commit APK/binary ke git. PNG aset adalah satu-satunya
   biner yang diizinkan di repo ini.

## 8. Ikon aplikasi — `icon.png` (root proyek, bukan di `assets/`)

- Ukuran **512×512**, RGBA, persegi. Emblem manhwa: **pedang tegak
  emas di atas teratai hitam** (kelopak gelap dengan outline emas)
  di atas latar tinta gelap `#101020`, sudut membulat transparan.
- **Tanpa teks** — tidak terbaca di ukuran kecil. Siluet harus tetap
  terbaca saat diperkecil ke 48×48 (ikon di HP): pedang emas vertikal
  di tengah + teratai hitam di dasar.
- **Jangan daftarkan di `assets/manifest.json`** — ikon bukan aset
  cerita. Lead yang memasangnya di `project.godot` (`config/icon`).
  `icon.png` adalah satu-satunya PNG di luar `assets/` yang diizinkan.
