# Outline 9 Ending — Murim Pixel Story

Tiap alur punya 3 ending (total 9). Ending ditentukan oleh: alur +
rentang alignment + ambang karma + flag kunci + hubungan tokoh
(`SCHEMA.md` §4). Bila syarat ending yang dituju TIDAK terpenuhi saat
scene ending tercapai, engine memakai ending **fallback** alur itu:

| Alur | Fallback |
|---|---|
| Ortodoks | `gugur` |
| Unortodoks | `dikhianati` |
| Demonic | `hancur` |

`path` + `id` + `title` di bawah ini HARUS cocok dengan objek
`ending` di JSON cerita. 3 ending Fase 1 sudah lengkap di
`assets/story/ending-*.json`; 6 ending Fase 2 cukup outline di sini
dan akan ditulis lengkap di Fase 2 (Bab 2–3 tiap alur).

## Alur Ortodoks

### 1. Pemimpin Aliansi — terbaik (Fase 2)

- **path / id:** `ortodoks` / `pemimpin_aliansi`
- **Nada:** Kemenangan penuh. Jin membongkar dalang, menyatukan
  dunia lurus, dan diangkat menjadi pemimpin aliansi.
- **Syarat:** alignment 40 s.d. 100; karma >= 30;
  flag `bukti_dalang` dan `sumpah_aliansi`;
  hubungan `pemimpin_aliansi` >= 40, `lian` >= 30.
- **Cara membuka:** Pilih jalan Ortodoks, kumpulkan bukti dalang,
  jaga hubungan dengan Pemimpin Aliansi dan Lian, hindari pilihan
  kejam sepanjang Bab 2–3.

### 2. Pendekar Keadilan — pahit-manis (Fase 1, lengkap)

- **path / id:** `ortodoks` / `pendekar_keadilan`
- **Nada:** Keadilan tercapai, tapi dengan harga besar — Jin
  mengembara sebagai pendekar tanpa sekte.
- **Syarat (di JSON):** `align_min` 0, `karma_min` -20;
  flag `bukti_dalang` (dikumpulkan di Bab 1).
- **Cara membuka:** Pilih jalan Ortodoks, bawa bukti dalang ke aula,
  jaga alignment tetap >= 0. File: `assets/story/ending-ortodoks.json`.

### 3. Gugur — buruk, fallback Ortodoks (Fase 2)

- **path / id:** `ortodoks` / `gugur`
- **Nada:** Jin gugur bertarung, atau menjadi persis yang ia lawan.
- **Syarat:** Fallback — dipakai bila syarat ending Ortodoks lain
  tidak terpenuhi saat scene ending tercapai (mis. alignment < 0
  atau karma < -20 di akhir alur Ortodoks).
- **Cara membuka:** Gagal memenuhi syarat `pendekar_keadilan` /
  `pemimpin_aliansi` di akhir alur Ortodoks.

## Alur Unortodoks

### 1. Raja Dunia Bawah — terbaik (Fase 2)

- **path / id:** `unortodoks` / `raja_dunia_bawah`
- **Nada:** Kemenangan penuh. Jin membangun jaringan dan kekuasaan
  sendiri di dunia bawah, tak tersentuh siapa pun.
- **Syarat:** alignment -50 s.d. 10; karma -50 s.d. 20;
  flag `hutang_budi` (telah dibayar / dibalas);
  hubungan `tuan_rubah` >= 40, `dao` >= 20.
- **Cara membuka:** Pilih jalan Unortodoks, bangun jaringan lewat
  Rubah, Dao, dan Mei di Bab 2–3, dan bayar setiap hutang budi
  tepat waktu.

### 2. Pengembara Bebas — pahit-manis (Fase 1, lengkap)

- **path / id:** `unortodoks` / `pengembara_bebas`
- **Nada:** Bebas, tapi sendirian.
- **Syarat (di JSON):** alignment -30 s.d. 30, `karma_min` -20.
- **Cara membuka:** Pilih jalan Unortodoks, jaga alignment tetap
  netral (tidak terlalu lurus, tidak terlalu iblis). File:
  `assets/story/ending-unortodoks.json`.

### 3. Dikhianati — buruk, fallback Unortodoks (Fase 2)

- **path / id:** `unortodoks` / `dikhianati`
- **Nada:** Jin dikhianati orang yang paling ia percaya dan
  kehilangan segalanya.
- **Syarat:** Fallback — dipakai bila syarat ending Unortodoks lain
  tidak terpenuhi; diperkuat bila flag `khianati_teman` aktif atau
  hubungan dengan tokoh terpercaya < 0 di akhir alur.
- **Cara membuka:** Gagal memenuhi syarat `pengembara_bebas` /
  `raja_dunia_bawah` di akhir alur Unortodoks.

## Alur Demonic

### 1. Heavenly Demon — terbaik (Fase 2)

- **path / id:** `demonic` / `heavenly_demon`
- **Nada:** Kemenangan penuh. Jin menguasai ilmu iblis dan memimpin
  dunia iblis.
- **Syarat:** alignment -100 s.d. -40; karma <= -30;
  flag `terima_ilmu_iblis`;
  hubungan `tetua_kultus` >= 40, `mo` >= 30.
- **Cara membuka:** Pilih jalan Demonic, terima ilmu iblis
  sepenuhnya di setiap kesempatan, dan menangkan kepercayaan
  Tetua Kultus di Bab 2–3.

### 2. Hancur — buruk, fallback Demonic (Fase 2)

- **path / id:** `demonic` / `hancur`
- **Nada:** Jin dimakan ilmu iblis dan kehilangan dirinya sendiri.
- **Syarat:** Fallback — dipakai bila syarat ending Demonic lain
  tidak terpenuhi; diperkuat bila karma <= -50 tanpa hubungan
  `xue` yang cukup untuk menahannya.
- **Cara membuka:** Gagal memenuhi syarat `pengkhianat` /
  `heavenly_demon` di akhir alur Demonic.

### 3. Pengkhianat — pahit-manis (Fase 1, lengkap)

- **path / id:** `demonic` / `pengkhianat`
- **Nada:** Jin berbalik melawan kultus — tak satu pun dunia
  menerimanya, tapi kemanusiaannya selamat.
- **Syarat (di JSON):** `karma_min` 0, `align_max` 10;
  flag `tolak_kultus` (dikumpulkan di Bab 1).
- **Cara membuka:** Pilih jalan Demonic, tahan diri dari ilmu iblis,
  jaga karma tetap >= 0, dan tolak perintah Tetua. File:
  `assets/story/ending-demonic.json`.
