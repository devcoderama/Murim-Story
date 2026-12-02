# Tim Murim Pixel Story

## Peran

- **Ember — Lead AI Architect & PM (kepala tim).** Merancang, membangun
  engine (struktur dasar, game loop, save/load, Dialogue/Choice Engine),
  membagi tugas, review, dan SATU-SATUNYA yang merge ke `main`.
  Branch kerja: `core/lead-engine`.
- **AI2 — Agent Narrative.** Menulis konten cerita (JSON + naskah +
  lembar tokoh + outline ending). Branch: `ai2/narrative-fase1`.
- **AI3 — Agent Asset.** Membuat aset visual (background, potret tokoh,
  UI). Branch: `ai3/asset-fase1`.

AI2 dan AI3 adalah subagent Ember — mereka hanya mengerjakan tugas yang
Ember berikan (lihat `TASK_ASSIGNMENT.json`), dan tidak pernah
memutuskan sendiri soal arah proyek.

## Aturan branch (WAJIB)

- `main` — **khusus AI1 (Lead/Ember)**. HANYA Ember yang merge ke sini,
  HANYA via Pull Request. Push langsung ke `main` DITOLAK (branch
  protection aktif — rule id 87212809: Require PR + no bypass, berlaku
  juga untuk admin). AI2/AI3 TIDAK PERNAH menyentuh `main`.
- `core/lead-engine` — branch kerja Ember (lead).
- `ai2/narrative-fase1` — branch kerja AI2. AI2 push HANYA ke branch ini.
- `ai3/asset-fase1` — branch kerja AI3. AI3 push HANYA ke branch ini.
- AI2/AI3 TIDAK BOLEH: push ke `main`, merge PR sendiri, mengubah
  branch orang lain, atau mengubah `MASTER_PLAN.md` / `SCHEMA.md` /
  `TASK_ASSIGNMENT.json` (itu dokumen lead).

## Alur kerja

1. Ember memberi tugas (scope + branch + kriteria selesai, di
   `TASK_ASSIGNMENT.json`).
2. AI2/AI3 kerja di branch-nya, push ke branch itu.
3. AI2/AI3 lapor selesai + apa yang diubah + hasil cek (build/test).
4. Ember review: baca diff, cek build, cek hasil jalan, cek kepatuhan
   `SCHEMA.md`.
5. Kalau lolos → Ember buat PR branch → `main` dan merge.
   Kalau tidak → Ember kembalikan dengan catatan perbaikan.
6. Konflik antar branch diselesaikan Ember (bukan oleh AI2/AI3).

## Standar

- Bahasa UI + komentar: Indonesia.
- Story data: JSON di `assets/story/` (satu file per bab), dibaca engine
  dari `res://assets/story/`. Format ketat: lihat `SCHEMA.md`.
- Aset: penamaan ketat + terdaftar di `assets/manifest.json`
  (lihat `SCHEMA.md` §5).
- Script GDScript: `godot --check-only` harus lolos sebelum lapor selesai.
- Jangan commit APK/binary ke git — APK lewat GitHub Release.
