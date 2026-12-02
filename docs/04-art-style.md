# Panduan Gaya Visual — Murim Pixel Story (Fase 1)

Dokumen ini milik AI3 (Agent Asset). Aturan penamaan + manifest tetap
tunduk pada `SCHEMA.md` §5 — dokumen ini hanya menjelaskan **gaya** agar
aset Fase 2 konsisten dengan Fase 1.

## 1. Gaya umum

- **Pixel art Murim / wuxia**, konsisten dengan Murim-WorldBox 2D.
  Bentuk disederhanakan jadi blok piksel besar, tanpa anti-aliasing,
  tanpa gradasi halus di luar gradasi langit (vertikal, 2 warna).
- Gambar digambar di kanvas kecil lalu diperbesar dengan
  **NEAREST neighbour** (piksel tetap kotak, tidak blur).
- Suasana: malam gelap + api / fajar hangat / aula megah. Kontras
  tinggi, siluet terbaca dari jauh di layar HP portrait.
- Bahasa UI + komentar: Indonesia.

## 2. Palet (dipakai di semua aset Fase 1)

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
  Feng biru gelap, Lian hijau jade.
- **Unortodoks** — ungu + oranye rubah + teal. Tuan Rubah ungu
  `#60348C` + telinga rubah oranye, Mei teal.
- **Demonic** — hitam + merah crimson + ungu gelap. Xue hitam/merah
  + mata merah, Mo hitam, Tetua Kultus ungu gelap + tudung.

## 3. Ukuran (wajib, sesuai SCHEMA §5)

| Jenis | Ukuran | Catatan |
|---|---|---|
| Background | **720×1280** (portrait, = viewport game) | RGB, opaque |
| Portrait tokoh | **512×512** | RGBA, **transparan** di luar bust |
| `ui_dialogue_box` | 680×200 | RGBA, kotak dialog gelap + bingkai emas |
| `ui_choice_btn` | 600×110 | RGBA, tombol gelap + bingkai emas + panah `>` |
| `ui_karma_icon` | 128×128 | RGBA transparan, yin-yang hitam/putih + ring emas |
| `ui_path_ortodoks` | 256×256 | RGBA transparan, pedang + gunung |
| `ui_path_unortodoks` | 256×256 | RGBA transparan, topi pengembara + koin |
| `ui_path_demonic` | 256×256 | RGBA transparan, topeng iblis merah |
| `ui_save_icon` | 128×128 | RGBA transparan, gulungan / kertas + emas |

## 4. Cara membuat aset (Fase 1 — yang dipakai)

Aset Fase 1 dibuat **programatik** (bukan AI image generation), supaya
27 file konsisten persis: satu skrip Python + Pillow,
`generate_assets.py` (disimpan di workspace AI3, bukan di repo).

- Background: kanvas **90×160**, digambar dengan fungsi per adegan
  (gradasi langit → pegunungan lapis → bangunan/pohon → api/lampion/
  kunang-kunang), lalu `resize(720, 1280, NEAREST)`.
- Portrait: kanvas **64×64 transparan**, bust (bahu + leher + wajah),
  lalu `resize(512, 512, NEAREST)`.
  - Kepala: elips kulit, tengah `(32, 28)`, jari-jari ±13 piksel.
  - Mata: blok hitam 4×3 piksel (netral/serius/marah/sedih), mata
    tertutup melengkung untuk `smile`, mata merah untuk tokoh kultus.
  - Alis + mulut membedakan ekspresi (lihat tabel §5).
  - Rambut per tokoh (sanggul, panjang, tudung, telinga rubah, dsb.)
    + 1 aksen khas (jepit emas Lian, ikat kepala merah Feng, bekas
    luka Dao, janggut putih Guru).
- UI: digambar langsung ukuran asli, `rounded_rectangle` gelap
  `(18, 16, 28, alpha 235)` + outline emas 4 px + outline dalam
  cokelat-emas 2 px + ornamen sudut emas.
- Setiap adegan/tokoh pakai `random.Random(seed)` sendiri, jadi hasil
  deterministik — jalankan ulang skrip = file yang sama.

## 5. Portrait — tokoh & ekspresi Fase 1

