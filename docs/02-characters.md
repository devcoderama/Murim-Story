# Lembar Tokoh — Murim Pixel Story

Semua nama pembicara di JSON cerita (`assets/story/*.json`) harus ada di
dokumen ini. `id rel` dipakai di `set`/`requires` (`SCHEMA.md` §3) —
hanya id di bawah ini yang boleh dipakai. Han Jin adalah protagonis,
jadi ia tidak punya `id rel` (tidak ada hubungan dengan diri sendiri).

| Tokoh | id rel | Alur | Peran |
|---|---|---|---|
| Han Jin | — | Semua (protagonis) | Murid terakhir Sekte Pedang Awan |
| Guru | `guru` | Prolog | Guru Sekte Pedang Awan, tewas di malam pembantaian |
| Lian | `lian` | Ortodoks | Kakak seperguruan Jin, murid aliansi |
| Feng | `feng` | Ortodoks | Rival Jin di aliansi |
| Pemimpin Aliansi | `pemimpin_aliansi` | Ortodoks | Pemimpin Aliansi Bela Diri |
| Tuan Rubah | `tuan_rubah` | Unortodoks | Makelar kabar, pengembara tanpa sekte |
| Mei | `mei` | Unortodoks | Pengembara, kawan Jin di kota pasar |
| Dao | `dao` | Unortodoks | Target yang jadi kawan Jin |
| Xue | `xue` | Demonic | Nona Muda Kultus Iblis |
| Mo | `mo` | Demonic | Rival Jin sesama murid kultus |
| Tetua Kultus | `tetua_kultus` | Demonic | Tetua Kultus Iblis |
| Tetua Wu | `tetua_wu` (diusulkan) | Ortodoks | Tetua pengkhianat aliansi, antagonis |
| Kapten Wei | `kapten_wei` (diusulkan) | Ortodoks | Kapten penjaga aliansi, sekutu Jin |
| Tuan Qian | `tuan_qian` (diusulkan) | Unortodoks | Saudagar pendana pasukan bertopeng, antagonis |
| Lao Chen | `lao_chen` (diusulkan) | Unortodoks | Pemilik kedai teh, informan kota |
| Bai Gu | `bai_gu` (diusulkan) | Demonic | Murid senior kultus, tangan kanan Tetua |
| A Zhu | `a_zhu` (diusulkan) | Demonic | Pelayan kultus, korban ilmu iblis |

Catatan: tiga penawar jalan di prolog — utusan Aliansi, pengembara
abu-abu, perekrut Kultus dalam `docs/01-story-design.md` — diwujudkan
oleh tokoh kunci tiap alur: Pemimpin Aliansi (Ortodoks), Tuan Rubah
(Unortodoks), dan Xue (Demonic). Tidak ada tokoh penawar tambahan.

Catatan Fase 2: 6 tokoh baru di atas (Tetua Wu, Kapten Wei, Tuan Qian,
Lao Chen, Bai Gu, A Zhu) muncul di Bab 2–3. `id rel` mereka DIUSULKAN
untuk Lead — belum ada di `SCHEMA.md` §3, dan TIDAK dipakai di JSON
cerita Fase 2 (JSON hanya memakai 10 id rel lama).

## Han Jin

- **Peran:** Protagonis. Murid Sekte Pedang Awan, 17 tahun.
- **Sifat:** Keras kepala, setia pada janji, cepat belajar pedang,
  lambat percaya pada orang baru. Dendamnya panas, tapi hati nuraninya
  masih hidup.
- **Hubungan:** Murid kesayangan Guru; adik seperguruan Lian; rival
  Feng; anak buah / kawan Tuan Rubah, Mei, dan Dao; murid Xue dan
  Tetua Kultus; rival Mo.
- **Rahasia:** Pedang patah Guru yang ia bawa bukan pedang biasa —
  di gagangnya terukir cap yang sama dengan cap gudang aliansi di
  topeng para penyerang. Jin belum menyadarinya di Fase 1.
- **Penampilan:**
  - **Wajah:** Muda, 17 tahun (kanon cerita). Kulit `#F4C8A0`
    (palet `docs/04-art-style.md`). Bentuk wajah, warna mata, hidung,
    bibir: bebas AI3 — yang penting terbaca muda, keras kepala, dan
    masih berduka (prolog p2: tangannya gemetar memegang pedang).
  - **Rambut:** Sanggul + pin emas (`docs/04-art-style.md` §5).
    Panjang rambut di luar sanggul dan warna rambut: bebas AI3.
  - **Tubuh + pakaian:** Perawakan: bebas AI3 (murid gunung 17 tahun,
    terlatih pedang). Jubah biru `#3460A8` (warna Ortodoks, jangan
    diganti), kerah krem `#F5E6C8`.
  - **Senjata / benda khas:** Pedang — pedangnya sendiri patah di
    prolog p5, lalu ia membawa pedang patah Guru (gagang berukir cap
    gudang aliansi). Di portrait, pedang tidak perlu terlihat
    (bust kepala + bahu); pedang patah adalah benda cerita, bukan
    aksen portrait.
  - **Ciri pembeda:** Tidak ada bekas luka / anting / tahi lalat yang
    disebut di cerita — bebas AI3, jangan tambahkan yang mengubah
    kesan usia 17 tahunnya.
  - **Ekspresi (Fase 1, dipakai di 17 scene):** `neutral` (9) —
    wajah dasar, mendengarkan / menahan diri; `angry` (2) — marah,
    saat mengejar penyerang (prolog p5) dan saat ilmu iblis membara
    (ch1-demonic s8); `sad` (2) — duka, saat mengubur Guru (prolog
    p7) dan saat meninggalkan kultus (ending-demonic e4); `serious`
    (3) — tegang memutuskan jalan (ch1-ortodoks s12/s14,
    ch1-demonic s14); `smile` (1) — lega / kemenangan, saat
    mengangkat bukti dalang (ending-ortodoks e3).

