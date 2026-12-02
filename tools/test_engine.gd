extends SceneTree
## Tes headless engine (AI1/Lead). Jalankan:
##   godot --headless --path . -s tools/test_engine.gd
## Menguji loader, GameState, resolver, dan alur main.gd end-to-end
## memakai DATA TES di tools/test_fixture/ (BUKAN konten cerita AI2).
## Keluar 0 bila semua lolos, 1 bila ada yang gagal.
##
## Dua fase: _initialize() menjalankan tes logika murni (tanpa scene
## tree); _process() frame pertama menjalankan tes integrasi main.gd —
## karena _ready() node baru hanya jalan setelah tree aktif, bukan saat
## _initialize().
##
## Alur yang diuji = alur sebenarnya: permainan baru mulai dari prolog,
## alur dipilih di pilihan akhir prolog (data), engine menentukan alur +
## menerapkan bias SEKALI saat masuk bab non-shared.

var _failures: Array = []
var _passes: int = 0
var _phase: int = 0


func _initialize() -> void:
	_run_unit()
	_phase = 1


func _process(_delta: float) -> bool:
	if _phase == 1:
		_phase = 2
		_run_integration()
		_finish()
	return true


func _finish() -> void:
	DirAccess.remove_absolute("user://save.json")
	if _failures.is_empty():
		print("ALL TESTS PASSED (%d checks)" % _passes)
		quit(0)
	else:
		for f in _failures:
			print("FAIL: %s" % f)
		print("FAILURES: %d (passes: %d)" % [_failures.size(), _passes])
		quit(1)


func _check(test_name: String, cond: bool) -> void:
	if cond:
		_passes += 1
		print("PASS: %s" % test_name)
	else:
		_failures.append(test_name)


func _run_unit() -> void:
	# --- 1. StoryLoader (fixture, tanpa manifest) ---
	var loader := StoryLoader.new()
	var ok: bool = loader.load_all("res://tools/test_fixture/story", "res://tools/test_fixture/manifest.json")
	_check("loader: fixture lolos tanpa error", ok and loader.errors.is_empty())
	_check("loader: warning manifest tidak ada", loader.warnings.size() > 0)
	_check("loader: 2 bab termuat", loader.chapters.size() == 2)
	_check("loader: resolve next lintas file", loader.resolve_next("prologue", "ch1-ortodoks:s1") == ["ch1-ortodoks", "s1"])
	_check("loader: temukan scene ending fallback", not loader.find_ending_scene("ch1-ortodoks", "gugur").is_empty())
	_check("loader: fallback ortodoks = gugur", loader.get_fallback_ending_id("ortodoks") == "gugur")
	# --- 1b. Helper resolusi ending (baru, 2 Des) ---
	_check("loader: ch1-ortodoks adalah file ending", loader.is_ending_file("ch1-ortodoks"))
	_check("loader: prologue bukan file ending", not loader.is_ending_file("prologue"))
	_check("loader: 3 scene ending di fixture", loader.get_ending_nodes("ch1-ortodoks").size() == 3)
	_check("loader: awal rantai ending terbaik = s0b", loader.get_ending_chain_start("ch1-ortodoks", "s4") == "s0b")
	_check("loader: awal rantai ending tengah = s1", loader.get_ending_chain_start("ch1-ortodoks", "s2") == "s1")
	_check("loader: awal rantai ending fallback = s3", loader.get_ending_chain_start("ch1-ortodoks", "s3") == "s3")

	# --- 2. GameState ---
	var st := GameState.new()
	st.apply_path_bias("ortodoks")
	_check("state: bias ortodoks +10", st.align == 10)
	st.apply_set({"karma": 5, "flags": {"pegang_tangan": true}, "rel": {"lian": 10}})
	_check("state: apply_set karma/flag/rel", st.karma == 5 and st.flags.get("pegang_tangan") == true and st.rel.get("lian") == 10)
	_check("state: requires lolos", st.check_requires({"karma_min": 0, "align_min": 0}))
	_check("state: requires gagal (karma)", not st.check_requires({"karma_min": 999}))
	_check("state: requires flag cocok", st.check_requires({"flags": {"pegang_tangan": true}}))
	_check("state: requires rel minimum", st.check_requires({"rel": {"lian": 10}}))
	st.apply_set({"karma": 500})
	_check("state: karma di-clamp 100", st.karma == 100)
	st.current_file = "prologue"
	st.current_scene = "p2"
	st.started = true
	st.record_ending("ortodoks", "pendekar_keadilan", "Pendekar Keadilan (TES)")
	_check("state: save berhasil", st.save())
	var st2 := GameState.load_saved()
	_check("state: load_saved tidak null", st2 != null)
	if st2 != null:
		_check("state: roundtrip karma/align/flag", st2.karma == 100 and st2.align == 10 and st2.flags.get("pegang_tangan") == true)
		_check("state: roundtrip ending terbuka", st2.is_ending_unlocked("ortodoks", "pendekar_keadilan"))
		_check("state: roundtrip posisi", st2.current_file == "prologue" and st2.current_scene == "p2")

	# --- 3. AssetResolver (tanpa manifest -> null, tidak crash) ---
	var res := AssetResolver.new()
	res.setup({})
	_check("resolver: aset hilang -> null", res.resolve_bg("bg_sect_burn_night") == null)
	_check("resolver: portrait hilang -> null", res.resolve_portrait("char_hanjin_neutral") == null)


