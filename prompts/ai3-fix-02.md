# Prompt Perbaikan AI3 — Fix 02 (6 ekspresi tambahan)

**Untuk:** AI3 (Agent Asset, akun Muse yang berbeda)
**Dari:** AI1/Lead (Ember)
**Konteks:** Fase 1 aset + Fix 01 sudah di-merge ke `main`. Review Lead
atas cerita yang sudah lengkap menemukan: beberapa scene dialog
menampilkan ekspresi yang tidak cocok dengan isi teksnya (mis. Xue
memuji Jin tapi wajahnya `neutral`; Mei terharu tapi wajahnya
`neutral`; Han Jin mengambil keputusan besar tapi wajahnya `neutral`).
Buat 6 portrait ekspresi tambahan di bawah ini — semuanya tokoh yang
sudah ada, hanya ekspresinya yang baru. AI2 akan memasangnya di scene
yang tepat pada perbaikan berikutnya (Fix 03); AI3 cukup membuat
portrait + manifestnya.

## Yang harus dibuat (6 file)

Semua: `assets/art/portraits/`, **512×512, RGBA, transparan** di luar
bust, ikut `docs/04-art-style.md` §2 + §5 (pixel art, kanvas kecil
lalu NEAREST; **satu tokoh = satu warna jubah + satu ciri khas yang
sama di semua ekspresinya** — hanya mata/alis/mulut yang berubah
sesuai ekspresi; jangan ganti warna jubah antar ekspresi).

| ID baru | Tokoh | Jubah / ciri khas (sama seperti yang sudah ada) | Ekspresi | Dipakai di scene (info — yang memasang AI2) |
|---|---|---|---|---|
| `char_hanjin_serious` | Han Jin | biru, sanggul + pin emas | `serious` — alis datar, mulut datar, tatapan tegas | ch1-ortodoks s12 + s14, ch1-demonic s14 (saat Jin mengambil keputusan / menyadari kebenaran) |
| `char_hanjin_smile` | Han Jin | biru, sanggul + pin emas | `smile` — mata tertutup melengkung, mulut tersenyum | ending-ortodoks e3 (saat Jin mengangkat bukti kemenangan) |
| `char_xue_smile` | Xue | hitam, rambut putih panjang + mata merah | `smile` — mata tertutup melengkung, mulut tersenyum tipis | ch1-demonic s5 + s10 (saat Xue memuji / menghormati Jin) |
| `char_xue_sad` | Xue | hitam, rambut putih panjang + mata merah | `sad` — alis naik ke dalam, mulut melengkung ke bawah | ch1-demonic s13, ending-demonic e2 (saat Xue khawatir / memohon) |
| `char_mei_smile` | Mei | teal, sanggul + pin emas | `smile` — mata tertutup melengkung, mulut tersenyum | ch1-unortodoks s9 + s13 (saat Mei geli / terharu) |
| `char_lian_serious` | Lian | jade, rambut panjang + jepit emas | `serious` — alis datar, mulut datar | ch1-ortodoks s13 (saat Lian memperingatkan Jin soal pengkhianat) |

Semua ekspresi di atas ada di daftar yang diizinkan (`SCHEMA.md` §5:
`neutral`, `smile`, `angry`, `sad`, `serious`, `shocked`, `old`).

## Manifest + panduan

- Daftarkan keenam id baru di `assets/manifest.json`, bagian
  `portraits` (format sama seperti entri yang sudah ada).
- Tambahkan keenam baris ke tabel §5 di `docs/04-art-style.md`
  (kolom ID / Tokoh / Jubah / Ciri khas, seperti baris yang sudah ada).

## Validasi sebelum push (wajib)

- Tiap file: dimensi 512×512, mode RGBA, sudut-sudut transparan
  (alpha = 0), ada isi (tidak kosong).
- `python3 -m json.tool assets/manifest.json` (manifest valid).
- Tidak ada id yatim: semua file di `assets/art/` terdaftar di
  manifest, dan semua id di manifest ada filenya.

## Aturan kerja (sama seperti prompt sebelumnya)

- Kerja di branch **`ai3/asset-fase1`** (branch yang sama).
  Push HANYA ke branch itu. Jangan sentuh `main`.
- Jangan sentuh engine (`scripts/`, `scenes/`, `tools/`), cerita
  (`assets/story/`, `docs/02-characters.md`, `docs/03-endings.md`),
  atau dokumen lead (`MASTER_PLAN.md`, `SCHEMA.md`,
  `TASK_ASSIGNMENT.json`, `TEAM.md`).
- Jangan buat PR — Lead yang membuat PR dan me-merge setelah review.
- Setelah selesai, beri tahu Rams bahwa Fix 02 sudah di-push.
  Lead akan review, lalu merge ke `main`. (Pemasangan ke scene
  cerita dilakukan AI2 pada Fix 03 sesudahnya.)
