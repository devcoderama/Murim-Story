# Visual Bible — Murim Pixel Story (Art Manhwa)

Dokumen ini ditulis AI2 (Agent Narrative) untuk AI3 (Agent Asset),
supaya tiap tokoh + lokasi digambar dengan benar dan konsisten dalam
gaya baru: **art 2D gaya komik Korea (manhwa / webtoon Murim)**.
Dokumen ini BUKAN gambar — AI3 yang menggambar, AI2 hanya menulis
arahannya.

## Aturan dasar (baca dulu)

- **Sumber kebenaran:** `assets/story/*.json` (7 file cerita Fase 1,
  68 scene — siapa muncul di mana, dengan ekspresi apa),
  `docs/01-story-design.md`, `docs/02-characters.md`
  (termasuk bagian **Penampilan** tiap tokoh),
  `docs/03-endings.md`, `docs/04-art-style.md` (palet + ciri khas
  Fase 1), `docs/06-art-direction-manhwa.md` (acuan gaya baru).
- **Yang TIDAK berubah:** ID aset, path file, dan struktur manifest
  tetap sama (`SCHEMA.md` §5 adalah hukum). Upgrade ini mengganti isi
  PNG di tempat — engine dan JSON cerita TIDAK disentuh.
- **Warna per alur + per tokoh TETAP** dari `docs/04-art-style.md`
  Fase 1 (lihat §3 di bawah). Jangan ganti warna jubah tokoh.
- **JANGAN menciptakan tokoh baru, lokasi baru, atau kejadian cerita
  baru.** Semua yang dideskripsikan di sini sudah ada di cerita.
- **"Bebas AI3"** artinya: detail itu TIDAK ada di cerita, jadi AI3
  bebas menentukannya sendiri — dan keputusan AI3 itu bukan kanon
  cerita baru, melainkan pilihan visual. Bila AI3 memilih sesuatu
  yang bertentangan dengan sifat / peran tokoh, itu salah — bukan
  bebas.
- Bahasa dokumen: Indonesia. Istilah visual boleh pakai istilah
  manhwa/webtoon yang umum.

## 1. Gaya manhwa yang dituju (ringkasan `docs/06-art-direction-manhwa.md`)

- **Line art tinta yang bersih** (bukan kotak piksel), shading cel +
  gradasi halus, pencahayaan dramatis (rim light, kontras
  terang-gelap).
- **Wajah detail dan ekspresif** — mata, alis, hidung, bibir terbaca;
  tiap tokoh langsung dikenali dari wajahnya, bukan cuma dari warna
  jubah.
- **Rambut + jubah mengalir** (ada gerakan, bukan bentuk kaku).
- Latar **ink-wash + watercolor** dengan kedalaman (depan / tengah /
  belakang, atmospheric perspective) — bukan latar datar satu bidang.
- Nuansa referensi (bukan meniru satu judul): webtoon Murim pada
  umumnya — sinematik, dramatis, painterly, warna kaya tapi tetap
  terbaca di layar HP portrait.
- **BUKAN pixel art:** tidak ada piksel kotak yang terlihat, tidak
  ada scaling NEAREST, tidak ada gradasi 2-warna saja.

### Spesifikasi teknis (wajib, dari `docs/06-art-direction-manhwa.md` §3)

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

- **Anggaran file:** tiap PNG < 1 MB, total semua art < 25 MB.
- **Tanpa teks / watermark** di dalam gambar apa pun (kecuali label
  yang memang bagian desain UI).
- **Konsistensi wajah:** satu tokoh harus berwajah sama di semua
  ekspresinya (`neutral`/`smile`/`angry`/`sad`/`serious`) — beda
  ekspresi, bukan beda orang.
- **Komposisi / framing TETAP** seperti aset Fase 1 (AI3 memakai PNG
  Fase 1 sebagai referensi komposisi) supaya adegan tetap cocok
  dengan teks cerita di tiap scene.

