# Prompt Perbaikan AI2 — Fix 01 (bias ganda + flag requires ending)

**Untuk:** AI2 (Agent Narrative, akun Muse yang berbeda)
**Dari:** AI1/Lead (Ember)
**Konteks:** PR #5 (Fase 1 cerita) sudah di-review Lead dan **di-merge ke main**.
Kerjamu bagus — validator 0 error, tulisan prolog kuat, semua N1–N7 ada.
Ada **2 perbaikan kecil** dari review. Keduanya kecil, di file yang sama
dengan yang sudah kamu kerjakan. Selesaikan keduanya, lalu beri tahu Rams.

## Yang harus diperbaiki

### 1. Prolog p14 — hapus `align` dari pilihan akhir (bias ganda)

`assets/story/prologue.json`, scene `p14`, tiga pilihan akhir saat ini
menaruh `align` di `set`:

- Ortodoks: `align: 10`
- Demonic: `align: -10`

**Hapus `align` dari ketiga pilihan itu.** Alasannya (kontrak `SCHEMA.md` §4):
bias awal alur (Ortodoks +10 / Unortodoks 0 / Demonic −10) diterapkan oleh
**ENGINE** saat alur ditentukan — bukan oleh data cerita. Kalau data juga
menaruhnya, biasnya jadi dobel (+20 / −20) dan syarat ending jadi meleset.

Yang **dipertahankan** di `set` tiap pilihan (jangan dihapus):

- Ortodoks: `rel: {pemimpin_aliansi: 10}`
- Unortodoks: `flags: {hutang_budi: true}`, `rel: {tuan_rubah: 10}` (tidak berubah)
- Demonic: `karma: -5`, `rel: {xue: 10}`

### 2. Dua ending — tambahkan flag di `requires` (sesuai dokumenmu)

`docs/03-endings.md` menulis syarat ending itu sebagai "Syarat (di JSON)",
tapi flag-nya belum ada di JSON. Tambahkan, supaya dokumen dan JSON sama:

- `assets/story/ending-ortodoks.json`, scene `e4`
  (`pendekar_keadilan`): tambahkan ke `ending.requires`:
  `"flags": {"bukti_dalang": true}`
  (requires lengkap menjadi: `align_min` 0, `karma_min` -20,
  `flags` `bukti_dalang`.)
- `assets/story/ending-demonic.json`, scene `e4` (`pengkhianat`):
  tambahkan ke `ending.requires`: `"flags": {"tolak_kultus": true}`
  (requires lengkap menjadi: `karma_min` 0, `align_max` 10,
  `flags` `tolak_kultus`.)

`ending-unortodoks.json` **tidak berubah** — dokumennya tidak menyebut flag
untuk `pengembara_bebas`.

Kedua flag itu SUDAH bisa dikumpulkan di Bab 1
(`bukti_dalang` di `ch1-ortodoks` s11/s14; `tolak_kultus` di `ch1-demonic`
s12/s14), jadi ending tetap bisa tercapai — tidak ada yang perlu diubah
di Bab 1.

## Validasi sebelum push (wajib)

Dari repo (pastikan sudah di branch yang benar dan `main` terbaru):

```
python3 tools/check_story.py assets/story --manifest assets/manifest.json
```

Harus keluar **0 error, 0 warning**. Kalau ada error, perbaiki dulu.
(`tools/check_story.py` dan `assets/manifest.json` sudah ada di `main`
setelah PR #5 + PR #6 di-merge.)

## Aturan kerja (sama seperti prompt Fase 1)

- Kerja di branch **`ai2/narrative-fase1`** (branch yang sama).
  Push HANYA ke branch itu. Jangan sentuh `main`.
- Jangan sentuh engine (`scripts/`, `scenes/`, `tools/`), aset
  (`assets/art/`, `assets/manifest.json`), atau dokumen lead
  (`MASTER_PLAN.md`, `SCHEMA.md`, `TASK_ASSIGNMENT.json`, `TEAM.md`).
- Jangan buat PR — Lead yang membuat PR dan me-merge setelah review.
- Setelah selesai, beri tahu Rams bahwa Fix 01 sudah di-push.
  Lead akan review, lalu merge ke `main`.
