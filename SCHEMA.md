# SCHEMA.md — Kontrak Data Murim Pixel Story (WAJIB)

Dokumen ini adalah hukum. Engine (lead) membaca data HANYA sesuai skema
ini. Agent Narrative (AI2) dan Agent Asset (AI3) WAJIB mematuhinya.
Parser MENOLAK file yang melanggar skema (error, game tidak jalan) —
validasi sebelum commit.

## 1. Layout folder (root repo)

```text
assets/
  story/            <- JSON cerita, SATU file per bab
    prologue.json
    ch1-ortodoks.json
    ch1-unortodoks.json
    ch1-demonic.json
    ending-ortodoks.json
    ...
  art/
    backgrounds/    <- PNG latar (bg_<nama>.png)
    portraits/      <- PNG potret tokoh (char_<nama>_<ekspresi>.png)
    ui/             <- PNG UI (ui_<nama>.png)
  manifest.json     <- daftar SEMUA aset (id -> file)
scripts/            <- GDScript engine (lead)
scenes/             <- .tscn UI (lead)
docs/               <- desain, tokoh, ending
```

Di Godot, folder ini dibaca sebagai `res://assets/...`. Parser membaca
cerita dari `res://assets/story/`. **JANGAN hardcode cerita di `.gd`.**

## 2. Format JSON cerita (STRICT)

Satu file = satu bab. **Nama file = `id` bab** (tanpa `.json`).

```json
{
  "id": "prologue",
  "title": "Prolog — Malam Pedang Patah",
  "path": "shared",
  "chapter": 0,
  "scenes": [
    {
      "id": "p1",
      "bg": "bg_sect_burn_night",
      "speaker": "Narasi",
      "portrait": "",
      "text": "Api melahap atap perguruan.",
      "next": "p2"
    },
    {
      "id": "p2",
      "speaker": "Guru",
      "portrait": "char_guru_old",
      "text": "Jin... dengarkan aku.",
      "choices": [
        {"text": "Pegang tangan Guru", "next": "p3",
         "set": {"karma": 5, "flags": {"pegang_tangan": true}}},
        {"text": "Kejar penyerang", "next": "p4",
         "set": {"karma": -5, "align": -3, "flags": {"dendam": true}}}
      ]
    },
    {
      "id": "p9",
      "speaker": "Narasi",
      "text": "Jin menatap tiga jalan di hadapannya.",
      "ending": {"path": "ortodoks", "id": "pendekar_keadilan",
                 "title": "Pendekar Keadilan",
                 "text": "Teks penutup ending."}
    }
  ]
}
```

### Field file (top-level)

| Field | Tipe | Wajib | Aturan |
|---|---|---|---|
| `id` | string | Ya | snake_case, unik, SAMA dengan nama file |
| `title` | string | Ya | Judul bab, tidak kosong |
| `path` | string | Ya | `shared` / `ortodoks` / `unortodoks` / `demonic` |
| `chapter` | int | Ya | 0 = prolog, 1+ = bab alur |
| `scenes` | array | Ya | Minimal 1 scene; `id` scene unik dalam file |

### Field scene

| Field | Tipe | Wajib | Aturan |
|---|---|---|---|
| `id` | string | Ya | snake_case, unik dalam file |
| `bg` | string | Tidak | ID latar dari manifest; `""` = pakai latar sebelumnya |
| `speaker` | string | Ya | `"Narasi"` atau nama tokoh (harus ada di `docs/02-characters.md`) |
| `portrait` | string | Tidak | ID potret dari manifest; `""` = tanpa potret |
| `text` | string | Ya | Tidak kosong. Bahasa Indonesia |
| `next` | string | * | Wajib KECUALI scene punya `choices` atau `ending` |
| `choices` | array | Tidak | 2–4 pilihan. Tiap pilihan: `text` (wajib), `next` (wajib), `set` (opsional), `requires` (opsional) |
| `set` | object | Tidak | Efek saat scene/pilihan diambil (lihat §3) |
| `requires` | object | Tidak | Syarat scene/pilihan tampil (lihat §3). Bila tak terpenuhi: scene dilewati ke `next`; pilihan disembunyikan |
| `ending` | object | Tidak | Memicu layar ending (lihat §4). Bila ada, `next` tidak dipakai |

### Target `next` (lintas file)

- `"s1"` = scene `s1` di file yang sama.
- `"ch1-ortodoks:s1"` = scene `s1` di file `ch1-ortodoks.json`.
  Dipakai untuk lompat antar bab (mis. pilihan akhir prolog).

## 3. Efek (`set`) & syarat (`requires`)

```json
"set":      {"karma": 5, "align": -3,
              "flags": {"bersumpah": true, "pedang_patah": 1},
              "rel": {"lian": 10, "feng": -5}}
"requires": {"karma_min": -20, "karma_max": 50,
              "align_min": -100, "align_max": 100,
              "flags": {"bersumpah": true},
              "rel": {"lian": 30}}
```

| Kunci | Arti |
|---|---|
| `karma` | Delta karma (−100..+100, hasil akhir di-clamp −100..+100) |
| `align` | Delta alignment (−100..+100, di-clamp) |
| `flags` | `set`: tetapkan flag (boolean/int/string). `requires`: flag harus sama nilainya |
| `rel` | `set`: delta hubungan NPC (−100..+100). `requires`: hubungan MINIMUM |
| `karma_min` / `karma_max` | Syarat rentang karma (hanya di `requires`) |
| `align_min` / `align_max` | Syarat rentang alignment (hanya di `requires`) |