## 2. Lokasi — arahan visual per background (8 background di manifest)

Hitungan scene di bawah ini dihitung dari JSON cerita Fase 1
(68 scene). `bg_title` tidak dipakai di scene cerita mana pun —
ia latar menu utama.

### `bg_sect_burn_night` — Sekte Pedang Awan terbakar (5 scene)

- **Dipakai di:** prologue p1–p5 (malam pembantaian).
- **Mood:** Horor + duka. Malam paling gelap di game; api adalah
  satu-satunya yang hidup.
- **Waktu:** Tengah malam.
- **Sumber cahaya:** Api yang melahap atap perguruan (oranye terang)
  + bara beterbangan + bulan pucat di balik asap.
- **Suhu warna:** Dingin gelap (langit malam `#181C3A` /
  `#262C56`) lawan panas oranye api. Kontras setinggi mungkin.
- **Elemen WAJIB terlihat:** Atap perguruan yang terbakar, asap
  tebal menelan bulan, bara beterbangan, siluet tiang / bangunan
  sekte yang runtuh. Api harus terasa mengancam, bukan lampion
  hiasan.
- **TIDAK boleh ada:** Fajar / siang, suasana tenang, bunga /
  dedaunan segar, orang yang sedang tersenyum. Tidak ada salju.

### `bg_mountain_dawn` — Pegunungan fajar (4 scene)

- **Dipakai di:** prologue p6–p7 (Jin sendirian di reruntuhan),
  ending-ortodoks e4, ending-unortodoks e4 (Jin pergi saat fajar).
- **Mood:** Hening + awal baru. Lega yang pahit — sekte sudah
  hancur, tapi hari masih terbit.
- **Waktu:** Fajar, matahari baru naik.
- **Sumber cahaya:** Matahari fajar rendah di cakrawala.
- **Suhu warna:** Hangat (`#FFB778` atas / `#FFD696` bawah),
  dengan kabut lembah yang dingin di bawah.
- **Elemen WAJIB terlihat:** Pegunungan berlapis (depan / tengah /
  belakang, atmospheric perspective), pinus `#1C4E34`, kabut
  lembah. Di prologue p6–p7, puing hitam sekte harus terasa di
  depan (tanah hangus, asap tipis) — ini fajar DI ATAS reruntuhan,
  bukan fajar liburan.
- **TIDAK boleh ada:** Api kebakaran besar, langit malam, aula /
  bangunan megah di tengah gambar.

### `bg_alliance_hall` — Aula Aliansi Bela Diri (13 scene)

- **Dipakai di:** ch1-ortodoks s1–s6, s11–s14; ending-ortodoks
  e1–e3 (sidang pembongkaran dalang).
- **Mood:** Megah + tegang. Keadilan yang resmi — dan di balik
  kemegahannya ada pengkhianat.
- **Waktu:** Siang, di dalam ruang.
- **Sumber cahaya:** Cahaya siang dari jendela + pantulan emas
  (`#F0C85A`).
- **Suhu warna:** Terang, bersih — biru + putih + emas (palet
  Ortodoks). Ini latar paling terang di game.
- **Elemen WAJIB terlihat:** Pilar merah `#B22222`, spanduk krem
  `#F5E6C8`, singgasana / kursi emas di ujung aula. Lantai kayu
  `#784820`. Aula harus terasa BESAR — langit-langit tinggi,
  tiang-tiang berulang ke belakang.
- **TIDAK boleh ada:** Lilin merah kultus, ungu gelap, patung
  iblis, kegelapan yang menelan ruangan. Jangan gambar aula yang
  terasa seperti kuil iblis.

### `bg_cult_hall` — Aula Kultus Iblis (17 scene)

- **Dipakai di:** ch1-demonic s1–s14; ending-demonic e1–e3.
  Latar yang paling sering muncul di Fase 1.
- **Mood:** Gelap + menekan + menggoda. Kekuatan yang dibayar
  dengan diri sendiri.
