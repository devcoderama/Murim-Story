# Tim Murim Story

## Peran

- **Ember — kepala tim.** Merancang, membagi tugas, review, dan SATU-SATUNYA
  yang merge ke `main`.
- **AI2 — anak buah (engine).** Membangun sistem game di Godot.
- **AI3 — anak buah (cerita).** Menulis konten cerita (data + naskah).

AI2 dan AI3 adalah subagent Ember — mereka hanya mengerjakan tugas yang
Ember berikan, dan tidak pernah memutuskan sendiri soal arah proyek.

## Aturan branch (W AJIB)

- `main` — HANYA Ember yang merge ke sini, HANYA via Pull Request.
  Push langsung ke `main` DITOLAK (branch protection aktif).
- `ai2/<nama-tugas>` — branch kerja AI2. AI2 push HANYA ke branch ini.
- `ai3/<nama-tugas>` — branch kerja AI3. AI3 push HANYA ke branch ini.
- AI2/AI3 TIDAK BOLEH: push ke `main`, merge PR sendiri, atau mengubah
  branch orang lain.

## Alur kerja

1. Ember memberi tugas (scope + branch + kriteria selesai).
2. AI2/AI3 kerja di branch-nya, push ke branch itu.
3. AI2/AI3 lapor selesai + apa yang diubah + hasil cek (build/test).
4. Ember review: baca diff, cek build, cek hasil jalan.
5. Kalau lolos → Ember buat PR branch → `main` dan merge.
   Kalau tidak → Ember kembalikan dengan catatan perbaikan.
6. Konflik antar branch diselesaikan Ember (bukan oleh AI2/AI3).

## Standar

- Bahasa UI + komentar: Indonesia.
- Story data: JSON di `data/story/` (satu file per bab), dibaca engine.
- Script GDScript: `godot --check-only` harus lolos sebelum lapor selesai.
- Jangan commit APK/binary ke git — APK lewat GitHub Release.