**Flag registry** (nama flag yang BOLEH dipakai — di luar ini, parser
menolak): `pegang_tangan`, `dendam`, `bersumpah`, `pedang_patah`,
`selamatkan_desa`, `khianati_teman`, `ampuni_musuh`, `terima_ilmu_iblis`,
`tolak_kultus`, `bukti_dalang`, `sumpah_aliansi`, `hutang_budi`.
Flag baru HANYA boleh ditambah lead (update daftar ini + beri tahu tim).

**NPC untuk `rel`** (harus ada di `docs/02-characters.md`): `lian`,
`feng`, `pemimpin_aliansi`, `tuan_rubah`, `mei`, `dao`, `xue`, `mo`,
`tetua_kultus`, `guru`, `tetua_wu`, `kapten_wei`, `tuan_qian`,
`lao_chen`, `bai_gu`, `a_zhu` (6 terakhir = tokoh baru Fase 2).

**Bias awal alur (diterapkan ENGINE, bukan data cerita).** Alur dipilih
pemain di pilihan akhir prolog (di dalam cerita — pilihan `next`
lintas file ke `ch1-<alur>:s1`). Saat engine pertama kali masuk bab
non-shared (`ch1-*`), ia menetapkan alur dari field `path` bab itu dan
menerapkan bias SEKALI: Ortodoks `align` +10, Unortodoks 0, Demonic
−10. Data cerita JANGAN menaruh `align` bias itu di `set` pilihan
akhir prolog — akan dobel.

## 4. Ending

```json
"ending": {"path": "ortodoks", "id": "pendekar_keadilan",
           "title": "Pendekar Keadilan",
           "text": "Teks penutup ending.",
           "priority": 2,
           "requires": {"align_min": 0, "karma_min": 0}}
```

- `path` + `id` harus cocok dengan `docs/03-endings.md`.
- `priority` (wajib, int 1–3): urutan ending di file itu —
  **1 = terbaik, 2 = tengah, 3 = fallback/buruk**. Tiap file ending
  punya 3 ending (satu per prioritas); tiap ending = rantai adegan
  penutup (mis. e5–e7) + 1 scene ending (mis. e8).
- **Resolusi ending (aturan engine, 2 Des):** saat pemain MASUK
  file ending (dari bab sebelumnya), engine mengevaluasi ketiga
  ending MENURUT priority (1 dulu) dan memainkan rantai adegan
  penutup ending yang syaratnya (`requires`) terpenuhi. Scene yang
  dituju `next` (mis. `ending-ortodoks:e5`, awal rantai terbaik)
  hanya penanda masuk — engine BOLEH melompat ke rantai lain (e1
  atau e9) bila itu ending yang dicapai pemain. Jadi pemain hanya
  melihat adegan penutup ending yang ia dapatkan. Bila syarat ending
  berubah di dalam rantai penutup (pilihan di adegan penutup
  mengubah karma/align/rel), engine resolve ulang di scene ending
  dan memainkan rantai ending berikutnya yang lolos.
- Fallback (priority 3) TIDAK punya `requires` — selalu lolos, jadi
  selalu ada ending yang tercapai. Ending lama yang "langsung loncat
  ke scene ending fallback" sudah TIDAK berlaku (itu melewati adegan
  penutup fallback dan membuat ending tengah tak tercapai).
- Ending yang terbuka TERSIMPAN (galeri ending).

## 5. Penamaan ID aset (STRICT)

- Format: **lowercase snake_case** (`a-z`, `0-9`, `_`). Tanpa spasi,
  tanpa tanda hubung, tanpa huruf besar.
- **Background** — `bg_<lokasi>_<waktu>`:
  `bg_sect_burn_night`, `bg_mountain_dawn`, `bg_alliance_hall`,
  `bg_cult_hall`, `bg_market_day`, `bg_forest_night`, `bg_village_dusk`.
- **Portrait** — `char_<nama>_<ekspresi>`:
  `char_hanjin_neutral`, `char_hanjin_angry`, `char_lian_smile`,
  `char_guru_old`. Ekspresi yang diizinkan: `neutral`, `smile`,
  `angry`, `sad`, `serious`, `shocked`, `old` (khusus penanda usia —
  mis. `char_guru_old`).
- **UI** — `ui_<nama>`: `ui_dialogue_box`, `ui_choice_btn`,
  `ui_karma_icon`, `ui_path_ortodoks`, `ui_path_unortodoks`,
  `ui_path_demonic`, `ui_save_icon`.
- **Audio (Fase 2)** — `sfx_<nama>`, `bgm_<nama>`.
- **Manifest** (`assets/manifest.json`): semua ID yang dipakai di JSON
  cerita HARUS ada di manifest; semua file di `assets/art/` HARUS
  terdaftar di manifest. Format:
  `{"backgrounds": {"bg_...": "art/backgrounds/bg_....png"},
    "portraits": {...}, "ui": {...}}`.
- Resolusi: background 720×1280 (atau 1440×2560); portrait 512×512
  PNG transparan; UI sesuai kebutuhan. Format **PNG**.

## 6. Validasi sebelum commit (WAJIB)

1. `python3 -m json.tool <file>` — JSON harus parse.
2. Semua `next` menunjuk ke scene yang ada (file sama atau
   `file:scene` yang ada).
3. Semua `bg`/`portrait` ada di `assets/manifest.json`.
4. Semua kunci `set`/`requires` dari daftar yang diizinkan (§3).
5. `id` file = nama file; `id` scene unik; `choices` 2–4.
6. Engine lead menyediakan `tools/check_story.py` (Fase 1) — jalankan
   dan pastikan 0 error sebelum lapor selesai.