- **Waktu:** Malam / di dalam ruang tanpa jendela (tengah malam
  saat latihan, ch1-demonic s7).
- **Sumber cahaya:** Lilin merah + bara dupa — titik-titik api
  kecil di kegelapan, bukan cahaya ruangan.
- **Suhu warna:** Dingin ungu gelap (`#482060`) + merah crimson
  (`#8C1428`). Hitam dominan.
- **Elemen WAJIB terlihat:** Patung iblis, lilin merah berderet,
  asap dupa pahit, murid-murid berlatih dalam diam (siluet saja,
  tanpa wajah detail — ini latar, bukan portrait). Aula harus
  terasa dalam dan gelap, bukan ruangan kecil.
- **TIDAK boleh ada:** Cahaya siang / jendela terang, spanduk krem
  aliansi, warna hangat cerah, suasana pasar yang ramai.

### `bg_market_day` — Kota pasar siang (8 scene)

- **Dipakai di:** ch1-unortodoks s1–s8 (kedatangan Jin di kota,
  pekerjaan Rubah, penangkapan Dao).
- **Mood:** Ramai + bebas + abu-abu. Kota yang tidak pernah tidur —
  semua orang punya harga.
- **Waktu:** Siang.
- **Sumber cahaya:** Matahari siang.
- **Suhu warna:** Cerah, langit siang `#87BEE6`, kios
  warna-warni.
- **Elemen WAJIB terlihat:** Kios-kios warna-warni, lampion,
  rumah-rumah kota, jalan yang ramai (orang-orang sebagai siluet
  kecil, tanpa wajah detail). Gang-gang di tepi gambar harus
  terasa — kota ini punya sisi gelap di balik keramaiannya.
- **TIDAK boleh ada:** Malam, api kebakaran, salju, aula megah /
  kuil. Jangan gambar pasar yang kosong dan sepi.

### `bg_forest_night` — Hutan pinus malam (17 scene)

- **Dipakai di:** prologue p8–p14 (pertemuan 3 penawar jalan);
  ch1-unortodoks s9–s14 (api unggun); ending-unortodoks e1–e3;
  ending-demonic e4 (Jin pergi ke hutan). Latar yang paling sering
  muncul di Fase 1 (bersama `bg_cult_hall`).
- **Mood:** Misterius + menentukan. Di hutan inilah Jin memilih
  jalan hidupnya — tiga sosok menunggu di balik pepohonan.
- **Waktu:** Malam.
- **Sumber cahaya:** Bulan + kunang-kunang.
- **Suhu warna:** Dingin — pinus gelap `#1C4E34`, langit malam
  `#181C3A`, cahaya bulan kebiruan, kunang-kunang kuning kecil.
- **Elemen WAJIB terlihat:** Pinus gelap berlapis, bulan, 
...[truncated 10432 chars]
## 2A. Lokasi baru — Fase 2 (6 lokasi, untuk AI3)

Enam lokasi baru Fase 2 (1–2 per alur). Id bg di bawah ini DIDAFTARKAN
di sini untuk AI3 + Lead — **belum ada di `assets/manifest.json`**,
jadi JSON cerita Fase 2 memakai bg sementara dari 7 bg lama (lihat
baris "bg sementara di JSON" di tiap lokasi). Begitu AI3 menggambar
bg barunya dan Lead mendaftarkannya di manifest, satu perbaikan kecil
(seperti Fix 02/03) mengganti field `bg` di scene terkait ke id baru
ini. Jangan ubah arti 8 background Fase 1.

### `bg_library_night` — Perpustakaan Arsip Aliansi (malam)

- **Dipakai di:** ch2-ortodoks s4 (Jin dan Lian menemukan surat
  bersegel), s9 (Lian menunjukkan buku besar gudang), s10 (Tetua Wu
  menangkap mereka di perpustakaan).
- **Mood:** Sunyi + mengintip. Pengetahuan yang disembunyikan —
  setiap rak bisa menyimpan bukti, setiap langkah bisa ketahuan.
