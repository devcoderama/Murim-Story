# Murim Story — Desain Cerita

Game cerita Murim (Godot 2D, portrait, pixel art). **Beda dengan
Murim-WorldBox** (sandbox simulasi): di sini satu tokoh, satu cerita
bercabang, 3 alur dengan ending berbeda-beda.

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

## Sistem

- **Flag pilihan**: `belas_kasih`, `dendam`, `kesetiaan`, `ambisi`,
  `kehormatan`, `kekuasaan` (angka, naik lewat pilihan).
- **Hubungan**: tiap tokoh kunci punya skor hubungan — membuka/menutup
  adegan dan ending.
- **Kultivasi**: realm tokoh naik lewat latihan + peristiwa (1–8,
  sama seperti Murim-WorldBox).
- **Ending**: ditentukan flag + hubungan + pilihan kunci terakhir tiap
  alur. Layar ending menampilkan judul, teks penutup, dan daftar
  ending yang sudah dibuka (galeri ending).

## Format data cerita (KONTRAK — engine + konten wajib ikut ini)

Satu file JSON per bab di `data/story/`, contoh:

```json
{
  "id": "prologue",
  "title": "Prolog — Malam Pedang Patah",
  "scenes": [
    {"id": "p1", "bg": "sect_burn", "speaker": "Narasi",
     "text": "...", "next": "p2"},
    {"id": "p2", "speaker": "Guru", "text": "...",
     "choices": [
       {"text": "Pegang tangan Guru", "next": "p3",
        "set": {"belas_kasih": 1}},
       {"text": "Kejar penyerang", "next": "p4",
        "set": {"dendam": 1}}
     ]},
    {"id": "p9", "speaker": "Narasi", "text": "...",
     "ending": {"path": "ortodoks", "id": "pemimpin_aliansi",
                "title": "Pemimpin Aliansi"}}
  ]
}
```

Field scene: `id`, `bg` (kunci latar), `speaker` (nama / "Narasi"),
`text`, `next` (default), `choices[]` (`text`, `next`, `set`,
`requires`), `ending` (opsional, memicu layar ending).

## Fase 1 (slice playable)

- Engine (AI2): dialog + pilihan + flag + save/load JSON + layar pilih
  alur + layar ending + menu utama.
- Konten (AI3): prolog + Bab 1 tiap alur + 1 ending per alur
  (Ortodoks: Pendekar Keadilan; Unortodoks: Pengembara Bebas;
  Demonic: Pengkhianat).
- Fase 2: 2 ending tersisa per alur (total 9) + Bab 2–3 tiap alur.
