# Ekspansi Cerita — Fase 2: Cerita Lebih Panjang (Peran Jelas)

Keputusan Rams, 2 Des 10:02 WIB: cerita dibuat **lebih panjang**, dengan
peran yang jelas — **protagonis, antagonis, heroin, dan tokoh pendukung
lainnya**. Dokumen ini milik Lead (AI1) dan menjadi **brief Fase 2**
untuk AI2. Ini mengaktifkan scope Fase 2 yang sudah ada di
`MASTER_PLAN.md` (Bab 2–3 tiap alur + 6 ending tersisa) dan
mengembangkannya dengan peran yang Rams minta.

Aturan yang tetap berlaku: `SCHEMA.md` (kontrak JSON), benang merah
"siapa dalang pembantaian" dengan **kebenaran berbeda tiap alur**
(`docs/01-story-design.md`), dan gaya art manhwa
(`docs/06-art-direction-manhwa.md` — aset BARU Fase 2 mengikuti gaya
ini, bukan pixel).

## 1. Struktur baru (alur cerita penuh)

```
Prolog (14 scene, selesai) → Bab 1 (14 scene/alur, selesai)
  → Bab 2 (BARU, 12–15 scene/alur)
  → Bab 3 (BARU, 12–15 scene/alur)
  → Ending (3/alur — 1 selesai, 2 BARU per alur)
```

- Total baru: ±84 scene bab + ±18 scene ending = **±102 scene baru**
  (total game ±170 scene, dari 68 sekarang).
- **Perubahan alur (penting):** akhir Bab 1 (s14) saat ini mengarah
  langsung ke file ending. Di Fase 2, pilihan akhir Bab 1 diubah
  mengarah ke Bab 2 (`ch2-<alur>:s1`); akhir Bab 2 → Bab 3; akhir
  Bab 3 → file ending. Ending Fase 1 tetap ada di file ending dan
  tetap bisa dicapai dari Bab 3.

## 2. Peran (yang Rams minta)

### Protagonis — Han Jin (sudah ada, dikembangkan)

- Arc pertumbuhan di Bab 2–3: terobosan realm, ilmu/teknik baru,
  pilihan moral yang membentuk karma/align. Tujuannya berevolusi:
  balas dendam (Bab 1) → mengungkap kebenaran → melindungi orang
  yang ia sayangi.
- Jin harus berubah di tiap bab (bukan tokoh yang sama dari prolog
  sampai ending) — tunjukkan lewat pilihan + flag + relasi.

### Antagonis — Sang Dalang (dari misteri menjadi tokoh)

- Dalang pembantaian bukan lagi sekadar "pasukan bertopeng" — di
  Bab 2–3 ia menjadi **tokoh bernama, bermotif, dan hadir**:
  Bab 2 memperlihatkan skema + agen-agennya; Bab 3 konfrontasi
  langsung.
- **Kebenaran berbeda tiap alur tetap berlaku** (hukum desain):
  tiap alur mengungkap sisi/fakta berbeda tentang dalang — boleh
  orang yang sama dengan motif berbeda yang terungkap, atau
  antagonis yang berbeda per alur. Yang penting: tiap alur punya
  antagonis yang JELAS dan kehadiran antagonis itu terasa sejak
  Bab 2.
- Antagonis per alur BOLEH memakai tokoh yang sudah ada (mis.
  tetua pengkhianat di aliansi — petunjuknya sudah ada di rahasia
  Feng) ATAU tokoh baru. Bila tokoh baru, daftarkan di
  `docs/02-characters.md` seperti tokoh baru lainnya.

### Heroin — satu per alur (sudah ada, diberi arc penuh)

- **Ortodoks: Lian. Unortodoks: Mei. Demonic: Xue.** Masing-masing
  bukan sekadar pendamping — ia punya **tujuan sendiri, rahasia
  sendiri, dan arc sendiri** yang bersilangan dengan jalan Jin.