- **Waktu:** Malam.
- **Sumber cahaya:** Lilin kecil di meja baca + cahaya bulan tipis
  dari jendela tinggi.
- **Suhu warna:** Dingin gelap — kayu gelap `#543218`, bayangan
  tinta `#101020`, cahaya lilin hangat kecil.
- **Elemen WAJIB terlihat:** Rak-rak arsip menjulang, gulungan dan
  buku besar berdebu, meja baca dengan lilin, jendela tinggi.
  Ruangan harus terasa DALAM — rak berulang ke belakang.
- **TIDAK boleh ada:** Cahaya siang, keramaian, spanduk krem aula
  besar, lilin merah kultus.
- bg sementara di JSON: `bg_alliance_hall`.

### `bg_training_ground_dawn` — Lapangan Latihan Aliansi (fajar)

- **Dipakai di:** ch2-ortodoks s6 (Kapten Wei memperkenalkan diri
  dan melatih Jin), s7 (Feng menantang sparring), s8 (terobosan ilmu
  pedang Jin).
- **Mood:** Segar + tegang. Fajar yang jujur — tempat pedang bicara
  tanpa kata.
- **Waktu:** Fajar.
- **Sumber cahaya:** Matahari fajar rendah.
- **Suhu warna:** Hangat (`#FFB778` / `#FFD696`) di atas tanah
  latihan yang dingin.
- **Elemen WAJIB terlihat:** Tanah latihan yang dipadatkan, rak
  pedang kayu, tiang-tiang latihan, kabut tipis pagi, pegunungan di
  kejauhan.
- **TIDAK boleh ada:** Aula megah, lampion pasar, api kebakaran,
  malam.
- bg sementara di JSON: `bg_mountain_dawn`.

### `bg_black_market_night` — Pasar Gelap (malam)

- **Dipakai di:** ch3-unortodoks s1–s13 (lelang pasar gelap —
  tempat Qian membayar para pembunuh bertopeng, dan tempat Jin
  membongkar pembayarannya).
- **Mood:** Tegang + rahasia. Semua orang menawar, tidak ada yang
  tersenyum.
- **Waktu:** Malam.
- **Sumber cahaya:** Lampion redup + lilin di panggung lelang.
- **Suhu warna:** Dingin gelap dengan titik-titik cahaya hangat —
  ungu gelap dan hitam dominan, emas redup di panggung.
- **Elemen WAJIB terlihat:** Panggung lelang kayu di tengah,
  lampion redup, wajah-wajah bertudung (siluet, tanpa wajah
  detail), barang-barang terlarang di peti, buku bersampul hitam
  di tangan pelelang.
- **TIDAK boleh ada:** Cahaya siang, kios warna-warni yang ceria,
  keramaian pasar siang. Jangan gambar pasar siang yang
  digelapkan — ini pasar yang memang hidup di malam hari.
- **bg sementara di JSON:** `bg_market_day`.

### `bg_teahouse_dusk` — Kedai Teh Lao Chen (senja)

- **Dipakai di:** ch2-unortodoks s4, s10 (kedai teh Lao Chen —
  tempat Mei menemukan jejak pengembara yang menghilang, dan
  tempat Lao Chen mengatur jalan masuk ke lelang).
- **Mood:** Tenang + waspada. Satu-satunya tempat di kota di mana
  kabar lebih berharga dari perak.
- **Waktu:** Senja.
- **Sumber cahaya:** Lampu minyak kedai + cahaya senja dari
  jendela.
- **Suhu warna:** Hangat kusam — cokelat teh, kayu tua, cahaya
  senja jingga yang meredup.
- **Elemen WAJIB terlihat:** Meja kayu tua dengan teko dan cangkir
  teh, asap teh yang mengepul, jendela kecil dengan cahaya senja,
  rak-rak kayu dengan toples teh. Kedai harus terasa kecil dan
  tua, bukan megah.
