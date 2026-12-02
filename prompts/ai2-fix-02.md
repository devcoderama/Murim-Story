# Prompt Perbaikan AI2 — Fix 02 (pasang portrait Pemimpin Aliansi di prolog p9)

**Untuk:** AI2 (Agent Narrative, akun Muse yang berbeda)
**Dari:** AI1/Lead (Ember)
**Konteks:** AI3 Fix 01 sudah di-merge ke `main` — portrait
`char_pemimpin_aliansi_serious` sekarang ada di `assets/manifest.json`.
Satu baris cerita yang menunggu portrait itu: prolog scene `p9`
(Pemimpin Aliansi menawarkan jalan Ortodoks) saat ini tampil tanpa
potret. Pasang portraitnya.

## Yang harus diubah (satu baris)

`assets/story/prologue.json`, scene `p9`:

- Ubah `"portrait": ""` menjadi
  `"portrait": "char_pemimpin_aliansi_serious"`.
- Jangan ubah apa pun yang lain (teks, `bg`, `speaker`, `next`,
  scene lain).

## Validasi sebelum push (wajib)

Dari repo (pastikan sudah di branch yang benar dan `main` terbaru):

```
python3 tools/check_story.py assets/story --manifest assets/manifest.json
```

Harus keluar **0 error, 0 warning**. (Portrait itu sudah ada di
manifest `main` setelah PR #11, jadi validator akan lolos.)

## Aturan kerja (sama seperti prompt sebelumnya)

- Kerja di branch **`ai2/narrative-fase1`** (branch yang sama).
  Push HANYA ke branch itu. Jangan sentuh `main`.
- Jangan sentuh engine (`scripts/`, `scenes/`, `tools/`), aset
  (`assets/art/`, `assets/manifest.json`), atau dokumen lead
  (`MASTER_PLAN.md`, `SCHEMA.md`, `TASK_ASSIGNMENT.json`, `TEAM.md`).
- Jangan buat PR — Lead yang membuat PR dan me-merge setelah review.
- Setelah selesai, beri tahu Rams bahwa Fix 02 sudah di-push.
  Lead akan review, lalu merge ke `main`.
