extends Control
## Root controller Murim Pixel Story (AI1/Lead).
## Alur: Menu -> Dialog/Pilihan -> Ending -> Galeri. Alur (path) dipilih
## DI DALAM cerita — pilihan akhir prolog (p14) — bukan di layar terpisah.
## Engine menentukan alur + menerapkan bias saat pertama kali masuk bab
## non-shared (lihat _show_scene). Cerita dibaca dari res://assets/story/
## (BUKAN hardcode) via StoryLoader. Save otomatis tiap scene
## (user://save.json) supaya "Lanjutkan" jalan.

const STORY_DIR := "res://assets/story"
const MANIFEST_PATH := "res://assets/manifest.json"

var _loader: StoryLoader
var _resolver: AssetResolver
var _state: GameState
var _view: Control
var _dialogue: DialogueView
var _choices: ChoiceView
var _current_scene: Dictionary = {}
var _current_file: String = ""
var _showing_choices: bool = false
var _already_fallback: bool = false


func _ready() -> void:
	_loader = StoryLoader.new()
	_loader.load_all(STORY_DIR, MANIFEST_PATH)
	for e in _loader.errors:
		push_error("STORY ERROR: %s" % e)
	for w in _loader.warnings:
		print("STORY WARN: %s" % w)
	_resolver = AssetResolver.new()
	_resolver.setup(_loader.manifest)
	_state = GameState.new()
	_show_menu()


func _show(view: Control) -> void:
	_clear_game_views()
	if _view != null:
		_view.queue_free()
	_view = view
	add_child(view)


func _clear_game_views() -> void:
	# DialogueView + ChoiceView DIPAKAI ULANG (bukan dibuat baru tiap
	# scene): membuat baru tiap scene + queue_free (tertunda sampai akhir
	# frame) meninggalkan DUA view di tree dalam satu frame — keduanya
	# menerima gui_input sehingga satu ketuk melompat 2 scene, dan
	# penjaga anti-dobel di DialogueView tidak bekerja karena tiap
	# advance memakai instance baru (bug 2 Des 09:21). Di sini cukup
	# disembunyikan; _ensure_* membuat instance-nya sekali saja.
	if _dialogue != null:
		_dialogue.visible = false
	if _choices != null:
		_choices.visible = false
	_showing_choices = false


func _ensure_dialogue() -> void:
	if _dialogue != null:
		return
	_dialogue = DialogueView.new()
	_dialogue.advance_requested.connect(_on_advance)
	_dialogue.back_to_menu.connect(_show_menu)
	add_child(_dialogue)


func _ensure_choices() -> void:
	if _choices != null:
		return
	_choices = ChoiceView.new()
	_choices.choice_selected.connect(_on_choice_selected)
	add_child(_choices)


func _show_menu() -> void:
	_state = GameState.new()
	var warn := ""
	if _loader.chapters.is_empty():
		warn = "Cerita belum tersedia — AI2 belum menyerahkan konten."
	elif not _loader.errors.is_empty():
		warn = "Data cerita bermasalah (%d error) — lihat log." % _loader.errors.size()
	var v := MainMenuView.new()
	v.title_bg = _resolver.resolve_bg("bg_title")
	_show(v)
	v.setup(GameState.save_exists(), warn)
	v.new_game.connect(_on_new_game)
	v.continue_game.connect(_on_continue)
	v.open_gallery.connect(_show_gallery)


func _on_new_game() -> void:
	# Permainan baru langsung mulai dari prolog. Alur dipilih pemain di
	# pilihan akhir prolog (di dalam cerita), bukan di layar Pilih Alur —
	# layar itu dihapus dari alur karena akan memaksa pemain memilih dua
	# kali (sekali di menu, sekali di cerita). Lihat _show_scene untuk
	# penetapan alur + bias.
	_state.reset()
	_state.started = true
	_already_fallback = false
	if not _loader.chapters.has("prologue"):
		_show_info("Cerita belum tersedia — file prologue.json belum ada.")
		return
	_show_scene("prologue", _loader.first_scene_id("prologue"))


func _on_continue() -> void:
	var s := GameState.load_saved()
	if s == null or s.current_file.is_empty():
		_show_menu()
		return
	_state = s
	_already_fallback = false
	_show_scene(_state.current_file, _state.current_scene)


