extends SceneTree
## Tes layout headless (AI1/Lead). Jalankan:
##   godot --headless --path . -s tools/test_layout.gd
## Memeriksa posisi/ukuran view (menu + dialog) dengan data cerita ASLI
## (bukan fixture) — mendiagnosis laporan HP Rams 2 Des 09:21 WIB:
## menu di atas (tidak di tengah), latar tidak tampil, kotak dialog
## sempit, dan ketuk untuk lanjut tidak merespons.
## Keluar 0 bila semua lolos, 1 bila ada yang gagal.
##
## Fase: 1=pasang scene, 2=cek menu, 3=masuk dialog, 4=cek dialog+ketuk.

var _failures: Array = []
var _passes: int = 0
var _phase: int = 0
var _main: Control
var _tap_before: String = ""
# Ukuran viewport AKTUAL (headless memberi ukuran lain dari 720x1280,
# dan di HP aspect "expand" juga mengubahnya) — semua ekspektasi
# dihitung dari sini, bukan dari angka hardcode.
var _vp := Vector2(720, 1280)


func _initialize() -> void:
	_main = load("res://scenes/main.tscn").instantiate()
	root.add_child(_main)
	_phase = 1


func _process(_delta: float) -> bool:
	if _phase == 1:
		_phase = 2
	elif _phase == 2:
		_phase = 3
		_run_menu_checks()
		_main._on_new_game()
	elif _phase == 3:
		_phase = 4
		_run_dialogue_layout_checks()
		# Ketuk 1 (tengah layar). parse_input_event masuk antrean input
		# dan diproses pada iterasi berikut — cek hasilnya 2 frame lagi.
		# Posisi event dalam koordinat JENDELA (headless: 64x64), bukan
		# kanvas: titik kanvas (160,160) di atas DialogueView tapi di
		# luar tombol Menu — dikonversi lewat skala jendela->kanvas.
		_tap_before = str(_main._current_scene.get("id"))
		var ev := InputEventScreenTouch.new()
		ev.pressed = true
		ev.position = _canvas_to_window(Vector2(160, 160))
		Input.parse_input_event(ev)
	elif _phase == 4:
		_phase = 5
	elif _phase == 5:
		_phase = 6
		var after: String = str(_main._current_scene.get("id"))
		print("DIALOG ketuk tengah layar: %s -> %s" % [_tap_before, after])
		_check("dialog: ketuk tengah layar lanjut p1 -> p2", _tap_before == "p1" and after == "p2", "%s->%s" % [_tap_before, after])
		# Jeda 200 mdtk (waktu dinding, bukan frame — headless jalan
		# tanpa vsync sehingga hitungan frame bukan ukuran waktu):
		# penjaga anti-dobel DialogueView mengabaikan ketuk dalam
		# 120 mdtk; ketuk manusia asli berjarak ratusan mdtk.
		_tap_before = after
		OS.delay_msec(200)
		# Ketuk 2 (di atas kotak dialog).
		var ev2 := InputEventScreenTouch.new()
		ev2.pressed = true
		ev2.position = _canvas_to_window(Vector2(_vp.x / 2, _vp.y - 100))
		Input.parse_input_event(ev2)
	elif _phase == 6:
		_phase = 7
	elif _phase == 7:
		_phase = 8
		var after2: String = str(_main._current_scene.get("id"))
		print("DIALOG ketuk atas panel: %s -> %s" % [_tap_before, after2])
		_check("dialog: ketuk atas panel lanjut", _tap_before != after2, "%s->%s" % [_tap_before, after2])
		var dlg: DialogueView = _main._dialogue
		if dlg != null:
			_check("dialog: bg rect TIDAK menelan ketuk (mouse_filter IGNORE)", dlg._bg_rect.mouse_filter == Control.MOUSE_FILTER_IGNORE, "filter=%s" % dlg._bg_rect.mouse_filter)
			_check("dialog: bg_fallback TIDAK menelan ketuk (IGNORE)", dlg._bg_fallback.mouse_filter == Control.MOUSE_FILTER_IGNORE, "filter=%s" % dlg._bg_fallback.mouse_filter)
		_finish()
	# MainLoop._process: false = lanjut, true = keluar.
	return false


func _canvas_to_window(p: Vector2) -> Vector2:
	# Event input memakai koordinat jendela; layout memakai kanvas.
	# Skala = kanvas / jendela (headless: 1280/64 = 20).
	var ws: Vector2 = root.size
	if ws.x <= 0 or ws.y <= 0:
		return p
	return Vector2(p.x * ws.x / _vp.x, p.y * ws.y / _vp.y)


func _finish() -> void:
	DirAccess.remove_absolute("user://save.json")
	if _failures.is_empty():
		print("ALL LAYOUT TESTS PASSED (%d checks)" % _passes)
		quit(0)
	else:
		for f in _failures:
			print("FAIL: %s" % f)
		print("FAILURES: %d (passes: %d)" % [_failures.size(), _passes])
		quit(1)


func _check(test_name: String, cond: bool, detail: String = "") -> void:
	if cond:
		_passes += 1
		print("PASS: %s" % test_name)
	else:
		_failures.append(test_name + (" | " + detail if not detail.is_empty() else ""))


