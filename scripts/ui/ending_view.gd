class_name EndingView
extends Control
## Layar ending: judul + teks penutup + tombol ke Galeri / Menu.

signal open_gallery
signal back_to_menu


func _ready() -> void:
	UiTheme.full_rect(self)
	var bg := ColorRect.new()
	bg.color = UiTheme.COL_BG
	bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	UiTheme.full_rect(bg)
	add_child(bg)


func show_ending(ending: Dictionary) -> void:
	# CenterContainer (bukan PRESET_CENTER pada VBox): preset itu
	# mempertahankan rect 0x0 saat dipanggil sebelum anak ditambah,
	# sehingga konten menempel di atas layar (bug 2 Des 09:21).
	var center := CenterContainer.new()
	UiTheme.full_rect(center)
	add_child(center)
	var vbox := VBoxContainer.new()
	vbox.custom_minimum_size = Vector2(600, 0)
	vbox.add_theme_constant_override("separation", 16)
	center.add_child(vbox)

	var path_l := UiTheme.make_label("ENDING — " + str(ending.get("path", "")).to_upper(), 22, UiTheme.COL_MUTED)
	path_l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	vbox.add_child(path_l)
	var title := UiTheme.make_label(str(ending.get("title", "")), 44, UiTheme.COL_GOLD)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	vbox.add_child(title)
	var text := UiTheme.make_label(str(ending.get("text", "")), 26, UiTheme.COL_TEXT)
	text.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	text.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	vbox.add_child(text)

	var gal_btn := UiTheme.make_button("Galeri Ending")
	gal_btn.pressed.connect(func() -> void: open_gallery.emit())
	vbox.add_child(gal_btn)
	var menu_btn := UiTheme.make_button("Menu Utama")
	menu_btn.pressed.connect(func() -> void: back_to_menu.emit())
	vbox.add_child(menu_btn)
