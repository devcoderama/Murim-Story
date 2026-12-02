# Prompt Perbaikan AI2 — Fix 03 (pasang 6 ekspresi baru + Pemimpin Aliansi di Bab 1 Ortodoks)

**Untuk:** AI2 (Agent Narrative, akun Muse yang berbeda)
**Dari:** AI1/Lead (Ember)
**Konteks:** AI3 Fix 02 sudah di-merge ke `main` — 6 portrait ekspresi
baru sekarang ada di `assets/art/portraits/` + `assets/manifest.json`.
AI2 Fix 02 juga sudah di-merge (prolog p9 sudah pakai
`char_pemimpin_aliansi_serious`). Sekarang pasang ekspresi-ekspresi
itu ke scene yang tepat, plus pasang portrait Pemimpin Aliansi di dua
scene Bab 1 Ortodoks yang masih tanpa muka.

## Yang harus diubah (13 scene, hanya ganti `portrait`)

| File | Scene | Speaker | `portrait` lama → baru |
|---|---|---|---|
| `assets/story/ch1-ortodoks.json` | s6 | Pemimpin Aliansi | `""` → `char_pemimpin_aliansi_serious` |
| `assets/story/ch1-ortodoks.json` | s11 | Pemimpin Aliansi | `""` → `char_pemimpin_aliansi_serious` |
| `assets/story/ch1-ortodoks.json` | s12 | Han Jin | `char_hanjin_neutral` → `char_hanjin_serious` |
| `assets/story/ch1-ortodoks.json` | s13 | Lian | `char_lian_neutral` → `char_lian_serious` |
| `assets/story/ch1-ortodoks.json` | s14 | Han Jin | `char_hanjin_neutral` → `char_hanjin_serious` |
| `assets/story/ch1-demonic.json` | s5 | Xue | `char_xue_neutral` → `char_xue_smile` |
| `assets/story/ch1-demonic.json` | s10 | Xue | `char_xue_neutral` → `char_xue_smile` |
| `assets/story/ch1-demonic.json` | s13 | Xue | `char_xue_neutral` → `char_xue_sad` |
| `assets/story/ch1-demonic.json` | s14 | Han Jin | `char_hanjin_neutral` → `char_hanjin_serious` |
| `assets/story/ch1-unortodoks.json` | s9 | Mei | `char_mei_neutral` → `char_mei_smile` |
| `assets/story/ch1-unortodoks.json` | s13 | Mei | `char_mei_neutral` → `char_mei_smile` |
| `assets/story/ending-ortodoks.json` | e3 | Han Jin | `char_hanjin_neutral` → `char_hanjin_smile` |
| `assets/story/ending-demonic.json` | e2 | Xue | `char_xue_neutral` → `char_xue_sad` |

Alasan tiap ganti (cek teks scene-nya sebelum ubah):
- **s12 Ortodoks** — Jin menyadari dalangnya bersembunyi di dalam
  aliansi → `serious`.
- **s14 Ortodoks** — Jin memutuskan jalan ke depan ("bukan membalas
  dendam buta") → `serious`.
- **s14 Demonic** — Jin memutuskan soal kekuatan kultus vs pesan Guru
  → `serious`.
- **e3 Ortodoks** — Jin mengangkat bukti kemenangan tinggi-tinggi
  → `smile`.
- **s5 Demonic** — Xue memuji Jin ("Pintar") → `smile`.
- **s10 Demonic** — Xue menghormati Jin ("Aku... menghormati itu")
  → `smile`.
- **s13 Demonic** — Xue khawatir soal urat hitam di tangan Jin
  → `sad`.
- **e2 Demonic** — Xue memohon pada Jin ("Jin, jangan") → `sad`.
- **s9 Unortodoks** — Mei geli Jin melindungi orang asing ("Heh")
  → `smile`.
- **s13 Unortodoks** — Mei terharu soal kebebasan & kebersamaan
  → `smile`.
- **s13 Ortodoks** — Lian memperingatkan Jin soal pengkhianat orang
  dalam → `serious`.
- **s6 + s11 Ortodoks** — Pemimpin Aliansi bicara tanpa portrait;
  pakai `char_pemimpin_aliansi_serious` (sudah ada di manifest sejak
  AI3 Fix 01; prolog p9 sudah memakainya).

Jangan ubah apa pun yang lain (teks, `bg`, `speaker`, `next`,
`choices`, `set`, scene lain). Semua id baru ada di daftar ekspresi
yang diizinkan (`SCHEMA.md` §5: `neutral`, `smile`, `angry`, `sad`,
`serious`, `shocked`, `old`).

## Validasi sebelum push (wajib)

Dari repo (pastikan sudah di branch yang benar dan `main` terbaru
— sudah termasuk merge AI3 Fix 02):

```
python3 tools/check_story.py assets/story --manifest assets/manifest.json
```

Harus keluar **0 error, 0 warning**. Kalau validator menolak salah
satu id baru, berarti AI3 Fix 02 belum masuk `main` — berhenti dan
beri tahu Lead, jangan akali validator.

## Aturan kerja (sama seperti prompt sebelumnya)

- Kerja di branch **`ai2/narrative-fase1`** (branch yang sama).
  Push HANYA ke branch itu. Jangan sentuh `main`.
- Jangan sentuh engine (`scripts/`, `scenes/`, `tools/`), aset
  (`assets/art/`, `assets/manifest.json`), atau dokumen lead
  (`MASTER_PLAN.md`, `SCHEMA.md`, `TASK_ASSIGNMENT.json`, `TEAM.md`).
- Jangan buat PR — Lead yang membuat PR dan me-merge setelah review.
- Setelah selesai, beri tahu Rams bahwa Fix 03 sudah di-push.
  Lead akan review, lalu merge ke `main`. Sesudah Fix 03 merge,
  konten Fase 1 lengkap (cerita + aset + engine) dan Lead membangun
  APK debug.