| ID | Tokoh | Jubah | Ciri khas |
|---|---|---|---|
| `char_hanjin_neutral` | Han Jin, 17 th, murid Sekte Pedang Awan | biru | sanggul + pin emas |
| `char_hanjin_angry` | Han Jin | biru | alis miring ke dalam, mulut datar |
| `char_hanjin_sad` | Han Jin | biru | alis naik ke dalam, mulut melengkung ke bawah |
| `char_hanjin_serious` | Han Jin | biru | sanggul + pin emas, alis datar |
| `char_hanjin_smile` | Han Jin | biru | sanggul + pin emas, mata tertutup senyum |
| `char_guru_old` | Guru (sekarat di prolog) | cokelat | rambut + janggut putih |
| `char_lian_smile` | Lian, kakak seperguruan | jade | rambut panjang + jepit emas, mata tertutup senyum |
| `char_lian_neutral` | Lian | jade | sama, mata terbuka |
| `char_lian_serious` | Lian | jade | rambut panjang + jepit emas, alis datar |
| `char_feng_serious` | Feng, rival | biru gelap | ikat kepala merah |
| `char_tuan_rubah_smile` | Tuan Rubah, makelar | ungu | telinga rubah oranye |
| `char_mei_neutral` | Mei, pengembara | teal | sanggul + pin emas |
| `char_mei_smile` | Mei | teal | sanggul + pin emas, mata tertutup senyum |
| `char_dao_serious` | Dao, target jadi kawan | abu gelap | bekas luka di pipi |
| `char_xue_neutral` | Xue, nona muda kultus | hitam | rambut putih panjang + mata merah |
| `char_xue_smile` | Xue | hitam | rambut putih panjang + mata merah, mata tertutup senyum tipis |
| `char_xue_sad` | Xue | hitam | rambut putih panjang + mata merah, alis naik ke dalam |
| `char_mo_angry` | Mo, rival kultus | hitam | rambut spike + mata merah |
| `char_pemimpin_aliansi_serious` | Pemimpin Aliansi | biru + emas | ikat kepala emas, janggut pendek |
| `char_tetua_kultus_serious` | Tetua Kultus | ungu gelap | tudung |

Ekspresi yang diizinkan (SCHEMA §5): `neutral`, `smile`, `angry`,
`sad`, `serious`, `shocked`, `old` (khusus penanda usia).

## 6. Background — adegan Fase 1

| ID | Adegan |
|---|---|
| `bg_sect_burn_night` | Sekte terbakar malam hari, api + bara + bulan |
| `bg_mountain_dawn` | Pegunungan fajar, matahari, pinus, kabut lembah |
| `bg_alliance_hall` | Aula aliansi: pilar merah, spanduk krem, singgasana emas |
| `bg_cult_hall` | Aula kultus: ungu gelap, patung iblis, lilin merah |
| `bg_market_day` | Pasar siang: kios warna-warni, lampion, rumah |
| `bg_forest_night` | Hutan malam: bulan, kunang-kunang, pinus gelap |
| `bg_village_dusk` | Desa senja: rumah + asap cerobong, sungai, lampion |
| `bg_title` | Latar judul: pegunungan fajar berkabut, siluet Sekte Pedang Awan di puncak, teratai hitam samar; tengah gelap untuk judul + tombol menu |

## 7. Aturan membuat aset lanjutan (Fase 2)

1. Nama file **lowercase snake_case** persis SCHEMA §5 —
   `bg_<lokasi>_<waktu>`, `char_<nama>_<ekspresi>`, `ui_<nama>`.
   Nama salah = engine tidak membaca aset.
2. Pakai palet §2 di atas, jangan tambah warna baru tanpa catat di sini.
3. Background selalu 720×1280, portrait selalu 512×512 transparan.
4. Satu tokoh = satu warna jubah + satu ciri khas yang sama di semua
   ekspresinya (jangan ganti warna jubah antar ekspresi).
5. Ekspresi baru hanya dari daftar SCHEMA §5.
6. **Daftarkan di `assets/manifest.json`** — semua file di
   `assets/art/` harus terdaftar, semua id di JSON cerita harus ada
   di manifest. File tanpa entri manifest = id yatim.
7. Validasi sebelum commit: cek dimensi (`PIL.Image.size`),
   portrait transparan (sudut alpha = 0), `python3 -m json.tool
   assets/manifest.json`, dan pastikan tidak ada id yatim.
8. Jangan commit APK/binary ke git. PNG aset adalah satu-satunya
   biner yang diizinkan di repo ini.

## 8. Ikon aplikasi — `icon.png` (root proyek, bukan di `assets/`)

- Ukuran **512×512**, RGBA, persegi. Emblem pixel art: **pedang tegak
  emas + teratai hitam** (kelopak gelap dengan outline emas) di atas
  latar gelap tinta `#101020` + bingkai emas.
- **Tanpa teks** — tidak terbaca di ukuran kecil. Siluet harus tetap
  terbaca saat diperkecil ke 48×48 (ikon di HP): pedang emas vertikal
  di tengah + teratai hitam di dasar.
- **Jangan daftarkan di `assets/manifest.json`** — ikon bukan aset
  cerita. Lead yang memasangnya di `project.godot` (`config/icon`).
  `icon.png` adalah satu-satunya PNG di luar `assets/` yang diizinkan.