## Guru

- **Peran:** Guru Sekte Pedang Awan. Tewas di malam pembantaian
  (prolog). Suaranya terus hidup sebagai kompas moral Jin.
- **Sifat:** Tenang, tegas, tidak pernah mengangkat suara. Mengajarkan
  pedang sebagai jalan hidup, bukan alat membunuh.
- **Hubungan:** Guru Jin dan Lian; dihormati seluruh murid gunung.
- **Rahasia:** Guru tahu sektenya sedang diincar berminggu-minggu
  sebelum malam pembantaian — dan ia memilih tidak melarikan diri,
  karena ia menunggu seseorang datang menjemput Jin.
- **Penampilan:**
  - **Wajah:** Tua (kanon: sekarat di prolog, `old` adalah penanda
    usia). Rambut + janggut putih (`docs/04-art-style.md` §5).
    Kulit `#E8B48C` (Kulit 2, untuk tokoh tua). Bentuk wajah, warna
    mata, hidung, bibir: bebas AI3 — yang penting terbaca tenang
    dan tegas tanpa mengangkat suara.
  - **Rambut:** Putih, panjang sebahu / terurai — detail gaya:
    bebas AI3. Janggut putih, panjang sedang (jangan sampai
    menutupi mulut; ia masih harus terbaca bicara di prolog p3–p4).
  - **Tubuh + pakaian:** Perawakan tua, membungkuk ringan:
    bebas AI3. Jubah cokelat (warna Guru di `docs/04-art-style.md`
    §5; jangan diganti).
  - **Senjata / benda khas:** Tidak ada — Guru tidak bertarung di
    cerita (ia sudah sekarat saat Jin menemukannya).
  - **Ciri pembeda:** Janggut putih adalah ciri utamanya. Tidak ada
    bekas luka / aksesoris lain yang disebut di cerita — bebas AI3.
  - **Ekspresi (Fase 1, dipakai di 2 scene):** `old` (2) — satu-satunya
    ekspresi Guru. `old` di sini BUKAN emosi, melainkan penanda usia
    (lihat panduan ekspresi di `docs/07-visual-bible.md`): wajah tua
    yang tenang, bukan wajah sedih atau marah.

## Lian

- **Peran:** Kakak seperguruan Jin; kini murid Aliansi Bela Diri.
  Pemandu Jin di alur Ortodoks.
- **Sifat:** Hangat, jujur, berani menegur. Keadilannya berpihak pada
  orang lemah, bukan pada aturan.
- **Hubungan:** Kakak seperguruan Jin; dihormati Feng meski sering
  berselisih dengannya; dipercaya Pemimpin Aliansi.
- **Rahasia:** Lian yang pertama kali menemukan cap gudang aliansi
  di topeng penyerang — dan ia menyembunyikannya dari Jin sampai
  Jin cukup kuat mendengarnya.
- **Penampilan:**
  - **Wajah:** Kakak seperguruan Jin — kesan usia sedikit lebih tua
    dari Jin, tapi berapa tahun lebih tua tidak disebut di cerita:
    bebas AI3. Kulit `#F4C8A0`. Bentuk wajah, warna mata, hidung,
    bibir: bebas AI3 — yang penting terbaca hangat dan jujur, bukan
    dingin atau licik.
  - **Rambut:** Panjang + jepit emas (`docs/04-art-style.md` §5).
    Warna rambut: bebas AI3. Rambut terurai panjang (bukan sanggul)
    supaya langsung beda dari Jin dan Mei.
  - **Tubuh + pakaian:** Perawakan: bebas AI3. Jubah hijau jade
    `#2E8B57` (warna Lian, jangan diganti), kerah krem `#F5E6C8`.
  - **Senjata / benda khas:** Tidak ada senjata yang disebut di
    cerita. Jepit emas di rambut adalah aksen khasnya.
  - **Ciri pembeda:** Jepit emas. Tidak ada bekas luka / anting /
    tahi lalat yang disebut di cerita — bebas AI3.
  - **Ekspresi (Fase 1, dipakai di 5 scene):** `smile` (3) — hangat,
    menyambut Jin (ch1-ortodoks s2) dan meneguhkan pilihannya
    (s9, ending-ortodoks e2); `neutral` (1) — mendengarkan;
    `serious` (1) — memperingatkan Jin soal pengkhianat orang dalam
    (ch1-ortodoks s13).

## Feng

- **Peran:** Rival Jin di aliansi. Murid berbakat yang mengukur
  semua orang dengan pedang.
- **Sifat:** Sombong di luar, tidak aman di dalam. Setia pada
  aliansi sampai titik buta.
- **Hubungan:** Rival Jin; segan pada Lian; ingin diakui Pemimpin
  Aliansi.
- **Rahasia:** Feng yang membawa topeng-topeng itu keluar dari
  gudang aliansi — karena ia diancam oleh tetua pengkhianat.
  Ia bukan dalangnya, tapi ia bagian dari jalannya.
