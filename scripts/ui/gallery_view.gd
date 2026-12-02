class_name GalleryView
extends Control
## Galeri ending: daftar ending yang sudah terbuka (tersimpan di save).
## Bila belum ada, tampilkan pesan kosong.

signal back_to_menu


func _ready() -> void:
	UiTheme.full_rect(self)
	var bg := ColorRect.new()
	bg.color = UiTheme.COL_BG
	bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	UiTheme.full_rect(bg)
	add_child(bg)


func show_gallery(items: Array) -> void:
	# CenterContainer (bukan PRESET_CENTER pada VBox): preset itu
	# mempertahankan rect 0x0 saat dipanggil sebelum anak ditambah,
	# sehingga konten menempel di atas layar (bug 2 Des 09:21).
	var center := CenterContainer.new()
	UiTheme.full_rect(center)
	add_child(center)
	var vbox := VBoxContainer.new()
	vbox.custom_minimum_size = Vector2(620, 0)
	vbox.add_theme_constant_override("separation", 14)
	center.add_child(vbox)

	var title := UiTheme.make_label("GALERI ENDING", 40, UiTheme.COL_GOLD)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	vbox.add_child(title)

	if items.is_empty():
		var empty := UiTheme.make_label("Belum ada ending terbuka.\nSelesaikan satu alur untuk membuka ending pertamamu.", 22, UiTheme.COL_MUTED)
		empty.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		empty.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		vbox.add_child(empty)
	else:
		var scroll := ScrollContainer.new()
		scroll.custom_minimum_size = Vector2(620, 700)
		vbox.add_child(scroll)
		var list := VBoxContainer.new()
		list.add_theme_constant_override("separation", 12)
		scroll.add_child(list)
		for it in items:
			var card := PanelContainer.new()
			card.add_theme_stylebox_override("panel", UiTheme.panel_style())
			var inner := VBoxContainer.new()
			inner.add_theme_constant_override("separation", 6)
			card.add_child(inner)
			var head := UiTheme.make_label("%s — %s" % [str(it["path"]).to_upper(), str(it["title"])], 24, UiTheme.COL_GOLD)
			head.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			inner.add_child(head)
			var body := UiTheme.make_label(str(it["text"]), 20, UiTheme.COL_TEXT)
			body.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			inner.add_child(body)
			list.add_child(card)

	var back_btn := UiTheme.make_button("Kembali", 22)
	back_btn.pressed.connect(func() -> void: back_to_menu.emit())
	vbox.add_child(back_btn)
