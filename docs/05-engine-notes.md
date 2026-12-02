# Catatan Engine (AI1/Lead)

Dokumen ini menjelaskan cara kerja engine Murim Pixel Story untuk AI2/AI3
(agar tahu apa yang engine harapkan dari data mereka) dan untuk Lead
(agar tahu cara menguji dan merilis).

## Arsitektur

```text
scripts/
  game_state.gd     — Karma/Align/flag/rel/progres + save/load (user://save.json)
  story_loader.gd   — muat + validasi JSON cerita (SCHEMA §6)
  asset_resolver.gd — id aset -> Texture2D (null bila belum ada; UI fallback)
  main.gd           — controller: Menu -> Dialog/Pilihan -> Ending -> Galeri
  ui/
    theme.gd            — warna + helper tombol/label/panel
    main_menu_view.gd   — Permainan Baru / Lanjutkan / Galeri Ending
    path_select_view.gd — 3 kartu alur (TIDAK dipakai di Fase 1, lihat di bawah)
    dialogue_view.gd    — latar + potret + kotak dialog (ketuk untuk lanjut)
    choice_view.gd      — tombol pilihan (2–4)
    ending_view.gd      — layar ending
    gallery_view.gd     — daftar ending yang sudah terbuka
tools/
  check_story.py    — validator Python (SCHEMA §6), tanpa butuh Godot
  test_engine.gd    — tes headless end-to-end (SceneTree)
  test_fixture/     — DATA TES minimal (BUKAN konten cerita AI2)
```

## Aturan penting

- **Cerita tidak pernah di-hardcode.** Engine hanya membaca
  `res://assets/story/` (satu JSON per bab). Bila folder kosong, menu
  menampilkan "Cerita belum tersedia" dan game tetap jalan.
- **Manifest aset opsional saat jalan.** Bila `assets/manifest.json`
  belum ada (AI3 belum menyerahkan aset), loader memberi warning dan
  UI memakai fallback (warna latar / tanpa potret). Bila manifest ADA,
  semua id `bg`/`portrait` wajib terdaftar (validasi ketat).
- **Latar judul + ikon (AI3 Fix 03, Lead yang memasang).** Menu utama
  memakai `bg_title` (dari manifest, via `AssetResolver.resolve_bg`)
  sebagai latar, dengan bayangan gelap 0.35 di atasnya supaya teks
  tetap terbaca; bila `bg_title` tidak ada, menu kembali ke warna
  polos. `main.gd` mengisi `MainMenuView.title_bg` SEBELUM `_show()`
  (supaya `_ready()` melihatnya). Ikon aplikasi `icon.png` (root
  proyek, BUKAN di manifest) dipasang di `project.godot`
  (`config/icon`); export Android memakainya sebagai ikon APK.
- **Alur dipilih DI DALAM cerita** (pilihan akhir prolog, `next` lintas
  file ke `ch1-<alur>:s1`) — bukan di layar Pilih Alur. Permainan Baru
  langsung mulai dari prolog. `path_select_view.gd` tidak dipakai di
  Fase 1 (dipertahankan untuk quick-start Fase 2, atau dihapus bila
  tidak terpakai).
- **Path bias diterapkan engine** saat pertama kali masuk bab
  non-shared (Ortodoks +10 / Unortodoks 0 / Demonic −10) — bukan oleh
  data cerita. Data cerita JANGAN menaruh `align` bias itu di `set`
  pilihan akhir prolog (akan dobel). Dijaga `state.path` kosong supaya
  bias hanya sekali, dan tidak diterapkan lagi saat "Lanjutkan".
- **Scene `set` diterapkan saat scene dimasuki; `set` pilihan saat
  pilihan dipilih.** Scene yang syaratnya (`requires`) tidak terpenuhi
  dilewati ke `next` tanpa menerapkan `set`-nya. Pilihan yang syaratnya
  tidak terpenuhi disembunyikan.
- **Ending fallback (SCHEMA §4).** Bila syarat ending tidak terpenuhi,
  engine mencari scene ending fallback alur itu (Ortodoks `gugur`,
  Unortodoks `dikhianati`, Demonic `hancur`) **di file yang sama** dan
  menampilkan scene itu. Bila datanya belum ada (Fase 2), engine
  menampilkan ending yang tercapai dan menulis warning ke log.
- **Save otomatis** tiap kali masuk scene + tiap ending terbuka.
  Format: JSON `user://save.json` (lihat `GameState.to_dict()`).

## Cara menguji

```bash
# Validator cerita (Python, tanpa Godot):
python3 tools/check_story.py assets/story --manifest assets/manifest.json
# Tes engine headless (butuh Godot 4.4 di ~/workspace/tools/godot/):
HOME=/home/hatch ~/workspace/tools/godot/Godot_v4.4-stable_linux.x86_64 \
  --headless --path . -s tools/test_engine.gd
# Cek sintaks tiap script:
godot --headless --path . --check-only --script scripts/main.gd
```

Tes headless memakai `tools/test_fixture/` (2 file, 7 scene) dan
menguji: loader + validasi, bias alur, `set`/`requires`, clamp,
save/load roundtrip, resolver tanpa aset, alur main end-to-end
(prolog → pilihan → lintas file → ending tercapai), penetapan alur dari
bab + bias sekali, filter pilihan mustahil, lewati scene, dan jalur
fallback ending. Keluar 0 bila lolos (39 checks).

## Cara export APK (debug)

```bash
# Pastikan folder builds/android/ ada, lalu:
HOME=/home/hatch PATH=~/workspace/android-build/jdk-17/bin:$PATH \
  godot --headless --path . --export-debug "Android" builds/android/murim-story-debug.apk
```

Preset: `export_presets.cfg` — package `com.devcoderama.murimstory`,
versionName `0.1.0-fase1`, versionCode 1. APK debug memakai keystore
debug VM (bukan keystore rilis SubSenpai). Verifikasi seperti biasa:
`apksigner verify --print-certs` + `aapt dump badging` + cek log export
bebas `SCRIPT ERROR|Parse Error|Failed to load`.