- **Penampilan:**
  - **Wajah:** Rival Jin — kesan usia sebaya Jin, tapi tidak disebut
    di cerita: bebas AI3. Kulit `#F4C8A0`. Bentuk wajah, warna mata,
    hidung, bibir: bebas AI3 — yang penting terbaca sombong di luar
    dan tidak aman di dalam (alis cenderung terangkat / menantang,
    bukan wajah ramah).
  - **Rambut:** Gaya rambut: bebas AI3. Ikat kepala merah adalah
    aksen wajib (`docs/04-art-style.md` §5).
  - **Tubuh + pakaian:** Perawakan: bebas AI3 (murid aliansi
    berbakat, terlatih pedang). Jubah biru gelap (warna Feng, jangan
    diganti), ikat kepala merah.
  - **Senjata / benda khas:** Pedang (ia menantang Jin duel di
    ch1-ortodoks s3) — tapi di portrait bust, pedang tidak perlu
    terlihat; ikat kepala merah adalah aksen portraitnya.
  - **Ciri pembeda:** Ikat kepala merah. Tidak ada bekas luka /
    anting / tahi lalat yang disebut di cerita — bebas AI3.
  - **Ekspresi (Fase 1, dipakai di 3 scene):** `serious` (3) —
    satu-satunya ekspresi Feng: menantang (s3), mengakui Jin (s4),
    dan mengingatkan soal dendam (s10). Wajahnya tidak pernah
    tersenyum atau marah meledak di Fase 1 — tegang dan menantang.

## Pemimpin Aliansi

- **Peran:** Pemimpin Aliansi Bela Diri (Shaolin, Wudang, Emei, ...).
  Penawar jalan Ortodoks di prolog.
- **Sifat:** Berwibawa, berhitung, sulit dibaca. Keadilannya
  mengutamakan aliansi di atas individu.
- **Hubungan:** Atasan Lian dan Feng; pelindung — sekaligus penilai —
  Jin.
- **Rahasia:** Ia sudah lama mencurigai ada pengkhianat di dalam
  aliansi, tapi ia membiarkannya — karena pengkhianat itu masih
  berguna untuk menjaga keseimbangan antar sekte.
- **Penampilan:**
  - **Wajah:** Pemimpin Aliansi Bela Diri — kesan paruh baya /
    dewasa berwibawa (usia pasti tidak disebut di cerita: bebas
    AI3). Kulit `#F4C8A0`. Bentuk wajah, warna mata, hidung, bibir:
    bebas AI3 — yang penting terbaca berwibawa, berhitung, dan sulit
    dibaca (bukan wajah ramah terbuka, bukan wajah marah).
  - **Rambut:** Gaya rambut: bebas AI3. Ikat kepala emas adalah
    aksen wajib (`docs/04-art-style.md` §5). Janggut pendek
    (`docs/04-art-style.md` §5) — jangan digambar janggut panjang
    seperti Guru.
  - **Tubuh + pakaian:** Perawakan tegap pemimpin: bebas AI3.
    Jubah biru + emas (warna Pemimpin Aliansi, jangan diganti) —
    biru Ortodoks `#3460A8` dengan aksen / bingkai emas `#D4A017`.
  - **Senjata / benda khas:** Tidak ada senjata yang disebut di
    cerita. Ikat kepala emas + janggut pendek adalah aksen khasnya.
  - **Ciri pembeda:** Ikat kepala emas + janggut pendek. Tidak ada
    bekas luka / anting / tahi lalat yang disebut di cerita —
    bebas AI3.
  - **Ekspresi (Fase 1, dipakai di 3 scene):** `serious` (3) —
    satu-satunya ekspresi Pemimpin Aliansi: menawarkan jalan
    Ortodoks (prolog p9), mengambil sumpah Jin (ch1-ortodoks s6),
    dan menunjukkan cap gudang (s11). Wajahnya selalu serius dan
    berhitung — tidak pernah tersenyum di Fase 1.

## Tuan Rubah

- **Peran:** Makelar kabar dan pengembara tanpa sekte. Penawar jalan
  Unortodoks di prolog; majikan pertama Jin di kota pasar.
- **Sifat:** Licik, jenaka, tidak pernah berbohong soal harga.
  Menepati janji — selama janji itu menguntungkannya.
- **Hubungan:** Majikan sekaligus penagih hutang budi Jin; kenal
  Mei dan Dao lewat jaringan kabarnya.
- **Rahasia:** Rubah pernah menjadi murid sekte lurus, dan ia
  keluar bukan karena diusir — melainkan karena ia menolak
  bersumpah pada sesuatu yang tidak ia percayai.
- **Penampilan:**
  - **Wajah:** Makelar kabar — kesan dewasa dan licik (usia pasti
    tidak disebut di cerita: bebas AI3). Kulit `#F4C8A0`. Bentuk
    wajah, warna mata, hidung, bibir: bebas AI3 — yang penting
    terbaca jenaka dan licik, dengan senyum yang tidak pernah
    sepenuhnya jujur.
  - **Rambut:** Gaya rambut: bebas AI3. Telinga rubah oranye adalah
    aksen wajib (`docs/04-art-style.md` §5) — telinga rubah harus
    terlihat jelas di portrait (ini pembeda utamanya dari semua
    tokoh lain).
  - **Tubuh + pakaian:** Perawakan: bebas AI3 (pengembara tanpa
    sekte, luwes bukan tegap militer). Jubah ungu `#60348C`
    (warna Tuan Rubah, jangan diganti) dengan aksen oranye rubah.
  - **Senjata / benda khas:** Tidak ada senjata yang disebut di
    cerita. Kipas / gulungan kabar TIDAK disebut di cerita —
    jangan tambahkan sebagai kanon; bila AI3 mau menambahkan
    properti kecil, itu bebas AI3, bukan fakta cerita.
  - **Ciri pembeda:** Telinga rubah oranye. Tidak ada bekas luka /
    anting / tahi lalat yang disebut di cerita — bebas AI3.
  - **Ekspresi (Fase 1, dipakai di 4 scene):** `smile` (4) —
    satu-satunya ekspresi Tuan Rubah: senyum licik / jenaka saat
    menawarkan jalan (prolog p10), menjelaskan aturan kota
    (ch1-unortodoks s2), memberi pekerjaan (s4), dan menutup
    pekerjaan (s10). Ia tidak pernah tampil serius / marah di
    Fase 1 — senyumnya adalah topengnya.

