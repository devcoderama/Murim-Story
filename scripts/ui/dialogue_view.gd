class_name DialogueView
extends Control
## Layar dialog: latar + potret + kotak dialog (pembicara + teks).
## Ketuk di mana saja untuk lanjut. Bila aset belum ada, pakai fallback
## (warna latar / tanpa potret) — game tidak crash.

signal advance_requested
signal back_to_menu

var _bg_rect: TextureRect
var _bg_fallback: ColorRect
var _portrait_rect: TextureRect
var _speaker_label: Label
var _text_label: Label
var _hud_label: Label
# Anti dobel-lanjut: satu ketuk di layar sentuh menghasilkan DUA event
# (sentuh + klik mouse hasil emulasi, default Godot) — tanpa penjaga,
# satu ketuk melompat 2 scene. Abaikan event kedua dalam 120 mdtk.
var _last_advance_msec: int = -1000


func _ready() -> void:
	UiTheme.full_rect(self)

	_bg_fallback = ColorRect.new()
	_bg_fallback.color = Color(0.09, 0.09, 0.13)
	_bg_fallback.mouse_filter = Control.MOUSE_FILTER_IGNORE
	UiTheme.full_rect(_bg_fallback)
	add_child(_bg_fallback)

	_bg_rect = TextureRect.new()
	_bg_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	UiTheme.full_rect(_bg_rect)
	_bg_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_bg_rect.stretch_mode = TextureRect.STRETCH_SCALE
	add_child(_bg_rect)

	# Potret: di kiri, mengambang di atas kotak dialog (16px celah).
	# Pakai offset eksplisit terhadap anchor bawah-kiri (BUKAN position
	# hardcode 1280): position yang dihitung saat parent masih 0x0 akan
	# bergeser sejauh tinggi viewport begitu view mengembang (bug 2 Des
	# 09:21 — potret jatuh ke y=2004, di luar layar).
	_portrait_rect = TextureRect.new()
	_portrait_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_portrait_rect.anchor_left = 0.0
	_portrait_rect.anchor_top = 1.0
	_portrait_rect.anchor_right = 0.0
	_portrait_rect.anchor_bottom = 1.0
	_portrait_rect.offset_left = 24
	_portrait_rect.offset_top = -340 - 16 - 256
	_portrait_rect.offset_right = 24 + 256
	_portrait_rect.offset_bottom = -340 - 16
	_portrait_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_portrait_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	add_child(_portrait_rect)

	# HUD Karma/Align (kanan atas). Offset terhadap anchor kanan (bukan
	# position hardcode 720) supaya benar di semua lebar viewport.
	_hud_label = UiTheme.make_label("", 20, UiTheme.COL_MUTED)
	_hud_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_hud_label.anchor_left = 1.0
	_hud_label.anchor_top = 0.0
	_hud_label.anchor_right = 1.0
	_hud_label.anchor_bottom = 0.0
	_hud_label.offset_left = -320
	_hud_label.offset_top = 16
	_hud_label.offset_right = -20
	_hud_label.offset_bottom = 44
	_hud_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	add_child(_hud_label)

	# Tombol Menu (kiri atas).
	var menu_btn := UiTheme.make_button("Menu", 20)
	menu_btn.position = Vector2(16, 16)
	menu_btn.size = Vector2(110, 48)
	menu_btn.custom_minimum_size = Vector2(110, 48)
	menu_btn.pressed.connect(func() -> void: back_to_menu.emit())
	add_child(menu_btn)

	# Kotak dialog (bawah). Panel + label di dalamnya TIDAK boleh
	# menelan ketuk: ketuk di mana saja (termasuk di atas kotak dialog)
	# harus sampai ke gui_input view ini untuk lanjut (bug 2 Des 09:21:
	# ColorRect latar full-layar + panel menelan semua ketuk sehingga
	# "Ketuk untuk lanjut" tidak pernah merespons). Tombol Menu di atas
	# tetap bisa diklik (dia Button, mouse_filter STOP).
	var panel := PanelContainer.new()
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	panel.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	# Panel 340px (bukan 300): isi (teks 5 baris + pembicara + petunjuk)
	# butuh ~335px; panel yang lebih pendek dipaksa membesar oleh
	# minimum-size konten dan ujung bawahnya keluar layar.
	# grow END: bila konten lebih panjang lagi, panel tumbuh ke ATAS,
	# ujung bawah tetap menempel di layar.
	panel.grow_vertical = Control.GROW_DIRECTION_END
	panel.offset_top = -340
	panel.offset_left = 16
	panel.offset_right = -16
	panel.offset_bottom = -16
	panel.add_theme_stylebox_override("panel", UiTheme.panel_style())
	add_child(panel)
	var vbox := VBoxContainer.new()
	vbox.mouse_filter = Control.MOUSE_FILTER_IGNORE
	vbox.add_theme_constant_override("separation", 8)
	panel.add_child(vbox)
	_speaker_label = UiTheme.make_label("", 26, UiTheme.COL_GOLD)
	_speaker_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	vbox.add_child(_speaker_label)
	_text_label = UiTheme.make_label("", 26, UiTheme.COL_TEXT)
	_text_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_text_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_text_label.size_flags_vertical = Control.SIZE_EXPAND_FILL
	vbox.add_child(_text_label)
	var hint := UiTheme.make_label("Ketuk untuk lanjut", 18, UiTheme.COL_MUTED)
	hint.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	vbox.add_child(hint)

	gui_input.connect(_on_gui_input)


func show_scene(scene: Dictionary, bg_tex: Texture2D, portrait_tex: Texture2D, state: GameState) -> void:
	_speaker_label.text = str(scene.get("speaker", "Narasi"))
	_text_label.text = str(scene.get("text", ""))
	_hud_label.text = "Karma: %d   •   Align: %d" % [state.karma, state.align]
	if bg_tex != null:
		_bg_rect.texture = bg_tex
		_bg_rect.visible = true
	else:
		_bg_rect.visible = false
	if portrait_tex != null:
		_portrait_rect.texture = portrait_tex
		_portrait_rect.visible = true
	else:
		_portrait_rect.visible = false


func _on_gui_input(event: InputEvent) -> void:
	var now: int = Time.get_ticks_msec()
	if now - _last_advance_msec < 120:
		return
	if event is InputEventMouseButton:
		var mb := event as InputEventMouseButton
		if mb.pressed and mb.button_index == MOUSE_BUTTON_LEFT:
			_last_advance_msec = now
			advance_requested.emit()
	elif event is InputEventScreenTouch:
		var st := event as InputEventScreenTouch
		if st.pressed:
			_last_advance_msec = now
			advance_requested.emit()