- **TIDAK boleh ada:** Keramaian pasar, lampion meriah, aula
  megah. Jangan gambar kedai yang terang benderang seperti siang
  hari.
- **bg sementara di JSON:** `bg_village_dusk`.

### `bg_cult_cave_night` — Gua Latihan Kultus (malam)

- **Dipakai di:** ch2-demonic s3 (latihan pertama Jin), s7–s9
  (duel melawan Mo dan terobosan ilmu iblis).
- **Mood:** Terjepit + menguji. Gua adalah tempat ilmu iblis
  ditempa — sempit, dingin, dan tidak ada jalan keluar selain
  menjadi lebih kuat.
- **Waktu:** Malam.
- **Sumber cahaya:** Obor di dinding gua + kilat merah samar dari
  ilmu yang sedang dilatih.
- **Suhu warna:** Dingin — batu gelap, ungu gelap `#482060`,
  dengan percikan merah crimson `#8C1428` dari ilmu iblis.
- **Elemen WAJIB terlihat:** Dinding batu gua yang basah oleh
  embun hitam, stalaktit, lantai batu yang retak oleh latihan,
  obor-obor di dinding. Gua harus terasa SEMPIT — berbeda dari
  aula kultus yang besar dan megah.
- **TIDAK boleh ada:** Cahaya siang / jendela, patung iblis besar,
  lilin hitam berderet seperti di aula, suasana pasar yang ramai.
- bg sementara di JSON: `bg_cult_hall`.

### `bg_demon_altar_night` — Altar Iblis (malam)

- **Dipakai di:** ch2-demonic s14 (ritual altar); ch3-demonic
  s1–s3, s6, s13–s14 (malam ritual, duel di depan altar, pilihan
  akhir); ending-demonic e5–e8 (Heavenly Demon).
- **Mood:** Sakral + mengancam. Altar adalah jantung kultus —
  tempat ilmu iblis disembah, dan tempat Xue berencana
  menghancurkannya.
- **Waktu:** Tengah malam.
- **Sumber cahaya:** Lilin hitam berderet + api hitam di atas
  altar (api yang menyala gelap, bukan oranye terang).
- **Suhu warna:** Hitam dominan + merah crimson `#8C1428` +
  ungu gelap `#482060`. Api hitam harus terbaca sebagai api —
  bukan sebagai asap atau lubang.
- **Elemen WAJIB terlihat:** Altar batu hitam di tengah, patung
  iblis di belakang altar, lilin hitam berderet, murid-murid
  kultus berlutut dalam diam (siluet saja, tanpa wajah detail).
  Altar harus terasa BESAR dan menekan — langit-langit hilang
  dalam kegelapan.
- **TIDAK boleh ada:** Cahaya siang / jendela terang, spanduk krem
  aliansi, warna hangat cerah, suasana pasar yang ramai.
- bg sementara di JSON: `bg_cult_hall`.
### Tokoh baru Fase 2 — arahan portrait untuk AI3

Enam tokoh baru butuh portrait gaya manhwa (2–3 ekspresi per tokoh,
diusulkan — AI3 yang menentukan finalnya; di JSON Fase 2 portrait
mereka masih `""`):

| Tokoh | Portrait yang dibutuhkan (diusulkan) | Warna jubah |
|---|---|---|
| Tetua Wu | `serious` (utama), `neutral` | Bebas AI3 (biru gelap + emas disarankan) |
| Kapten Wei | `serious` (utama), `neutral` | Biru Ortodoks `#3460A8` + aksen perak |
| Tuan Qian | `serious`, `smile` (senyum saudagar) | Hitam / abu gelap + emas `#D4A017` |
| Lao Chen | `neutral`, `smile` (tipis) | Warna teh / cokelat kusam (netral) |
| Bai Gu | `serious` (utama — dingin mengawasi) | Hitam kultus |
| A Zhu | `sad` (utama — takut dan bingung) | Gelap sederhana (pelayan kultus) |

