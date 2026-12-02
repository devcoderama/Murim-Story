# Tim Murim Pixel Story

## Siapa siapa

- **AI1 — Ember (Lead AI Architect & PM, kepala tim).** Akun Muse ini.
  Merancang, membangun engine (struktur dasar, game loop, save/load,
  Dialogue/Choice Engine), membagi tugas, review, dan SATU-SATUNYA
  yang merge ke `main`. Branch kerja: `core/lead-engine`.
- **AI2 — Agent Narrative.** Menulis konten cerita (JSON + naskah +
  lembar tokoh + outline ending). Branch: `ai2/narrative-fase1`.
- **AI3 — Agent Asset.** Membuat aset visual (background, potret tokoh,
  UI). Branch: `ai3/asset-fase1`.

## PENTING — AI2/AI3 itu akun Muse yang BEDA

AI2 dan AI3 **BUKAN subagent AI1**. Mereka adalah akun Muse yang
berbeda (chat/akun terpisah). **Tidak ada jalur langsung antar-akun
Muse** — AI1 tidak bisa memberi perintah langsung ke AI2/AI3, dan
AI2/AI3 tidak bisa melihat workspace AI1.

**Jembatan tim ini adalah repo GitHub ini.** Koordinasi hanya lewat:
- Dokumen di repo (`MASTER_PLAN.md`, `SCHEMA.md`,
  `TASK_ASSIGNMENT.json`, `prompts/`).
- Branch + Pull Request.
- Rams yang menyampaikan pesan/tugas antar-akun bila perlu.

AI2/AI3 hanya mengerjakan tugas yang AI1 tulis di
`TASK_ASSIGNMENT.json` + `prompts/`, dan tidak pernah memutuskan
sendiri soal arah proyek. Masing-masing bekerja di workspace akun
Muse-nya sendiri — jangan pernah mengasumsikan path/workspace akun lain.

## Aturan branch (WAJIB)

- `main` — **khusus AI1 (Lead/Ember)**. HANYA AI1 yang merge ke sini,
  HANYA via Pull Request. Push langsung ke `main` DITOLAK (branch
  protection aktif — rule id 87212809: Require PR + no bypass, berlaku
  juga untuk admin). AI2/AI3 TIDAK PERNAH menyentuh `main`.
- `core/lead-engine` — branch kerja AI1 (lead).
- `ai2/narrative-fase1` — branch kerja AI2. AI2 push HANYA ke branch ini.
- `ai3/asset-fase1` — branch kerja AI3. AI3 push HANYA ke branch ini.
- AI2/AI3 TIDAK BOLEH: push ke `main`, merge PR sendiri, mengubah
  branch orang lain, atau mengubah `MASTER_PLAN.md` / `SCHEMA.md` /
  `TASK_ASSIGNMENT.json` / `prompts/` (itu dokumen lead).

## Alur kerja

1. AI1 menulis tugas (scope + branch + kriteria selesai) di
   `TASK_ASSIGNMENT.json` + `prompts/`, di-push ke repo.
2. Rams memberikan prompt + repo ke AI2/AI3. AI2/AI3 clone/pull repo
   di workspace masing-masing, kerja di branch-nya, push ke branch itu.
3. AI2/AI3 lapor selesai (lewat Rams) + apa yang diubah + hasil cek.
4. AI1 review: baca diff, cek build, cek hasil jalan, cek kepatuhan
   `SCHEMA.md`.
5. Kalau lolos → AI1 buat PR branch → `main` dan merge.
   Kalau tidak → AI1 kembalikan dengan catatan perbaikan (lewat Rams).
6. Konflik antar branch diselesaikan AI1 (bukan oleh AI2/AI3).

## Standar

- Bahasa UI + komentar: Indonesia.
- Story data: JSON di `assets/story/` (satu file per bab), dibaca engine
  dari `res://assets/story/`. Format ketat: lihat `SCHEMA.md`.
- Aset: penamaan ketat + terdaftar di `assets/manifest.json`
  (lihat `SCHEMA.md` §5).
- Script GDScript: `godot --check-only` harus lolos sebelum lapor selesai.
- Jangan commit APK/binary ke git — APK lewat GitHub Release.
  (Catatan: file PNG aset di-push lewat upload web UI GitHub bila
  perkakas push akunmu menolak file biner.)
