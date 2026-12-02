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


func _ready() -> void:
	UiTheme.full_rect(self)

	_bg_fallback = ColorRect.new()
	_bg_fallback.color = Color(0.09, 0.09, 0.13)
	UiTheme.full_rect(_bg_fallback)
	add_child(_bg_fallback)

	_bg_rect = TextureRect.new()
	UiTheme.full_rect(_bg_rect)
	_bg_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_bg_rect.stretch_mode = TextureRect.STRETCH_SCALE
	add_child(_bg_rect)

	_portrait_rect = TextureRect.new()
	_portrait_rect.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	_portrait_rect.position = Vector2(24, 1280 - 256 - 300)
	_portrait_rect.size = Vector2(256, 256)
	_portrait_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_portrait_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	add_child(_portrait_rect)

	# HUD Karma/Align (kanan atas).
	_hud_label = UiTheme.make_label("", 20, UiTheme.COL_MUTED)
	_hud_label.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	_hud_label.position = Vector2(720 - 320, 16)
	_hud_label.size = Vector2(300, 28)
	_hud_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	add_child(_hud_label)

	# Tombol Menu (kiri atas).
	var menu_btn := UiTheme.make_button("Menu", 20)
	menu_btn.set_anchors_preset(Control.PRESET_TOP_LEFT)
	menu_btn.position = Vector2(16, 16)
	menu_btn.size = Vector2(110, 48)
	menu_btn.custom_minimum_size = Vector2(110, 48)
	menu_btn.pressed.connect(func() -> void: back_to_menu.emit())
	add_child(menu_btn)

	# Kotak dialog (bawah).
	var panel := PanelContainer.new()
	panel.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	panel.offset_top = -300
	panel.offset_left = 16
	panel.offset_right = -16
	panel.offset_bottom = -16
	panel.add_theme_stylebox_override("panel", UiTheme.panel_style())
	add_child(panel)
	var vbox := VBoxContainer.new()
	vbox.add_theme_constant_override("separation", 8)
	panel.add_child(vbox)
	_speaker_label = UiTheme.make_label("", 26, UiTheme.COL_GOLD)
	vbox.add_child(_speaker_label)
	_text_label = UiTheme.make_label("", 26, UiTheme.COL_TEXT)
	_text_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_text_label.size_flags_vertical = Control.SIZE_EXPAND_FILL
	vbox.add_child(_text_label)
	var hint := UiTheme.make_label("Ketuk untuk lanjut", 18, UiTheme.COL_MUTED)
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
	if event is InputEventMouseButton:
		var mb := event as InputEventMouseButton
		if mb.pressed and mb.button_index == MOUSE_BUTTON_LEFT:
			advance_requested.emit()
	elif event is InputEventScreenTouch:
		var st := event as InputEventScreenTouch
		if st.pressed:
			advance_requested.emit()
