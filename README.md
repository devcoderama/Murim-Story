# Murim Pixel Story

Game cerita Murim — Godot 4, portrait, pixel art. **Beda dengan
Murim-WorldBox** (sandbox simulasi dunia): di sini kamu memainkan SATU
tokoh lewat cerita bercabang.

## 3 alur, ending berbeda-beda

Setelah prolog (sama untuk semua), kamu memilih jalan hidup tokohmu:

- **Ortodoks** — masuk aliansi sekte lurus (Shaolin, Wudang, Emei, ...).
  Keadilan, kehormatan, tugas sekte. Konflik: keadilan vs belas kasih.
- **Unortodoks** — jalan abu-abu: pengembara, tentara bayaran, kode
  pribadi, tanpa sekte. Konflik: kebebasan vs rasa memiliki.
- **Demonic** — masuk kultus iblis, ilmu iblis, jalan kekuasaan.
  Konflik: kekuatan vs kemanusiaan.

Tiap alur punya **3 ending** (total 9), ditentukan sistem
**Karma / Alignment** + flag + hubungan + pilihan kunci.

Detail desain: `docs/01-story-design.md`. Rencana + kontrak + tugas:
`MASTER_PLAN.md`, `SCHEMA.md`, `TASK_ASSIGNMENT.json`.

## Fase 1 (slice playable)

- Engine (Lead/Ember): dialog + pilihan + Karma/Alignment + save/load
  (JSON), layar pilih alur, framework ending.
- Konten (AI2 Narrative): prolog + Bab 1 tiap alur + 1 ending per alur
  (3 ending).
- Aset (AI3 Asset): background + potret tokoh + UI prolog/Bab 1.
- Sisa ending (2 lagi per alur) menyusul di Fase 2.

## Jalanin

Buka proyek di Godot 4.4 (`gl_compatibility`, portrait 720×1280),
jalankan `scenes/main.tscn`. Export Android pakai preset `Android`
(`export_presets.cfg`, menyusul di Fase 1) — package
`com.devcoderama.murimstory`.

## Tim

Lihat `TEAM.md` — Ember Lead AI Architect & PM, AI2 Agent Narrative,
AI3 Agent Asset. Merge ke main hanya oleh kepala tim via PR.