func _run_integration() -> void:
	# --- 4. Alur main.gd end-to-end (jalur ending tercapai) ---
	var main_node: Control = load("res://scripts/main.gd").new()
	root.add_child(main_node)
	_check("main: _ready jalan (loader+resolver terisi)", main_node._loader != null and main_node._resolver != null)
	var floader := StoryLoader.new()
	floader.load_all("res://tools/test_fixture/story", "res://tools/test_fixture/manifest.json")
	main_node._loader = floader
	main_node._resolver.setup(floader.manifest)
	main_node._state = GameState.new()
	main_node._on_new_game()
	_check("main: mulai di prologue p1", main_node._current_scene.get("id") == "p1")
	_check("main: dialog tampilkan teks p1", main_node._dialogue != null and main_node._dialogue._text_label.text.contains("DATA TES"))
	main_node._on_advance()
	_check("main: lanjut p1 -> p2", main_node._current_scene.get("id") == "p2")
	_check("main: p2 tampilkan pilihan", main_node._showing_choices)
	main_node._on_choice_selected(0)
	_check("main: pilihan 0 -> p3", main_node._current_scene.get("id") == "p3")
	_check("main: karma +5 setelah pilihan 0", main_node._state.karma == 5)
	var btn_count := 0
	if main_node._choices != null:
		btn_count = main_node._choices._vbox.get_child_count()
	_check("main: pilihan mustahil disembunyikan", btn_count == 1)
	main_node._on_choice_selected(0)
	_check("main: next lintas file ke ch1 s1", main_node._current_file == "ch1-ortodoks" and main_node._current_scene.get("id") == "s1")
	_check("main: alur ditentukan dari bab (ortodoks)", main_node._state.path == "ortodoks")
	_check("main: bias alur diterapkan sekali (+10)", main_node._state.align == 10)
	_check("main: rel lian +10 dari set scene", main_node._state.rel.get("lian") == 10)
	main_node._on_advance()
	_check("main: scene s1x dilewati -> s2", main_node._current_scene.get("id") == "s2")
	main_node._on_advance()
	_check("main: ending tercapai (layar ending)", main_node._view is EndingView)
	_check("main: ending tercatat di save", GameState.load_saved().is_ending_unlocked("ortodoks", "pendekar_keadilan"))

	# --- 5. Jalur fallback (syarat ending tidak terpenuhi -> gugur) ---
	# Perilaku BARU (2 Des): resolusi saat MASUK file langsung melompat
	# ke awal rantai fallback (s3) — pemain tidak lagi melihat s2.
	main_node._state = GameState.new()
	main_node._on_new_game()
	main_node._on_advance()
	main_node._on_choice_selected(1)
	_check("main: pilihan 1 -> p3 (karma -5)", main_node._current_scene.get("id") == "p3" and main_node._state.karma == -5)
	main_node._on_choice_selected(0)
	_check("main: resolusi masuk file -> rantai fallback s3", main_node._current_file == "ch1-ortodoks" and main_node._current_scene.get("id") == "s3")
	main_node._on_advance()
	_check("main: ending fallback tercatat (gugur)", GameState.load_saved().is_ending_unlocked("ortodoks", "gugur"))

	# --- 6. Resolusi prioritas ending (terbaik -> tengah -> fallback) ---
	main_node._state = GameState.new()
	main_node._state.path = "ortodoks"
	main_node._state.karma = 60
	main_node._state.align = 60
	_check("main: resolve -> rantai terbaik s0b", main_node._resolve_ending_entry("ch1-ortodoks") == "s0b")
	main_node._state.karma = 5
	main_node._state.align = 10
	_check("main: resolve -> rantai tengah s1", main_node._resolve_ending_entry("ch1-ortodoks") == "s1")
	main_node._state.karma = -5
	main_node._state.align = 0
	_check("main: resolve -> rantai fallback s3", main_node._resolve_ending_entry("ch1-ortodoks") == "s3")
	# Integrasi: masuk file dengan state terbaik -> tampil s0b, lalu
	# s4, lalu layar ending pemimpin_aliansi tercatat.
	main_node._state.karma = 60
	main_node._state.align = 60
	main_node._current_file = "prologue"
	main_node._show_scene("ch1-ortodoks", "s1")
	_check("main: masuk file (terbaik) -> s0b", main_node._current_scene.get("id") == "s0b")
	main_node._on_advance()
	_check("main: s0b -> s4 (ending terbaik)", main_node._current_scene.get("id") == "s4")
	main_node._on_advance()
	_check("main: ending terbaik tercatat (pemimpin_aliansi)", GameState.load_saved().is_ending_unlocked("ortodoks", "pemimpin_aliansi"))
