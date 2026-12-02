# MASTER_PLAN.md — Murim Pixel Story

Game cerita Murim (Godot 4, portrait 720×1280, pixel art). **Beda dengan
Murim-WorldBox** (sandbox simulasi dunia): di sini satu tokoh, satu
cerita bercabang, 3 alur dengan ending berbeda-beda.

- Repo: `devcoderama/Murim-Story` (public).
- Engine: **Godot 4** (dipilih lead; Flutter Flame jadi alternatif bila
  Rams meminta — sejauh ini Godot karena pipeline APK + pixel art sudah
  terbukti di Murim-WorldBox 2D).
- Judul game: **Murim Pixel Story**. Package Android:
  `com.devcoderama.murimstory`.

## Visi

Pemain hidup sebagai **Han Jin** (17 th, murid Sekte Pedang Awan).
Sektenya dibakar, Gurunya dibunuh pasukan bertopeng. Jin selamat dan
memilih jalan hidupnya. Misteri "siapa dalang pembantaian" adalah benang
merah — tiap alur mengungkap kebenaran yang berbeda.

## 3 alur (dipilih di akhir prolog)

| Alur | Jalan | Konflik inti | Tokoh kunci |
|---|---|---|---|
| Ortodoks | Aliansi sekte lurus | Keadilan vs belas kasih; dalang bersembunyi di dalam aliansi | Pemimpin Aliansi, Lian, Feng |
| Unortodoks | Dunia abu-abu, tanpa sekte | Kebebasan vs keterikatan; tiap pekerjaan ada harga moril | Tuan Rubah, Mei, Dao |
| Demonic | Kultus iblis, ilmu iblis | Kekuatan vs kemanusiaan; ilmu memakan pemakai | Xue, Mo, Tetua Kultus |

Tiap alur **3 ending (total 9)**. Detail: `docs/01-story-design.md`,
`docs/03-endings.md`.

## Karma / Alignment (sistem inti)

- **Karma** −100 (kejam/egois) s.d. +100 (welas asih/baik). Mulai 0.
- **Alignment** −100 (Demonic) s.d. +100 (Righteous). Mulai 0.
  Pilih alur memberi bias awal: Ortodoks +10, Unortodoks 0, Demonic −10.
- Pilihan mengubah karma/align + flag + hubungan + (kadang) realm.
- **Ending ditentukan oleh**: alur + rentang alignment + ambang karma +
  flag kunci + hubungan tokoh. Engine menegakkan syarat ending (lihat
  `SCHEMA.md`); penulis cerita mengarahkan pemain ke ending lewat
  pilihan + `requires`.

## Arsitektur

- **Cerita = data, bukan kode.** Semua naskah di `assets/story/*.json`,
  dibaca parser fleksibel (`res://assets/story/`). JANGAN hardcode
  cerita di `.gd`. Satu file JSON = satu bab.
- **Engine (lead)**: story loader + validator, dialogue UI (nama + teks
  + tap lanjut), choice UI (tombol, `requires`, terapkan `set`), flags /
  karma / alignment store, save/load JSON (`user://`), layar pilih alur,
  layar ending + galeri ending, menu utama (Baru / Lanjutkan / Galeri).
- **Aset (AI3)**: background, potret tokoh, UI — PNG, penamaan ketat
  di `SCHEMA.md`, terdaftar di `assets/manifest.json`.
- **Narasi (AI2)**: konten cerita JSON + lembar tokoh + outline ending.

## Fase

- **Fase 1 (berjalan)**: engine + prolog + Bab 1 tiap alur + 1 ending
  per alur (Ortodoks: Pendekar Keadilan; Unortodoks: Pengembara Bebas;
  Demonic: Pengkhianat) + aset prolog/Bab 1 + APK debug pertama.
- **Fase 2**: 2 ending tersisa per alur (total 9) + Bab 2–3 tiap alur +
  aset lanjutan + musik/SFX.
- **Fase 3**: polish (efek, animasi potret, galeri lengkap) + rilis.

## Tim & alur kerja (lihat `TEAM.md`)

- **Ember (Lead AI Architect & PM)**: arsitektur, engine, `MASTER_PLAN.md`,
  `SCHEMA.md`, `TASK_ASSIGNMENT.json`, review, merge. Branch kerja:
  `core/lead-engine`.
- **AI2 (Agent Narrative)**: konten cerita. Branch: `ai2/...`.
- **AI3 (Agent Asset)**: aset visual. Branch: `ai3/...`.
- Aturan: AI2/AI3 TIDAK BOLEH push ke `main` dan TIDAK BOLEH merge.
  Semua masuk `main` HANYA lewat PR yang di-review + di-merge Ember.
  (Branch protection `main` menunggu konfirmasi sudo GitHub Rams.)