Detail penampilan lengkap tiap tokoh baru ada di
`docs/02-characters.md` (bagian **Penampilan** masing-masing).

## 3. Identitas visual per alur

Tiga alur harus langsung terasa beda di layar — dari palet, cahaya,
dan kesan — bahkan sebelum pemain membaca teksnya. Warna-warna di
bawah ini TETAP dari `docs/04-art-style.md` Fase 1 (jangan diganti).

| Alur | Palet utama | Cahaya | Kesan di layar |
|---|---|---|---|
| **Ortodoks** | Biru `#3460A8` + putih `#F0F0EB` + emas `#D4A017` | Terang, siang, jendela emas | Megah, bersih, resmi — tapi tegang: keadilan yang diawasi dari dalam |
| **Unortodoks** | Ungu `#60348C` + oranye rubah + teal | Siang pasar yang cerah + bayangan gang | Ramai, bebas, hangat di permukaan — abu-abu di tepinya |
| **Demonic** | Hitam + merah crimson `#8C1428` + ungu gelap `#482060` | Lilin merah di kegelapan | Gelap, dramatis, menekan — kekuatan yang membara pelan |

- **Ortodoks — latar:** `bg_alliance_hall`, `bg_village_dusk`,
  `bg_mountain_dawn`. **Tokoh:** Han Jin (biru), Lian (jade
  `#2E8B57`), Feng (biru gelap), Pemimpin Aliansi (biru + emas).
  Rim light hangat, garis bersih, komposisi simetris (aula) —
  keteraturan yang retak oleh pengkhianat di dalamnya.
- **Unortodoks — latar:** `bg_market_day`, `bg_forest_night`.
  **Tokoh:** Tuan Rubah (ungu + oranye rubah), Mei (teal), Dao
  (abu gelap). Cahaya siang yang jujur + bayangan gang yang dalam —
  tidak ada tempat yang sepenuhnya terang atau sepenuhnya gelap.
  Komposisi ramai, diagonal, tidak simetris (kota, hutan).
- **Demonic — latar:** `bg_cult_hall`, `bg_forest_night`.
  **Tokoh:** Xue (hitam/merah + mata merah), Mo (hitam + mata
  merah), Tetua Kultus (ungu gelap + tudung). Cahaya lilin yang
  sempit, bayangan besar, rim light merah tipis di tepi jubah —
  ilmu iblis harus terasa seperti api yang menagih, bukan seperti
  lampu hiasan. Han Jin di alur ini tetap berjubah biru (jangan
  ganti jubahnya jadi hitam) — ia orang luar di kultus, dan
  perbedaan itu penting secara visual.

## 4. Panduan ekspresi — arti tiap ekspresi di game ini

Ekspresi yang diizinkan (`SCHEMA.md` §5): `neutral`, `smile`,
`angry`, `sad`, `serious`, `shocked`, `old`. Satu tokoh harus
berwajah SAMA di semua ekspresinya — beda ekspresi, bukan beda
orang. Yang membedakan ekspresi hanyalah mata + alis + mulut
(dan sedikit garis wajah), bukan bentuk wajah, rambut, atau jubah.
Hitungan scene di bawah ini dihitung dari JSON cerita Fase 1.

### `neutral` — wajah dasar

- **Arti di game:** Mendengarkan, menahan diri, belum memutuskan.
  Ini wajah "istirahat" tokoh — pemain melihatnya paling sering.
- **Cara menggambar (manhwa):** Mata terbuka normal, alis datar
  rileks, mulut tertutup lurus. Tanpa kerutan dahi, tanpa senyum.
- **Yang punya di Fase 1:** Han Jin (9), Lian (1), Mei (3),
  Xue (2).

### `smile` — senyum (artinya beda per tokoh!)