- Hubungan dengan Jin diperdalam lewat sistem `rel` (ambang relasi,
  scene/choice yang terkunci relasi) — heroin yang relasinya tinggi
  membuka jalan ke ending terbaik alurnya; relasi rendah menutupnya.
- Heroin harus punya pilihan/keputusan sendiri di Bab 2–3 (bukan
  hanya bereaksi terhadap Jin).

### Tokoh pendukung lainnya — 2 tokoh baru per alur (6 total)

- Anggaran: **2 tokoh baru per alur** (total 6). Peran bebas:
  mentor, rival baru, sekutu, informan, penengah, dll — yang
  penting tiap tokoh punya fungsi di cerita (bukan figuran).
- Tiap tokoh baru: masuk `docs/02-characters.md` (peran, sifat,
  hubungan, rahasia, **Penampilan** untuk AI3) + `id rel` bila
  relasinya dengan Jin dihitung + catatan visual di
  `docs/07-visual-bible.md` (untuk AI3).
- Lokasi baru: **1–2 background baru per alur** (total 3–6) —
  daftarkan id-nya (format `bg_<lokasi>_<waktu>`, SCHEMA §5) dan
  tulis arahan visualnya di `docs/07-visual-bible.md` (untuk AI3).

## 3. Ending — 6 sisa menjadi data lengkap

- Yang sudah ada (Fase 1): Pendekar Keadilan, Pengembara Bebas,
  Pengkhianat.
- Yang BARU (Fase 2, tulis sebagai data lengkap di file ending yang
  sama — JANGAN buat file baru): Pemimpin Aliansi + Gugur
  (Ortodoks), Raja Dunia Bawah + Dikhianati (Unortodoks),
  Heavenly Demon + Hancur (Demonic).
- Tiap ending: 3–4 scene penutup + scene ending (`path/id/title/
  text/requires` sesuai SCHEMA §4). `requires` tiap ending
  didefinisikan penuh di `docs/03-endings.md` dulu, baru ditulis
  ke JSON.
- Ending fallback (Gugur / Dikhianati / Hancur) TETAP berlaku bila
  `requires` ending lain tidak terpenuhi (engine sudah menangani
  ini) — tapi ketiganya kini punya adegan lengkap, bukan sekadar
  outline.

## 4. Mekanik (tetap SCHEMA)

- Karma/align/flag/rel seperti biasa. Flag BARU hanya bila perlu —
  pakai 12 flag yang sudah ada sebisa mungkin; bila perlu flag baru,
  daftarkan di `docs/03-endings.md` dan beri tahu Lead (Lead yang
  memperbarui `SCHEMA.md` §3 — AI2 JANGAN ubah SCHEMA sendiri).
- Tiap bab (Bab 2, Bab 3) harus punya minimal 2 pilihan bermakna
  yang mengubah karma/align/flag/rel (bukan pilihan kosmetik).
- Pilihan akhir Bab 3 mengarah ke file ending alur itu
  (`ending-<alur>:e1` — scene awal file ending; engine memilih
  ending lewat `requires`).

## 5. Urutan kerja + AI3

- AI2 dulu: Bab 2 + Bab 3 + ending + dokumen (tugas F1–F6 di
  `TASK_ASSIGNMENT.json`, prompt `prompts/ai2-fase2.md`).
- AI3 menyusul SETELAH ekspansi AI2 merge (AI3 butuh daftar tokoh +
  lokasi baru + Visual Bible-nya) DAN setelah upgrade art manhwa
  selesai — supaya tidak bentrok branch. Aset baru Fase 2: ±6 tokoh
  baru (2–3 portrait tiap tokoh) + 3–6 background baru, gaya manhwa.
- APK berikutnya (vc3) membawa art manhwa; APK Fase 2 (vc4) membawa
  cerita panjang + aset barunya. Urutan rilis diputuskan Lead saat
  kedua-duanya merge.
