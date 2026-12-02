class_name MainMenuView
extends Control
## Menu utama: Permainan Baru / Lanjutkan / Galeri Ending.

signal new_game
signal continue_game
signal open_gallery

var _continue_btn: Button
var _warn_label: Label

## Latar judul (bg_title dari manifest, diisi main.gd sebelum _ready).
## Bila null (aset hilang), menu memakai warna latar polos seperti dulu.
var title_bg: Texture2D = null


func _ready() -> void:
	UiTheme.full_rect(self)
	if title_bg != null:
		var tex := TextureRect.new()
		tex.texture = title_bg
		tex.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		tex.stretch_mode = TextureRect.STRETCH_SCALE
		tex.mouse_filter = Control.MOUSE_FILTER_IGNORE
		UiTheme.full_rect(tex)
		add_child(tex)
		# Bayangan gelap supaya judul + tombol tetap terbaca di atas gambar.
		var shade := ColorRect.new()
		shade.color = Color(0, 0, 0, 0.35)
		shade.mouse_filter = Control.MOUSE_FILTER_IGNORE
		UiTheme.full_rect(shade)
		add_child(shade)
	else:
		var bg := ColorRect.new()
		bg.color = UiTheme.COL_BG
		bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
		UiTheme.full_rect(bg)
		add_child(bg)

	# CenterContainer (bukan PRESET_CENTER pada VBox): preset itu
	# mempertahankan rect 0x0 saat dipanggil sebelum anak ditambah,
	# sehingga menu menempel di atas layar (bug 2 Des 09:21).
	var center := CenterContainer.new()
	UiTheme.full_rect(center)
	add_child(center)
	var vbox := VBoxContainer.new()
	vbox.custom_minimum_size = Vector2(560, 0)
	vbox.add_theme_constant_override("separation", 18)
	center.add_child(vbox)

	var title := UiTheme.make_label("MURIM", 72, UiTheme.COL_GOLD)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	vbox.add_child(title)
	var title2 := UiTheme.make_label("PIXEL STORY", 44, UiTheme.COL_TEXT)
	title2.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	vbox.add_child(title2)
	var sub := UiTheme.make_label("Prolog bersama. Tiga jalan. Sembilan akhir.", 22, UiTheme.COL_MUTED)
	sub.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	sub.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	vbox.add_child(sub)

	var new_btn := UiTheme.make_button("Permainan Baru")
	new_btn.pressed.connect(func() -> void: new_game.emit())
	vbox.add_child(new_btn)

	_continue_btn = UiTheme.make_button("Lanjutkan")
	_continue_btn.pressed.connect(func() -> void: continue_game.emit())
	vbox.add_child(_continue_btn)

	var gal_btn := UiTheme.make_button("Galeri Ending")
	gal_btn.pressed.connect(func() -> void: open_gallery.emit())
	vbox.add_child(gal_btn)

	_warn_label = UiTheme.make_label("", 20, Color(0.95, 0.6, 0.4))
	_warn_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_warn_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	vbox.add_child(_warn_label)

	var ver := UiTheme.make_label("v0.1.0-fase1 — engine AI1 (Lead)", 18, UiTheme.COL_MUTED)
	ver.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	vbox.add_child(ver)


func setup(has_save: bool, warning: String) -> void:
	_continue_btn.disabled = not has_save
	_warn_label.text = warning