- **Arti di game:** BUKAN satu emosi yang sama. Senyum tiap tokoh
  artinya beda — AI3 harus menggambar senyum yang tepat, bukan
  sekadar "mulut melengkung":
  - **Lian (3):** Senyum hangat dan jujur — menyambut, meneguhkan.
    Mata ikut tersenyum (mata tertutup sebagian / melengkung).
  - **Tuan Rubah (4):** Senyum licik / jenaka — senyum yang tidak
    pernah sepenuhnya jujur. Mata menyipit main-main, bukan mata
    hangat. Ini senyum topengnya.
  - **Mei (2):** Senyum geli / terharu — "Heh" saat Jin melindungi
    orang asing (s9), terharu soal kebebasan (s13). Ringan, bukan
    senyum lebar panggung.
  - **Xue (2):** Senyum tipis dan singkat — memuji ("Pintar", s5),
    menghormati ("Aku... menghormati itu", s10). Dingin yang
    mencair sedikit — jangan digambar senyum lebar seperti Lian.
  - **Han Jin (1):** Senyum lega / kemenangan — saat mengangkat
    bukti dalang tinggi-tinggi (ending-ortodoks e3). Satu-satunya
    senyum Jin di Fase 1, dan itu senyum orang yang baru saja
    membayar harga besar.
- **Cara menggambar (manhwa):** Mata tertutup melengkung / menyipit
  sesuai tokoh, pipi sedikit naik. Jangan gambar gigi penuh
  kecuali senyumnya memang lebar (tidak ada senyum lebar di
  Fase 1).

### `angry` — marah

- **Arti di game:** Marah yang memegang kendali — atau marah yang
  memegang orangnya. Jin marah karena dendam; Mo marah karena
  itulah dirinya.
- **Cara menggambar (manhwa):** Alis miring tajam ke dalam, mata
  menyipit / menatap tajam, mulut datar tegang (bukan teriak
  terbuka). Garis dahi tegas. Untuk Mo, mata merahnya harus tetap
  terbaca — marahnya ada di mata, bukan cuma di alis.
- **Yang punya di Fase 1:** Han Jin (2) — mengejar penyerang
  (prolog p5), ilmu iblis membara (ch1-demonic s8); Mo (4) —
  satu-satunya ekspresi Mo di Fase 1.

### `sad` — sedih / duka

- **Arti di game:** Duka, kehilangan, dan khawatir — bukan putus
  asa total. Tokohnya masih berdiri, tapi hatinya berat.
- **Cara menggambar (manhwa):** Alis naik ke dalam, mata sayu /
  berkaca (tanpa air mata mengalir deras — ini manhwa Murim,
  bukan melodrama), mulut melengkung ke bawah. Bahu sedikit turun
  (bust tetap, tapi garis bahu boleh melembut).
- **Yang punya di Fase 1:** Han Jin (2) — mengubur Guru (prolog
  p7), meninggalkan kultus (ending-demonic e4); Xue (2) —
  khawatir soal urat hitam Jin (ch1-demonic s13), memohon pada Jin
  (ending-demonic e2).

### `serious` — serius / tegang

- **Arti di game:** Ekspresi "kerja" di game ini — keputusan,
  peringatan, ancaman, dan sumpah. Ini ekspresi paling sering
  kedua setelah `neutral`, dan ekspresi default para pemimpin,
  rival, dan orang yang sedang menguji Jin.
- **Cara menggambar (manhwa):** Alis datar dan tegas, tatapan
  lurus ke depan (ke arah pemain), mulut tertutup rapat. Tanpa
  senyum, tanpa kerutan marah — tegang yang dingin, bukan tegang
  yang panik.
- **Yang punya di Fase 1:** Han Jin (3), Lian (1), Feng (3 —
  satu-satunya ekspresinya), Pemimpin Aliansi (3 — satu-satunya
  ekspresinya), Dao (3 — satu-satunya ekspresinya), Tetua Kultus
  (2 — satu-satunya ekspresinya).

### `shocked` — terkejut

- **Arti di game:** Terkejut — mata membesar karena sesuatu yang
  tidak diduga (bukti dalang terungkap, pengkhianatan terbongkar).
