# Murim Pixel Story — Desain Cerita

Game cerita Murim (Godot 4, portrait, pixel art). **Beda dengan
Murim-WorldBox** (sandbox simulasi): di sini satu tokoh, satu cerita
bercabang, 3 alur dengan ending berbeda-beda.

Format data cerita (kontrak resmi): **`SCHEMA.md`** — JSON di
`assets/story/`, satu file per bab. Dokumen ini berisi desain ceritanya;
`SCHEMA.md` berisi aturan teknisnya.

## Premis

**Han Jin**, 17 tahun, murid Sekte Pedang Awan (sekte gunung kecil).
Suatu malam sektenya dibakar dan Gurunya dibunuh oleh pasukan bertopeng.
Jin selamat — dan harus memilih jalan hidupnya. Misteri "siapa dalang
pembantaian" adalah benang merahnya: tiap alur mengungkap kebenaran
yang berbeda.

## Prolog (sama untuk semua alur)

Malam pembantaian → Guru sekarat memberi pesan terakhir → Jin bertemu
3 orang yang masing-masing menawarkan satu jalan:

- Utusan Aliansi (jalan **Ortodoks**): keadilan lewat aliansi sekte lurus.
- Pengembara abu-abu (jalan **Unortodoks**): bertahan hidup, bebas,
  tanpa sekte.
- Perekrut Kultus Iblis (jalan **Demonic**): kekuatan dan balas dendam
  lewat ilmu iblis.

Pilihan di akhir prolog = pilih alur. Setelah itu cerita bercabang penuh.

## Alur 1 — Ortodoks

Masuk Aliansi Bela Diri (Shaolin, Wudang, Emei, ...). Keadilan,
kehormatan, tugas sekte. Konflik inti: keadilan vs belas kasih — dan
ternyata dalang pembantaian bersembunyi DI DALAM aliansi.

Tokoh kunci: Pemimpin Aliansi, Kakak seperguruan (Lian), Rival (Feng).

Ending (3):
1. **Pemimpin Aliansi** (terbaik): bongkar dalang, satukan dunia lurus.
2. **Pendekar Keadilan** (pahit-manis): keadilan tercapai, tapi dengan
   harga besar — mengembara sebagai pendekar tanpa sekte.
3. **Gugur** (buruk): gugur bertarung, atau menjadi persis yang ia lawan.

## Alur 2 — Unortodoks

Dunia abu-abu: tentara bayaran, makelar informasi, tanpa sekte.
Konflik inti: kebebasan vs keterikatan — setiap pekerjaan ada harga
morilnya.

Tokoh kunci: Makelar (Tuan Rubah), Pengembara (Mei), Target yang jadi
kawan (Dao).

Ending (3):
1. **Raja Dunia Bawah** (terbaik): bangun jaringan/kekuasaan sendiri,
   tak tersentuh.
2. **Pengembara Bebas** (pahit-manis): bebas, tapi sendirian.
3. **Dikhianati** (buruk): dikhianati orang yang paling dipercaya,
   kehilangan segalanya.

## Alur 3 — Demonic

Masuk Kultus Iblis, ilmu iblis, jalan kekuasaan. Konflik inti: kekuatan
vs kemanusiaan — ilmu iblis memakan pemakainya.

Tokoh kunci: Nona Muda Kultus (Xue), Rival sesama murid (Mo), Tetua
Kultus.

Ending (3):
1. **Heavenly Demon** (terbaik): kuasai ilmu iblis, pimpin dunia iblis.
2. **Hancur** (buruk): dimakan ilmu iblis, kehilangan diri sendiri.
3. **Pengkhianat** (pahit-manis): berbalik melawan kultus — tak satu pun
   dunia menerimanya, tapi kemanusiaannya selamat.

## Sistem — Karma / Alignment

- **Karma** −100 (kejam/egois) s.d. +100 (welas asih/baik). Mulai 0.
- **Alignment** −100 (Demonic) s.d. +100 (Righteous). Mulai 0.
  Pilih alur memberi bias awal: Ortodoks +10, Unortodoks 0, Demonic −10.
- **Flag pilihan**: flag bernama (mis. `bersumpah`, `dendam`,
  `ampuni_musuh`, `terima_ilmu_iblis`) — daftar lengkap di `SCHEMA.md` §3.
- **Hubungan**: tiap tokoh kunci punya skor hubungan (−100..+100) —
  membuka/menutup adegan dan ending.
- **Kultivasi**: realm tokoh naik lewat latihan + peristiwa (1–8,
  sama seperti Murim-WorldBox).
- **Ending**: ditentukan alur + rentang alignment + ambang karma + flag
  kunci + hubungan. Engine menegakkan syarat ending (fallback per alur
  bila syarat tak terpenuhi — lihat `SCHEMA.md` §4). Layar ending
  menampilkan judul, teks penutup, dan daftar ending yang sudah dibuka
  (galeri ending).

## Bab 2–3 (Fase 2)

Bab 2–3 melanjutkan tiap alur dari akhir Bab 1 (s14). Akhir Bab 1 kini
mengarah ke Bab 2 (`ch2-<alur>:s1`); akhir Bab 2 ke Bab 3; akhir Bab 3
ke file ending alur itu. Jin berubah di tiap bab: balas dendam (Bab 1)
→ mengungkap kebenaran (Bab 2) → melindungi orang yang ia sayangi
dan memilih jalan akhirnya (Bab 3).