func _run_menu_checks() -> void:
	_vp = _main.size
	print("ROOT size: %s" % root.size)
	print("MAIN size: %s pos: %s" % [_main.size, _main.position])
	print("VIEWPORT (pakai MAIN.size): %s" % _vp)
	var view: Control = _main._view
	_check("menu: view adalah MainMenuView", view is MainMenuView)
	if not (view is MainMenuView):
		return
	print("MENU view rect: pos %s size %s" % [view.position, view.size])
	_check("menu: view isi viewport", view.size == _vp, "size=%s vp=%s" % [view.size, _vp])
	var vbox: VBoxContainer = null
	var bg_tex: TextureRect = null
	var shade: ColorRect = null
	for c in view.get_children():
		if c is VBoxContainer:
			vbox = c
		elif c is TextureRect:
			bg_tex = c
		elif c is ColorRect:
			shade = c
	# VBox ada di dalam CenterContainer — cari rekursif bila perlu.
	if vbox == null:
		for c in view.get_children():
			if c is CenterContainer:
				for cc in c.get_children():
					if cc is VBoxContainer:
						vbox = cc
	if vbox != null:
		print("MENU vbox rect: pos %s size %s" % [vbox.position, vbox.size])
		_check("menu: vbox di tengah vertikal", abs(vbox.position.y - (_vp.y - vbox.size.y) / 2) < 40, "pos.y=%s tinggi=%s vp.y=%s" % [vbox.position.y, vbox.size.y, _vp.y])
		_check("menu: vbox lebar 560", abs(vbox.size.x - 560) < 5, "lebar=%s" % vbox.size.x)
		_check("menu: vbox di tengah horizontal", abs(vbox.position.x - (_vp.x - vbox.size.x) / 2) < 5, "pos.x=%s vp.x=%s" % [vbox.position.x, _vp.x])
	else:
		_check("menu: vbox ditemukan", false)
	if bg_tex != null:
		print("MENU bg rect: pos %s size %s texture null=%s mouse_filter=%s" % [bg_tex.position, bg_tex.size, bg_tex.texture == null, bg_tex.mouse_filter])
		_check("menu: bg isi layar", bg_tex.size == _vp, "size=%s vp=%s" % [bg_tex.size, _vp])
		_check("menu: bg texture terisi (bg_title)", bg_tex.texture != null)
	else:
		_check("menu: bg TextureRect ditemukan", false)
	if shade != null:
		print("MENU shade rect: pos %s size %s mouse_filter=%s" % [shade.position, shade.size, shade.mouse_filter])


func _run_dialogue_layout_checks() -> void:
	var dlg: DialogueView = _main._dialogue
	_check("dialog: DialogueView tampil", dlg != null)
	if dlg == null:
		return
	print("DIALOG view rect: pos %s size %s mouse_filter=%s" % [dlg.position, dlg.size, dlg.mouse_filter])
	_check("dialog: view isi viewport", dlg.size == _vp, "size=%s vp=%s" % [dlg.size, _vp])
	print("DIALOG bg rect: pos %s size %s texture null=%s mouse_filter=%s" % [dlg._bg_rect.position, dlg._bg_rect.size, dlg._bg_rect.texture == null, dlg._bg_rect.mouse_filter])
	_check("dialog: bg isi layar", dlg._bg_rect.size == _vp, "size=%s vp=%s" % [dlg._bg_rect.size, _vp])
	_check("dialog: bg texture terisi (bg_sect_burn_night)", dlg._bg_rect.texture != null)
	print("DIALOG bg_fallback rect: pos %s size %s mouse_filter=%s" % [dlg._bg_fallback.position, dlg._bg_fallback.size, dlg._bg_fallback.mouse_filter])
	var panel: PanelContainer = null
	for c in dlg.get_children():
		if c is PanelContainer:
			panel = c
	if panel != null:
		print("DIALOG panel rect: pos %s size %s mouse_filter=%s" % [panel.position, panel.size, panel.mouse_filter])
		_check("dialog: panel lebar vp-32", abs(panel.size.x - (_vp.x - 32)) < 10, "lebar=%s vp.x=%s" % [panel.size.x, _vp.x])
		_check("dialog: panel di bawah (pos.y vp-340)", abs(panel.position.y - (_vp.y - 340)) < 10, "pos.y=%s vp.y=%s" % [panel.position.y, _vp.y])
		_check("dialog: panel tinggi ~324", abs(panel.size.y - 324) < 20, "tinggi=%s" % panel.size.y)
		_check("dialog: panel tidak keluar layar bawah", panel.position.y + panel.size.y <= _vp.y + 1, "bawah=%s vp.y=%s" % [panel.position.y + panel.size.y, _vp.y])
	else:
		_check("dialog: panel ditemukan", false)
	print("DIALOG text label rect: pos %s size %s" % [dlg._text_label.position, dlg._text_label.size])
	_check("dialog: teks lebar > 500", dlg._text_label.size.x > 500, "lebar=%s" % dlg._text_label.size.x)
	print("DIALOG portrait rect: pos %s size %s visible=%s mouse_filter=%s" % [dlg._portrait_rect.position, dlg._portrait_rect.size, dlg._portrait_rect.visible, dlg._portrait_rect.mouse_filter])
	_check("dialog: potret di atas panel (pos.y vp-612)", abs(dlg._portrait_rect.position.y - (_vp.y - 612)) < 5, "pos.y=%s vp.y=%s" % [dlg._portrait_rect.position.y, _vp.y])
	_check("dialog: potret tidak keluar layar", dlg._portrait_rect.position.y >= 0 and dlg._portrait_rect.position.y + dlg._portrait_rect.size.y <= _vp.y, "pos=%s size=%s" % [dlg._portrait_rect.position, dlg._portrait_rect.size])
	print("DIALOG hud rect: pos %s size %s" % [dlg._hud_label.position, dlg._hud_label.size])
	_check("dialog: HUD menempel kanan (pos.x vp-320)", abs(dlg._hud_label.position.x - (_vp.x - 320)) < 5, "pos.x=%s vp.x=%s" % [dlg._hud_label.position.x, _vp.x])
