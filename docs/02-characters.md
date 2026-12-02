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

Catatan: tiga penawar jalan di prolog — utusan Aliansi, pengembara
abu-abu, perekrut Kultus dalam `docs/01-story-design.md` — diwujudkan
oleh tokoh kunci tiap alur: Pemimpin Aliansi (Ortodoks), Tuan Rubah
(Unortodoks), dan Xue (Demonic). Tidak ada tokoh penawar tambahan.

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

## Guru

- **Peran:** Guru Sekte Pedang Awan. Tewas di malam pembantaian
  (prolog). Suaranya terus hidup sebagai kompas moral Jin.
- **Sifat:** Tenang, tegas, tidak pernah mengangkat suara. Mengajarkan
  pedang sebagai jalan hidup, bukan alat membunuh.
- **Hubungan:** Guru Jin dan Lian; dihormati seluruh murid gunung.
- **Rahasia:** Guru tahu sektenya sedang diincar berminggu-minggu
  sebelum malam pembantaian — dan ia memilih tidak melarikan diri,
  karena ia menunggu seseorang datang menjemput Jin.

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

## Mei

- **Peran:** Pengembara di kota pasar. Kawan Jin di alur Unortodoks.
- **Sifat:** Bebas, tajam lidahnya, setia pada kawan yang ia pilih
  sendiri. Tiga tahun mengembara tanpa menetap.
- **Hubungan:** Kawan Jin dan Dao; kenal Rubah tapi tidak pernah
  bekerja untuknya.
- **Rahasia:** Mei sedang mencari seseorang — pengembara lain yang
  menghilang setelah membawa kabar tentang pasukan bertopeng.
  Kabar itu sama dengan kabar yang dibawa Dao.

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

## Mo

- **Peran:** Rival Jin sesama murid Kultus Iblis.
- **Sifat:** Pemarah, ambisius, percaya kekuatan adalah satu-satunya
  kebenaran. Amarahnya yang memegang pedang, bukan dirinya.
- **Hubungan:** Rival Jin; iri pada perhatian Xue terhadap Jin;
  ingin diakui Tetua Kultus.
- **Rahasia:** Mo sudah lama merasakan ilmu iblis memakan
  ingatannya — ia lupa wajah adiknya sendiri. Ia menutupinya
  dengan amarah, karena mengakui itu berarti mengakui ia kalah.

## Tetua Kultus

- **Peran:** Tetua Kultus Iblis. Pemberi ilmu iblis dan pemberi
  ujian pada Jin.
- **Sifat:** Tenang, sabar, tanpa belas kasih. Setiap kata-katanya
  adalah ujian — dan setiap ujian ada harganya.
- **Hubungan:** Guru Jin dan Mo di kultus; atasan Xue.
- **Rahasia:** Tetua tahu siapa dalang pembantaian Sekte Pedang
  Awan — dan ia membiarkannya terjadi, karena sekte yang hancur
  melahirkan murid-murid baru untuk kultus, seperti Jin.