## Mei

- **Peran:** Pengembara di kota pasar. Kawan Jin di alur Unortodoks.
- **Sifat:** Bebas, tajam lidahnya, setia pada kawan yang ia pilih
  sendiri. Tiga tahun mengembara tanpa menetap.
- **Hubungan:** Kawan Jin dan Dao; kenal Rubah tapi tidak pernah
  bekerja untuknya.
- **Rahasia:** Mei sedang mencari seseorang — pengembara lain yang
  menghilang setelah membawa kabar tentang pasukan bertopeng.
  Kabar itu sama dengan kabar yang dibawa Dao.
- **Penampilan:**
  - **Wajah:** Pengembara — kesan usia dewasa muda (tiga tahun
    mengembara; usia pasti tidak disebut di cerita: bebas AI3).
    Kulit `#F4C8A0`. Bentuk wajah, warna mata, hidung, bibir:
    bebas AI3 — yang penting terbaca bebas dan tajam lidahnya,
    bukan lembut penurut.
  - **Rambut:** Sanggul + pin emas (`docs/04-art-style.md` §5).
    Warna rambut: bebas AI3. Sanggulnya sama jenisnya dengan Jin
    tapi penampilannya harus tetap beda dari Jin (rambut / wajah /
    jubah teal yang membedakan).
  - **Tubuh + pakaian:** Perawakan: bebas AI3 (pengembara yang
    banyak berjalan, praktis bukan mewah). Jubah teal (warna Mei,
    jangan diganti).
  - **Senjata / benda khas:** Tidak ada senjata yang disebut di
    cerita.
  - **Ciri pembeda:** Sanggul + pin emas (sama seperti Jin — yang
    membedakan adalah jubah teal dan wajahnya). Tidak ada bekas
    luka / anting / tahi lalat yang disebut di cerita — bebas AI3.
  - **Ekspresi (Fase 1, dipakai di 5 scene):** `neutral` (3) —
    wajah dasar, menjelaskan kota pada Jin (ch1-unortodoks s3/s5)
    dan menawarkan jalan pergi bersama (ending-unortodoks e2);
    `smile` (2) — geli saat Jin melindungi orang asing ("Heh",
    s9) dan terharu soal kebebasan & kebersamaan (s13).

## Dao

- **Peran:** Target pekerjaan Rubah yang menjadi kawan Jin.
  Pembawa kabar tentang pasukan bertopeng.
- **Sifat:** Pendiam, waspada, berani mati untuk kabar yang ia bawa.
  Tidak melawan saat ditangkap — karena ia tahu kabar lebih penting
  dari nyawanya.
- **Hubungan:** Kawan Jin dan Mei; buronan pihak yang menyewa Rubah.
- **Rahasia:** Kabar yang dibawa Dao berisi nama dalang pembantaian
  Sekte Pedang Awan. Ia belum memberikannya pada Jin di Fase 1 —
  ia menunggu Jin membuktikan dirinya pantas membacanya.
- **Penampilan:**
  - **Wajah:** Pendiam dan waspada (kanon sifat). Kesan usia:
    bebas AI3 (pemuda, sebaya / sedikit lebih tua dari Jin — tidak
    disebut di cerita). Kulit `#F4C8A0`. Bentuk wajah, warna mata,
    hidung, bibir: bebas AI3 — yang penting terbaca waspada dan
    berani mati untuk kabar yang ia bawa, bukan wajah penjahat.
  - **Rambut:** Gaya dan warna rambut: bebas AI3 (tidak disebut di
    cerita; jangan samakan dengan rambut spike Mo atau sanggul Jin).
  - **Tubuh + pakaian:** Perawakan: bebas AI3. Jubah abu gelap
    (warna Dao, jangan diganti).
  - **Senjata / benda khas:** Tidak ada senjata yang disebut di
    cerita. Kabar yang ia bawa adalah "bendanya" — berupa gulungan /
    surat, tapi bentuk fisiknya tidak digambarkan di cerita:
    bebas AI3, jangan jadikan properti wajib di portrait.
  - **Ciri pembeda:** Bekas luka di pipi (`docs/04-art-style.md`
    §5) — wajib terlihat. Tidak ada anting / tahi lalat / topeng
    yang disebut di cerita — bebas AI3.
  - **Ekspresi (Fase 1, dipakai di 3 scene):** `serious` (3) —
    satu-satunya ekspresi Dao: waspada saat ditangkap
    (ch1-unortodoks s7), bicara soal harga kabar (s12), dan
    berpamitan soal nama dalang (ending-unortodoks e3). Wajahnya
    tidak pernah tersenyum / marah di Fase 1.

## Xue

- **Peran:** Nona Muda Kultus Iblis. Penawar jalan Demonic di prolog;
  pemandu Jin di kultus.
- **Sifat:** Dingin di luar, jujur di dalam. Tidak pernah berpura-pura
  baik — justru karena itu ia bisa dipercaya.