func _show_scene(file_id: String, scene_id: String) -> void:
	var scene: Dictionary = _loader.get_scene(file_id, scene_id)
	if scene.is_empty():
		_show_info("Scene tidak ditemukan: %s:%s" % [file_id, scene_id])
		return
	# Lewati scene yang syaratnya tidak terpenuhi (tanpa menerapkan set-nya).
	var guard := 0
	while guard < 20:
		guard += 1
		if _state.check_requires(scene.get("requires", {})):
			break
		if not scene.has("next"):
			_show_info("Scene %s:%s syaratnya tidak terpenuhi dan tidak ada next." % [file_id, scene_id])
			return
		var r: Array = _loader.resolve_next(file_id, str(scene["next"]))
		file_id = r[0]
		scene_id = r[1]
		scene = _loader.get_scene(file_id, scene_id)
		if scene.is_empty():
			_show_info("Scene tidak ditemukan: %s:%s" % [file_id, scene_id])
			return
	if guard >= 20:
		_show_info("Terlalu banyak scene dilewati — periksa data cerita.")
		return
	_current_file = file_id
	_current_scene = scene
	_state.current_file = file_id
	_state.current_scene = scene_id
	# Penetapan alur: saat pertama kali masuk bab non-shared (ch1-*),
	# alur ditentukan dari field "path" bab itu dan bias alur diterapkan
	# SEKALI (SCHEMA §4: Ortodoks +10 / Unortodoks 0 / Demonic -10).
	# Dijaga state.path kosong supaya tidak diterapkan dua kali, dan
	# tidak diterapkan lagi saat "Lanjutkan" (path sudah tersimpan).
	if _state.path.is_empty():
		var ch: Dictionary = _loader.chapters.get(file_id, {})
		var ch_path := str(ch.get("path", "shared"))
		if ch_path != "shared":
			_state.apply_path_bias(ch_path)
	_state.apply_set(scene.get("set", {}))
	_state.save()

	_clear_game_views()
	if _view != null:
		_view.queue_free()
		_view = null
	_ensure_dialogue()
	_dialogue.visible = true
	_dialogue.show_scene(
		scene,
		_resolver.resolve_bg(str(scene.get("bg", ""))),
		_resolver.resolve_portrait(str(scene.get("portrait", ""))),
		_state
	)

	if scene.has("choices"):
		var visible: Array = []
		var all_choices: Array = scene["choices"]
		for i in all_choices.size():
			var c: Dictionary = all_choices[i]
			if _state.check_requires(c.get("requires", {})):
				visible.append({"index": i, "text": str(c.get("text", ""))})
		if visible.is_empty():
			if scene.has("next"):
				var r2: Array = _loader.resolve_next(file_id, str(scene["next"]))
				_show_scene(r2[0], r2[1])
			else:
				_show_info("Semua pilihan tersembunyi (syarat tidak terpenuhi).")
			return
		_showing_choices = true
		_ensure_choices()
		_choices.visible = true
		_choices.show_choices(visible)


func _on_advance() -> void:
	if _showing_choices:
		return
	if _current_scene.is_empty():
		return
	if _current_scene.has("ending"):
		_enter_ending(_current_scene)
		return
	if _current_scene.has("next"):
		var r: Array = _loader.resolve_next(_current_file, str(_current_scene["next"]))
		_show_scene(r[0], r[1])
		return
	_show_menu()


func _on_choice_selected(index: int) -> void:
	var all_choices: Array = _current_scene.get("choices", [])
	if index < 0 or index >= all_choices.size():
		return
	var c: Dictionary = all_choices[index]
	_state.apply_set(c.get("set", {}))
	var r: Array = _loader.resolve_next(_current_file, str(c.get("next", "")))
	_show_scene(r[0], r[1])


func _enter_ending(scene: Dictionary) -> void:
	var e: Dictionary = scene["ending"]
	# Syarat ending tidak terpenuhi -> pakai ending fallback alur itu.
	# Fallback dicari sebagai scene ending lain di file yang sama; bila
	# belum ada datanya (Fase 2), tampilkan ending yang tercapai saja.
	if not _already_fallback and not _state.check_requires(e.get("requires", {})):
		var fb_id: String = _loader.get_fallback_ending_id(str(e.get("path", "")))
		var fb_scene: Dictionary = _loader.find_ending_scene(_current_file, fb_id)
		if not fb_scene.is_empty():
			_already_fallback = true
			_show_scene(_current_file, str(fb_scene["id"]))
			return
		push_warning("Ending fallback '%s' belum ada datanya — tampilkan ending tercapai." % fb_id)
	_already_fallback = false
	_state.record_ending(str(e.get("path", "")), str(e.get("id", "")), str(e.get("title", "")))
	_state.save()
	var v := EndingView.new()
	_show(v)
	v.show_ending(e)
	v.open_gallery.connect(_show_gallery)
	v.back_to_menu.connect(_show_menu)


func _show_gallery() -> void:
	var items: Array = []
	var saved := GameState.load_saved()
	if saved != null:
		for e in saved.unlocked_endings:
			var text := "(teks tidak ditemukan)"
			var sc: Dictionary = _loader.find_ending_scene("ending-" + str(e["path"]), str(e["id"]))
			if not sc.is_empty():
				text = str(sc["ending"].get("text", text))
			items.append({"path": e["path"], "id": e["id"], "title": e["title"], "text": text})
	var v := GalleryView.new()
	_show(v)
	v.show_gallery(items)
	v.back_to_menu.connect(_show_menu)


func _show_info(text: String) -> void:
	var panel := PanelContainer.new()
	UiTheme.full_rect(panel)
	panel.add_theme_stylebox_override("panel", UiTheme.panel_style())
	# CenterContainer (bukan PRESET_CENTER pada VBox): preset itu
	# mempertahankan rect 0x0 saat dipanggil sebelum anak ditambah,
	# sehingga konten menempel di atas layar (bug 2 Des 09:21).
	var center := CenterContainer.new()
	UiTheme.full_rect(center)
	panel.add_child(center)
	var vbox := VBoxContainer.new()
	vbox.custom_minimum_size = Vector2(560, 0)
	vbox.add_theme_constant_override("separation", 16)
	center.add_child(vbox)
	var label := UiTheme.make_label(text, 24, UiTheme.COL_TEXT)
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	vbox.add_child(label)
	var back_btn := UiTheme.make_button("Kembali ke Menu", 22)
	back_btn.pressed.connect(_show_menu)
	vbox.add_child(back_btn)
	_show(panel)