### Kebenaran dalang — tiga sisi satu skema

Tiap alur mengungkap sisi berbeda dari dalang yang sama (hukum desain
tetap berlaku — kebenaran berbeda tiap alur). Gambaran lengkapnya
hanya terlihat bila ketiga alur dimainkan: **Tetua Wu** (tetua
pengkhianat aliansi) memerintahkan pembantaian demi rahasia ilmu
pedang + kedudukan; **Tuan Qian** (saudagar kota) membayar pasukan
bertopeng demi jalur dagang gunung; **Tetua Kultus** membiarkannya
terjadi karena sekte yang hancur melahirkan murid baru untuk kultus.
Satu skema, tiga wajah — tiap alur hanya melihat wajahnya sendiri.

### Alur 1 — Ortodoks, Bab 2: "Bayang di Balik Aula"

Jin tetap di aliansi dan menyelidiki bukti kedua (catatan gudang +
segel Tetua Wu) bersama Lian. **Kapten Wei** (kapten penjaga, sekutu
baru) membantunya masuk arsip + gudang; **Tetua Wu** (antagonis)
mengancam lewat Feng dan agen bertopeng. Lian menemukan bukti kedua
dan menyatakan tidak takut lagi. Jin menerobos batas ilmu pedangnya
di lapangan latihan fajar. Bab 2 berakhir dengan keputusan meminta
sidang di hadapan seluruh aliansi.

### Alur 1 — Ortodoks, Bab 3: "Sidang di Aula Aliansi"

Sidang di aula: Jin membuka bukti, Kapten Wei bersaksi, Feng mengaku
dipaksa Wu, dan **Lian membuat keputusan besarnya** — bersaksi meski
taruhannya nyawa. Wu mengaku menjual sekte demi rahasia ilmu pedang +
kedudukan. Jin menentukan hukuman Wu (hukum / ampuni / bunuh) dan
menerima tawaran kursi kepemimpinan — atau menolaknya. Pilihan akhir
mengarah ke file ending.

### Alur 2 — Unortodoks, Bab 2: "Harga Kabar"

Jin bekerja untuk Rubah di kota; **Lao Chen** (pemilik kedai teh,
informan baru) memberi petunjuk dan tempat bersembunyi. Mei menemukan
jejak pengembara yang menghilang; Dao menyerahkan kabar tentang
pasukan bertopeng. **Tuan Qian** (antagonis) terasa lewat anak buahnya
yang membeli topeng dan lewat lelang pasar gelap. Jin belajar pedang
di bawah bulan dan memilih harga apa yang sanggup ia bayar. Bab 2
berakhir di depan lelang pasar gelap.

### Alur 2 — Unortodoks, Bab 3: "Lelang Pasar Gelap"

Lelang pasar gelap: Dao menyerahkan kabar — nama yang tertulis adalah
Tuan Qian, si pembayar pasukan bertopeng. **Mei membuat keputusan
besarnya** — tinggal bersama Jin atas pilihannya sendiri, bukan karena
Jin yang memutuskan untuknya. Jin membongkar pembayaran Qian di depan
seluruh pasar gelap dan memilih: mengambil alih jaringan Qian, atau
menghancurkannya. Pilihan akhir mengarah ke file ending.

### Alur 3 — Demonic, Bab 2: "Gua Latihan Kultus"

Jin berlatih di kultus; urat hitam di tangannya naik. **Bai Gu**
(murid senior, tangan kanan Tetua) mengawasi dan mengujinya;
**A Zhu** (pelayan muda, korban ilmu iblis) menunjukkan harga ilmu
itu dari sisi korban. Xue memperingatkan Jin soal urat hitam dan
menceritakan ibunya yang dimakan ilmu. Mo menantang duel; Tetua
memberi ujian. Jin memilih di tiap latihan: menerima ilmu iblis, atau
menahan diri. Bab 2 berakhir di depan Altar Iblis.

### Alur 3 — Demonic, Bab 3: "Altar Iblis"

Malam ritual altar: Tetua mengaku tahu siapa dalang dan membiarkannya
— nama yang terungkap adalah **Tetua Wu**. **Xue membuat keputusan
besarnya** — menghancurkan altar meski harus melawan Tetua dan
kehilangan tempatnya di kultus. Jin menghadapi cermin dirinya sendiri:
naik sebagai Heavenly Demon, atau berbalik melawan kultus. Pilihan
akhir mengarah ke file ending.

## Fase 1 (slice playable)

- Engine (Lead/Ember): dialog + pilihan + Karma/Alignment + save/load
  JSON + layar pilih alur + layar ending + menu utama.
- Konten (AI2 Narrative): prolog + Bab 1 tiap alur + 1 ending per alur
  (Ortodoks: Pendekar Keadilan; Unortodoks: Pengembara Bebas;
  Demonic: Pengkhianat).
- Aset (AI3 Asset): background + potret tokoh + UI prolog/Bab 1.
- Fase 2: 2 ending tersisa per alur (total 9) + Bab 2–3 tiap alur.