- **Hubungan:** Yang membawa Jin ke kultus; kawan sekaligus pengawas
  Jin; segan pada Tetua Kultus, rival diam-diam Mo.
- **Rahasia:** Xue membenci ilmu iblis yang ia kuasai — ilmu itu
  memakan ibunya. Ia membawa Jin ke kultus bukan untuk memperkuat
  kultus, melainkan untuk mencari seseorang yang sanggup
  menghancurkannya dari dalam.
- **Penampilan:**
  - **Wajah:** Nona Muda Kultus — kesan usia muda, sebaya Jin
    (tidak disebut di cerita: bebas AI3). Mata merah (kanon,
    `docs/04-art-style.md` §5). Kulit `#E8B48C` (Kulit 2, untuk
    tokoh demonic). Bentuk wajah, hidung, bibir: bebas AI3 — yang
    penting terbaca dingin di luar dan jujur di dalam, bukan wajah
    menggoda atau wajah kejam.
  - **Rambut:** Putih, panjang (`docs/04-art-style.md` §5).
    Gaya rambut panjang terurai — detail ikatan / hiasan rambut:
    bebas AI3, jangan samakan dengan rambut panjang Lian (Lian
    jade + jepit emas; Xue hitam/merah + rambut putih).
  - **Tubuh + pakaian:** Perawakan: bebas AI3. Jubah hitam/merah
    (warna Xue, jangan diganti) — hitam dominan dengan aksen merah
    crimson `#8C1428`.
  - **Senjata / benda khas:** Ilmu iblis adalah "senjatanya" —
    bukan benda fisik. Tidak ada senjata / kipas / perhiasan yang
    disebut di cerita — bebas AI3, jangan tambahkan sebagai kanon.
  - **Ciri pembeda:** Rambut putih panjang + mata merah. Tidak ada
    bekas luka / anting / tahi lalat yang disebut di cerita —
    bebas AI3.
  - **Ekspresi (Fase 1, dipakai di 6 scene):** `neutral` (2) —
    wajah dasar yang dingin, saat menawarkan jalan (prolog p11)
    dan menjelaskan kultus (ch1-demonic s2); `smile` (2) — senyum
    tipis, saat memuji Jin ("Pintar", s5) dan menghormatinya
    ("Aku... menghormati itu", s10) — senyumnya tipis dan singkat,
    bukan senyum lebar seperti Lian/Mei; `sad` (2) — khawatir soal
    urat hitam di tangan Jin (s13) dan memohon pada Jin ("Jin,
    jangan", ending-demonic e2).

## Mo

- **Peran:** Rival Jin sesama murid Kultus Iblis.
- **Sifat:** Pemarah, ambisius, percaya kekuatan adalah satu-satunya
  kebenaran. Amarahnya yang memegang pedang, bukan dirinya.
- **Hubungan:** Rival Jin; iri pada perhatian Xue terhadap Jin;
  ingin diakui Tetua Kultus.
- **Rahasia:** Mo sudah lama merasakan ilmu iblis memakan
  ingatannya — ia lupa wajah adiknya sendiri. Ia menutupinya
  dengan amarah, karena mengakui itu berarti mengakui ia kalah.
- **Penampilan:**
  - **Wajah:** Rival Jin di kultus — kesan usia sebaya Jin (tidak
    disebut di cerita: bebas AI3). Mata merah (kanon,
    `docs/04-art-style.md` §5). Kulit `#E8B48C` (Kulit 2, untuk
    tokoh demonic). Bentuk wajah, hidung, bibir: bebas AI3 — yang
    penting terbaca pemarah dan ambisius, dengan amarah yang
    memegang pedang, bukan dirinya.
  - **Rambut:** Spike (`docs/04-art-style.md` §5) — rambut tegak
    tajam, pembeda utama dari Jin (sanggul) dan Xue (panjang
    terurai). Warna rambut: bebas AI3 (disarankan gelap, selaras
    jubah hitam — warna rambut bukan kanon, jangan jadikan patokan
    cerita).
  - **Tubuh + pakaian:** Perawakan: bebas AI3 (murid kultus yang
    kuat, tegap). Jubah hitam (warna Mo, jangan diganti).
  - **Senjata / benda khas:** Pedang (ia rival pedang Jin) — tapi
    di portrait bust, pedang tidak perlu terlihat; rambut spike +
    mata merah adalah aksen portraitnya.
  - **Ciri pembeda:** Rambut spike + mata merah. Tidak ada bekas
    luka / anting / tahi lalat yang disebut di cerita — bebas AI3.
  - **Ekspresi (Fase 1, dipakai di 4 scene):** `angry` (4) —
    satu-satunya ekspresi Mo: menantang Jin (ch1-demonic s3),
    mengakui Jin (s4), memuji ilmu iblis (s9), dan mengusir Jin
    dari kultus (ending-demonic e3). Wajahnya selalu marah — tidak
    pernah tersenyum, sedih, atau tenang di Fase 1.

## Tetua Kultus

- **Peran:** Tetua Kultus Iblis. Pemberi ilmu iblis dan pemberi
  ujian pada Jin.
- **Sifat:** Tenang, sabar, tanpa belas kasih. Setiap kata-katanya
  adalah ujian — dan setiap ujian ada harganya.
- **Hubungan:** Guru Jin dan Mo di kultus; atasan Xue.
- **Rahasia:** Tetua tahu siapa dalang pembantaian Sekte Pedang
  Awan — dan ia membiarkannya terjadi, karena sekte yang hancur
  melahirkan murid-murid baru untuk kultus, seperti Jin.
- **Penampilan:**
  - **Wajah:** Tetua Kultus — kesan tua dan tanpa belas kasih
    (usia pasti tidak disebut di cerita: bebas AI3, tapi wajahnya
    harus terbaca lebih tua dari Xue dan Mo). Kulit `#E8B48C`
    (Kulit 2). Bentuk wajah, warna mata, hidung, bibir: bebas
    AI3 — yang penting terbaca tenang, sabar, dan menguji (setiap
    kata-katanya adalah ujian). Wajahnya sebagian tertutup tudung
    (lihat bawah) — mata harus tetap terbaca dari balik tudung.
  - **Rambut:** Tidak terlihat — tertutup tudung
    (`docs/04-art-style.md` §5). Warna / gaya rambut di balik
    tudung: bebas AI3, tidak perlu digambar.
  - **Tubuh + pakaian:** Perawakan tua, tegak meski tua: bebas
    AI3. Jubah ungu gelap (warna Tetua Kultus, jangan diganti)
    + tudung ungu gelap.
  - **Senjata / benda khas:** Tidak ada senjata yang disebut di
    cerita. Tudung adalah aksen khasnya.
  - **Ciri pembeda:** Tudung ungu gelap. Tidak ada bekas luka /
    anting / tahi lalat yang disebut di cerita — bebas AI3.
  - **Ekspresi (Fase 1, dipakai di 2 scene):** `serious` (2) —
    satu-satunya ekspresi Tetua Kultus: menawarkan ilmu iblis
    (ch1-demonic s6) dan memberi ujian membunuh tawanan (s11).
    Wajahnya selalu serius dan tanpa belas kasih — tidak pernah
    tersenyum / marah / sedih di Fase 1.

## Tetua Wu

`id rel` yang diusulkan: `tetua_wu` (untuk Lead — JANGAN dipakai di JSON cerita).

- **Peran:** Tetua Aliansi Bela Diri; antagonis alur Ortodoks.
  Tetua pengkhianat yang menjual lokasi Sekte Pedang Awan ke pasukan
  bertopeng.
- **Sifat:** Tenang, rapi, berhitung. Tidak pernah mengangkat suara —
  ancamannya selalu dibungkus sopan santun. Percaya keseimbangan
  kekuasaan antar sekte lebih penting daripada satu sekte.
- **Hubungan:** Atasan Feng (yang ia ancam); rekan para tetua aliansi;
  musuh Jin dan Lian; diawasi Kapten Wei.
- **Rahasia:** Ia menjual sekte demi rahasia ilmu pedang Sekte Pedang
  Awan + kedudukannya di aliansi. Ia juga yang memerintahkan
  agen-agen bertopeng membakar bukti dan membungkam saksi.
- **Penampilan:**
  - **Wajah:** Tua, tetua aliansi yang dihormati empat puluh tahun
    (usia pasti: bebas AI3). Kulit `#E8B48C` (Kulit 2, untuk tokoh
    tua). Bentuk wajah, warna mata, hidung, bibir: bebas AI3 — yang
    penting terbaca tenang, rapi, dan sulit dibaca; senyumnya tidak
    pernah sampai ke mata.
  - **Rambut:** Putih, disanggul rapi seperti tetua aliansi — detail
    gaya: bebas AI3. Janggut putih pendek, terawat (jangan digambar
    janggut panjang seperti Guru).
  - **Tubuh + pakaian:** Perawakan tegak meski tua: bebas AI3.
    Jubah tetua aliansi — warna: bebas AI3 (disarankan biru gelap +
    aksen emas, selaras aula aliansi; warna jubah bukan kanon,
    jangan jadikan patokan cerita).
  - **Senjata / benda khas:** Segel tetua (cap segelnya adalah bukti
    kejahatannya) — benda kecil, bukan senjata. Tidak ada pedang
    yang disebut di cerita.
  - **Ciri pembeda:** Segel tetua + senyum yang tidak sampai ke
    mata. Tidak ada bekas luka / anting / tahi lalat yang disebut
    di cerita — bebas AI3.
  - **Ekspresi:** Belum ada portrait di Fase 2 (AI3 belum menggambar;
    di JSON tokoh baru selalu `portrait: ""`). Ekspresi yang
    dibutuhkan: `serious` (utama — tenang berhitung saat sidang),
    `neutral` (wajah dasarnya yang sopan). Jangan gambar `angry`
    meledak — Wu tidak pernah kehilangan kendali di depan umum.

## Kapten Wei

`id rel` yang diusulkan: `kapten_wei` (untuk Lead — JANGAN dipakai di JSON cerita).

- **Peran:** Kapten penjaga Aliansi Bela Diri; sekutu Jin yang jujur.
  Membantu Jin menyelidiki gudang + arsip; menjadi saksi di sidang
  Bab 3.
- **Sifat:** Jujur, tegak, tidak banyak bicara. Setia pada tugasnya,
  bukan pada orang. Ia diam selama ini karena tidak tahu siapa yang
  harus dipercaya — begitu ia percaya Jin, ia tidak goyah lagi.
- **Hubungan:** Bawahan Pemimpin Aliansi; sekutu Jin dan Lian;
  pengawas gudang; orang yang menangkap agen bertopeng di hutan.
- **Rahasia:** Ia melihat sendiri orang-orang bertopeng keluar dari
  gudang lewat pintu belakang pada malam pengiriman topeng — dan ia
  menyimpan rahasia itu karena takut melapor pada orang yang salah.
- **Penampilan:**
  - **Wajah:** Kapten penjaga — kesan dewasa muda, tegak dan waspada
    (usia pasti: bebas AI3). Kulit `#F4C8A0`. Bentuk wajah, warna
    mata, hidung, bibir: bebas AI3 — yang penting terbaca jujur dan
    tegak, bukan licik atau sombong.
  - **Rambut:** Pendek, rapi seperti prajurit penjaga — detail gaya
    dan warna: bebas AI3 (jangan samakan dengan sanggul Jin atau
    rambut spike Mo).
  - **Tubuh + pakaian:** Perawakan tegap prajurit: bebas AI3.
    Jubah penjaga aliansi biru + zirah ringan — warna dan bentuk
    zirah: bebas AI3 (disarankan biru Ortodoks `#3460A8` dengan
    aksen perak; bukan kanon).
  - **Senjata / benda khas:** Tidak ada senjata spesifik yang disebut
    di cerita: bebas AI3. Di portrait bust, senjata tidak perlu
    terlihat.
  - **Ciri pembeda:** Lencana kapten penjaga — bentuknya: bebas AI3.
    Tidak ada bekas luka / anting / tahi lalat yang disebut di
    cerita — bebas AI3.
  - **Ekspresi:** Belum ada portrait di Fase 2 (AI3 belum menggambar;
    di JSON tokoh baru selalu `portrait: ""`). Ekspresi yang
    dibutuhkan: `serious` (utama — bersaksi dan berjaga), `neutral`
    (wajah dasarnya).

## Tuan Qian

`id rel` yang diusulkan: `tuan_qian` (untuk Lead — JANGAN dipakai di JSON cerita).

- **Peran:** Saudagar besar kota pasar, pendana pasukan bertopeng.
  Antagonis alur Unortodoks. Pemberi pekerjaan Jin di Bab 2,
  yang dibongkar Jin di lelang pasar gelap Bab 3.
- **Sifat:** Sopan, sabar, tidak pernah meninggikan suara.
  Menghitung segala sesuatu dengan perak — termasuk nyawa. Tidak
  pernah mengotori tangannya sendiri; ia selalu membayar orang
  lain untuk melakukannya.
- **Hubungan:** Majikan para pembunuh bertopeng (lewat perantara);
  klien besar Tuan Rubah; musuh Jin, Mei, dan Dao. Lao Chen
  mengenal namanya dari kabar, bukan secara pribadi.
- **Rahasia:** Ia membayar pembantaian Sekte Pedang Awan karena
  sekte itu menghalangi jalan dagang gunungnya — bukan dendam,
  bukan ilmu sesat, hanya uang. Ia menyimpan buku pembayaran
  sebagai jaminan atas para pembunuhnya.
- **Penampilan:**
  - **Wajah:** Saudagar paruh baya yang terawat (usia pasti:
    bebas AI3). Kulit `#F4C8A0`. Bentuk wajah, warna mata, hidung,
    bibir: bebas AI3 — yang penting terbaca sopan dan menghitung,
    senyum saudagar yang tidak pernah mencapai mata.
  - **Rambut:** Rapi, disanggul / ditata licin (bebas AI3 — jangan
    samakan dengan sanggul murid Jin; ini sanggul saudagar kaya).
  - **Tubuh + pakaian:** Perawakan makmur, tegap: bebas AI3.
    Jubah sutra gelap dengan sulaman emas (warna: bebas AI3 —
    JANGAN biru Ortodoks, JANGAN ungu kultus; hitam / abu gelap
    dengan emas `#D4A017` disarankan, bukan kanon).
  - **Senjata / benda khas:** Tidak ada senjata. Benda khasnya:
    buku pembayaran bersampul hitam dan kantong perak — properti
    cerita, bukan aksen portrait.
  - **Ciri pembeda:** Cincin dagang emas di jari (bebas AI3).
    Jangan tambahkan bekas luka — tangannya tidak pernah kotor.
  - **Ekspresi (diusulkan untuk AI3, belum ada portrait Fase 2):**
    `serious` — menawar dengan tenang; `smile` — senyum saudagar
    saat menutup kesepakatan. Portrait di JSON Fase 2: `""`
    (belum digambar).

## Lao Chen

`id rel` yang diusulkan: `lao_chen` (untuk Lead — JANGAN dipakai di JSON cerita).

- **Peran:** Pemilik kedai teh tua di ujung kota pasar. Informan
  kota; penengah yang hatinya di kota. Memberi Jin petunjuk +
  tempat bersembunyi, dan mengatur jalan masuk ke lelang pasar
  gelap.
- **Sifat:** Tenang, sabar, pelit bicara. Tahu semua kabar, tapi
  hanya memberi yang pantas dibayar — dengan perak, atau dengan
  kejujuran.
- **Hubungan:** Kenal semua orang di kota (Rubah, Mei, Dao; Qian
  hanya lewat kabar). Memberi Jin petunjuk dan tempat
  bersembunyi. Tidak memihak siapa pun kecuali kota itu sendiri.
- **Rahasia:** Ia menyimpan catatan tentang setiap orang yang
  pernah duduk di kedainya — termasuk pengembara yang menghilang
  (yang dicari Mei). Ia menunggu seseorang yang pantas membaca
  catatan itu.
- **Penampilan:**
  - **Wajah:** Tua, keriput halus (usia pasti: bebas AI3, tapi
    harus terbaca lebih tua dari Rubah). Kulit `#E8B48C` (Kulit 2,
    tokoh tua). Bentuk wajah, warna mata, hidung, bibir:
    bebas AI3 — yang penting terbaca tenang dan tahu segalanya.
  - **Rambut:** Putih, pendek / diikat sederhana (bebas AI3).
    Janggut putih pendek (bebas AI3 — jangan samakan dengan
    janggut panjang Guru).
  - **Tubuh + pakaian:** Perawakan tua, sedikit membungkuk:
    bebas AI3. Jubah sederhana warna teh / cokelat kusam
    (bebas AI3 — jangan warna alur mana pun; ia netral).
  - **Senjata / benda khas:** Teko teh dan cangkir — properti
    kedai, bukan senjata. Tidak ada senjata yang disebut di
    cerita.
  - **Ciri pembeda:** Celemek kedai teh (bebas AI3). Tidak ada
    bekas luka / anting yang disebut di cerita — bebas AI3.
  - **Ekspresi (diusulkan untuk AI3, belum ada portrait Fase 2):**
    `neutral` — menyeduh teh sambil mendengarkan; `smile` —
    senyum tipis saat kabar yang ia beri terbukti benar.
    Portrait di JSON Fase 2: `""` (belum digambar).

## Bai Gu

`id rel` yang diusulkan: `bai_gu` (untuk Lead — JANGAN dipakai di JSON cerita).

- **Peran:** Murid senior Kultus Iblis, tangan kanan Tetua Kultus,
  pengawas Jin di Bab 2–3.
- **Sifat:** Dingin, teliti, setia pada Tetua sampai buta. Iri pada
  Xue — ia yang seharusnya menjadi murid kesayangan, tapi Xue yang
  dipilih untuk membawa Jin. Tidak pernah meninggikan suara;
  ancamannya selalu berbisik.
- **Hubungan:** Tangan kanan Tetua Kultus; pengawas — sekaligus
  penjaga — Jin; iri pada Xue; memandang rendah Mo (terlalu
  emosional) dan A Zhu (hanya pelayan).
- **Rahasia:** Bai Gu tahu Xue merencanakan penghancuran altar —
  dan ia membiarkannya berjalan, karena ia ingin Xue tertangkap
  basah dan disingkirkan, supaya tempatnya sebagai murid
  kesayangan kembali padanya.
- **Penampilan:**
  - **Wajah:** Dingin dan mengawasi — kesan usia dewasa muda,
    lebih tua dari Jin dan Mo (tidak disebut di cerita: bebas
    AI3). Bentuk wajah, warna mata, hidung, bibir: bebas AI3 —
    yang penting terbaca seperti orang yang selalu mencatat
    kesalahan orang lain.
  - **Rambut:** Gaya dan warna rambut: bebas AI3 (jangan samakan
    dengan rambut spike Mo atau rambut putih Xue).
  - **Tubuh + pakaian:** Perawakan tegap murid senior: bebas AI3.
    Jubah hitam kultus (warna kultus, jangan diganti).
  - **Senjata / benda khas:** Pedang kultus — tidak disebut di
    cerita, bebas AI3.
  - **Ciri pembeda:** Namanya berarti "tulang putih" — apakah ia
    memakai ornamen tulang atau tidak, bebas AI3. Tidak ada bekas
    luka / anting / tahi lalat yang disebut di cerita — bebas AI3.
  - **Ekspresi:** Belum ada portrait (AI3 belum menggambar) —
    bebas AI3; yang penting terbaca dingin dan mengawasi, bukan
    marah meledak seperti Mo.

## A Zhu

`id rel` yang diusulkan: `a_zhu` (untuk Lead — JANGAN dipakai di JSON cerita).

- **Peran:** Pelayan muda kultus, korban ilmu iblis — ingatannya
  dimakan sedikit demi sedikit.
  Menunjukkan harga ilmu iblis dari sisi korban; membantu Jin
  diam-diam.
- **Sifat:** Lembut, penakut, tapi berani saat sudah memutuskan.
  Ia sering lupa nama orang yang baru ia temui, tapi tidak pernah
  lupa kebaikan yang ia terima.
- **Hubungan:** Pelayan di kultus; dibantu Jin diam-diam; bagi
  Tetua ia hanya perabot; Xue memperhatikannya — gadis ini adalah
  gambaran nasib semua korban ilmu iblis.
- **Rahasia:** A Zhu masih menyimpan satu kenangan yang belum
  dimakan ilmu: wajah ibunya. Ia takut kenangan itu yang
  berikutnya diambil — karena itu ia membantu Jin diam-diam,
  berharap Jin menghancurkan altar sebelum gilirannya tiba.
- **Penampilan:**
  - **Wajah:** Muda, pucat — korban ilmu iblis (kanon: ingatannya
    dimakan). Tatapannya sering kosong dan bingung. Bentuk wajah,
    warna mata, hidung, bibir: bebas AI3 — yang penting terbaca
    rapuh, bukan licik atau jahat.
  - **Rambut:** Gaya dan warna rambut: bebas AI3.
  - **Tubuh + pakaian:** Perawakan kecil dan kurus (korban ilmu
    iblis): bebas AI3. Jubah pelayan kultus yang sederhana, warna
    gelap — detail bebas AI3.
  - **Senjata / benda khas:** Tidak ada.
  - **Ciri pembeda:** Tatapan kosong saat lupa; ia sering
    menggenggam sesuatu — mangkuk obat, kain — seperti jangkar
    ingatan. Detail ini bebas AI3, bukan kanon cerita.
  - **Ekspresi:** Belum ada portrait (AI3 belum menggambar) —
    bebas AI3; yang penting terbaca takut dan bingung, bukan
    berani menantang.
