class_name ChoiceView
extends Control
## Daftar tombol pilihan (2–4). Hanya pilihan yang syaratnya
## terpenuhi yang ditampilkan — pemfilteran dilakukan main.gd.

signal choice_selected(index: int)

var _vbox: VBoxContainer


func _ready() -> void:
	set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	offset_left = 32
	offset_right = -32
	offset_top = -640
	offset_bottom = -320
	_vbox = VBoxContainer.new()
	_vbox.add_theme_constant_override("separation", 12)
	UiTheme.full_rect(_vbox)
	add_child(_vbox)


func show_choices(choices: Array) -> void:
	# choices: Array of {"index": int, "text": String} (index = posisi asli).
	# remove_child + queue_free (bukan queue_free saja): tombol lama
	# harus langsung hilang dari hitungan anak — bila hanya di-queue,
	# ChoiceView yang dipakai ulang menghitung tombol lama + baru
	# (regresi tes engine: pilihan mustahil "tidak tersembunyi").
	for child in _vbox.get_children():
		_vbox.remove_child(child)
		child.queue_free()
	for c in choices:
		var btn := UiTheme.make_button(str(c["text"]), 24)
		var idx: int = int(c["index"])
		btn.pressed.connect(func() -> void: choice_selected.emit(idx))
		_vbox.add_child(btn)