- **Cara menggambar (manhwa):** Mata membesar, alis naik tinggi,
  mulut terbuka sedikit. Beda dari `sad` (alis naik ke dalam)
  dan dari `angry` (alis miring ke dalam).
- **Yang punya di Fase 1:** TIDAK ADA — 0 portrait `shocked` di
  manifest Fase 1, dan tidak ada scene yang memakainya. Jangan
  menggambar `shocked` untuk menggantikan `sad` / `angry` di
  Fase 1. Ekspresi ini untuk Fase 2 (Bab 2–3), mengikuti daftar
  `SCHEMA.md` §5.

### `old` — penanda usia (BUKAN emosi)

- **Arti di game:** `old` bukan emosi — ia penanda usia. Dipakai
  hanya untuk tokoh tua, dan wajahnya tetap wajah orang tua yang
  tenang (bukan wajah sedih, bukan wajah marah).
- **Cara menggambar (manhwa):** Keriput halus di sudut mata dan
  dahi, mata sayu tapi jernih, garis wajah lebih dalam dari tokoh
  muda. Janggut putih (Guru) adalah bagian dari `old`, bukan
  aksesoris tambahan.
- **Yang punya di Fase 1:** Guru (2) — satu-satunya pemakai
  `old`. Jangan terapkan `old` ke tokoh lain di Fase 1, termasuk
  Tetua Kultus (ia memakai `serious`, bukan `old` — tudungnya yang
  menandai usianya, bukan keriput).

## 5. Aturan konsistensi + cakupan Fase 1

- **Satu tokoh = satu warna jubah + satu ciri khas yang sama di
  semua ekspresinya.** Jangan ganti warna jubah antar ekspresi.
  Jangan ganti ciri khas (sanggul + pin emas Jin, jepit emas Lian,
  ikat kepala merah Feng, ikat kepala emas + janggut pendek
  Pemimpin Aliansi, telinga rubah oranye Tuan Rubah, sanggul + pin
  emas Mei, bekas luka pipi Dao, rambut putih + mata merah Xue,
  rambut spike + mata merah Mo, tudung Tetua Kultus, rambut +
  janggut putih Guru).
- **Wajah sama di semua ekspresi** (lihat §4). Bila AI3 menggambar
  ulang satu ekspresi, bandingkan dengan ekspresi lain tokoh yang
  sama — harus terlihat seperti orang yang sama.
- **Portrait yang ada di Fase 1 (20, dari manifest):**
  Han Jin `neutral`/`angry`/`sad`/`serious`/`smile`; Guru `old`;
  Lian `smile`/`neutral`/`serious`; Feng `serious`; Pemimpin
  Aliansi `serious`; Tuan Rubah `smile`; Mei `neutral`/`smile`;
  Dao `serious`; Xue `neutral`/`smile`/`sad`; Mo `angry`; Tetua
  Kultus `serious`. Tidak ada `shocked` di Fase 1.
- **Background yang ada di Fase 1 (8, dari manifest):**
  `bg_sect_burn_night`, `bg_mountain_dawn`, `bg_alliance_hall`,
  `bg_cult_hall`, `bg_market_day`, `bg_forest_night`,
  `bg_village_dusk`, `bg_title`.
- **Yang TIDAK ada di Fase 1 (jangan digambar untuk tugas ini):**
  tokoh baru, lokasi baru, ekspresi `shocked`, adegan Bab 2–3,
  ending Fase 2. Semua itu menunggu keputusan scope Fase 2.
- **Sumber yang dipakai dokumen ini:** `assets/story/*.json`
  (7 file, 68 scene), `docs/01-story-design.md`,
  `docs/02-characters.md`, `docs/03-endings.md`,
  `docs/04-art-style.md` (palet + ciri khas Fase 1),
  `docs/06-art-direction-manhwa.md` (acuan gaya baru),
  `assets/manifest.json` (daftar ID aset).
