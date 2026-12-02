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
`ending` di JSON cerita. **9 ending sudah lengkap di
`assets/story/ending-*.json`** (3 Fase 1 di scene e1–e4, 6 Fase 2 di
scene e5–e12). Bila syarat ending yang dituju TIDAK terpenuhi saat
scene ending tercapai, engine memakai ending **fallback** alur itu:

## Alur Ortodoks

### 1. Pemimpin Aliansi — terbaik (Fase 2, lengkap)

- **path / id:** `ortodoks` / `pemimpin_aliansi`
- **File:** `assets/story/ending-ortodoks.json`, scene e5–e8
  (e5–e7 penutup, e8 scene ending).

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

### 3. Gugur — buruk, fallback Ortodoks (Fase 2, lengkap)

- **path / id:** `ortodoks` / `gugur`
- **File:** `assets/story/ending-ortodoks.json`, scene e9–e12
  (e9–e11 penutup, e12 scene ending, tanpa `requires`).

- **path / id:** `ortodoks` / `gugur`
- **Nada:** Jin gugur bertarung, atau menjadi persis yang ia lawan.
- **Syarat:** Fallback — dipakai bila syarat ending Ortodoks lain
  tidak terpenuhi saat scene ending tercapai (mis. alignment < 0
  atau karma < -20 di akhir alur Ortodoks).
- **Cara membuka:** Gagal memenuhi syarat `pendekar_keadilan` /
  `pemimpin_aliansi` di akhir alur Ortodoks.

## Alur Unortodoks

### 1. Raja Dunia Bawah — terbaik (Fase 2, lengkap)

- **path / id:** `unortodoks` / `raja_dunia_bawah`
- **File:** `assets/story/ending-unortodoks.json`, scene e5–e8
  (e5–e7 penutup, e8 scene ending).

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

### 3. Dikhianati — buruk, fallback Unortodoks (Fase 2, lengkap)

- **path / id:** `unortodoks` / `dikhianati`
- **File:** `assets/story/ending-unortodoks.json`, scene e9–e12
  (e9–e11 penutup, e12 scene ending, tanpa `requires`).

- **path / id:** `unortodoks` / `dikhianati`
- **Nada:** Jin dikhianati orang yang paling ia percaya dan
  kehilangan segalanya.
- **Syarat:** Fallback — dipakai bila syarat ending Unortodoks lain
  tidak terpenuhi; diperkuat bila flag `khianati_teman` aktif atau
  hubungan dengan tokoh terpercaya < 0 di akhir alur.
- **Cara membuka:** Gagal memenuhi syarat `pengembara_bebas` /
  `raja_dunia_bawah` di akhir alur Unortodoks.

## Alur Demonic

### 1. Heavenly Demon — terbaik (Fase 2, lengkap)

- **path / id:** `demonic` / `heavenly_demon`
- **File:** `assets/story/ending-demonic.json`, scene e5–e8
  (e5–e7 penutup, e8 scene ending).

- **path / id:** `demonic` / `heavenly_demon`
- **Nada:** Kemenangan penuh. Jin menguasai ilmu iblis dan memimpin
  dunia iblis.
- **Syarat:** alignment -100 s.d. -40; karma <= -30;
  flag `terima_ilmu_iblis`;
  hubungan `tetua_kultus` >= 40, `mo` >= 30.
- **Cara membuka:** Pilih jalan Demonic, terima ilmu iblis
  sepenuhnya di setiap kesempatan, dan menangkan kepercayaan
  Tetua Kultus di Bab 2–3.

### 2. Hancur — buruk, fallback Demonic (Fase 2, lengkap)

- **path / id:** `demonic` / `hancur`
- **File:** `assets/story/ending-demonic.json`, scene e9–e12
  (e9–e11 penutup, e12 scene ending, tanpa `requires`).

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

## Cara engine memilih ending (Fase 2 — rantai e5)

> **Catatan untuk Lead:** Bab 3 mengarah ke scene **e5** file ending
> (bukan e1 seperti bunyi harfiah brief F3) — karena dengan masuk di
> e1, ending terbaik TIDAK PERNAH bisa tercapai: pemain yang memenuhi
> syarat ending terbaik pasti juga memenuhi syarat ending tengah, dan
> scene ending tengah (e4) selalu ditemui lebih dulu oleh engine.
> Rantai e5 adalah cara agar ketiga ending tetap bisa dicapai dengan
> engine yang ada sekarang, tanpa mengubah engine.

Mekanisme (sesuai `scripts/main.gd` — `_show_scene` + `_enter_ending`):

1. Bab 3 s14 mengarah ke `ending-<alur>:e5` (scene penutup pertama
   ending terbaik).
2. Scene e5, e6, e7 (penutup ending terbaik) punya `requires` tingkat
   scene yang **persis sama** dengan `requires` ending terbaik.
   Bila syarat tidak terpenuhi, engine melewati ketiganya (`next`).
3. Scene e8 (ending terbaik) punya `requires` yang sama **dan**
   `next: "e1"`. Bila syarat terpenuhi, ending terbaik tampil.
   Bila tidak, engine melewati e8 dan masuk ke urutan e1–e4 Fase 1
   (bukan langsung loncat ke fallback — `next: "e1"` mencegah
   `_enter_ending` memicu fallback di titik ini).
4. Scene e1–e4 (Fase 1) berjalan seperti biasa: bila syarat ending
   tengah terpenuhi, ending tengah tampil; bila tidak, engine
   langsung loncat ke scene ending fallback **e12** (fallback di
   file yang sama).
5. **Keterbatasan yang diketahui:** scene penutup fallback e9–e11
   (tanpa `requires`) saat ini **tidak terjangkau** oleh engine —
   engine loncat langsung ke e12, bukan berjalan melewati e9–e11.
   e9–e11 ditulis sebagai data lengkap untuk update engine di masa
   depan (engine yang berjalan lewat e9–e11 sebelum e12).

## Flag baru (F6): tidak ada

Fase 2 memakai **hanya 12 flag lama** dari `SCHEMA.md` §3 — tidak
ada flag baru yang perlu didaftarkan Lead. Flag yang dipakai Bab 2–3:
`bukti_dalang`, `sumpah_aliansi`, `hutang_budi`, `terima_ilmu_iblis`,
`tolak_kultus`, `khianati_teman`, `ampuni_musuh`, `dendam`,
`selamatkan_desa`.

## Id rel baru (diusulkan, belum di SCHEMA §3)

Enam tokoh baru Fase 2 memakai id rel ini **di dokumen saja** —
TIDAK dipakai di JSON cerita (JSON hanya memakai 10 id rel lama).
Lead perlu menambahkannya ke `SCHEMA.md` §3 bila suatu hari
hubungan dengan mereka ingin dihitung engine:

| Tokoh | Id rel diusulkan | Alur |
|---|---|---|
| Tetua Wu | `tetua_wu` | Ortodoks |
| Kapten Wei | `kapten_wei` | Ortodoks |
| Tuan Qian | `tuan_qian` | Unortodoks |
| Lao Chen | `lao_chen` | Unortodoks |
| Bai Gu | `bai_gu` | Demonic |
| A Zhu | `a_zhu` | Demonic |
