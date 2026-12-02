class_name PathSelectView
extends Control
## Layar pilih alur: 3 kartu (Ortodoks / Unortodoks / Demonic).
## Bias Alignment diterapkan engine saat pilihan dibuat (bukan di data).

signal path_chosen(path: String)
signal back_to_menu

const PATHS := [
	{
		"id": "ortodoks",
		"name": "ORTODOKS",
		"desc": "Jalan pedang yang lurus. Keadilan di atas segalanya. (Bias Align +10)",
	},
	{
		"id": "unortodoks",
		"name": "UNORTODOKS",
		"desc": "Jalan bebas tanpa sekte. Ikuti kata hati, bukan aturan. (Bias Align 0)",
	},
	{
		"id": "demonic",
		"name": "DEMONIC",
		"desc": "Jalan iblis. Kekuatan di atas segalanya — berapa pun harganya. (Bias Align -10)",
	},
]


func _ready() -> void:
	UiTheme.full_rect(self)
	var bg := ColorRect.new()
	bg.color = UiTheme.COL_BG
	UiTheme.full_rect(bg)
	add_child(bg)

	var vbox := VBoxContainer.new()
	vbox.set_anchors_preset(Control.PRESET_CENTER)
	vbox.custom_minimum_size = Vector2(600, 0)
	vbox.add_theme_constant_override("separation", 16)
	add_child(vbox)

	var title := UiTheme.make_label("PILIH JALANMU", 44, UiTheme.COL_GOLD)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	vbox.add_child(title)
	var sub := UiTheme.make_label("Tiga penawar jalan menantimu di ujung prolog. Pilihan ini menentukan alur dan akhir ceritamu.", 22, UiTheme.COL_MUTED)
	sub.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	sub.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	vbox.add_child(sub)

	for p in PATHS:
		var card := PanelContainer.new()
		card.add_theme_stylebox_override("panel", UiTheme.panel_style())
		var inner := VBoxContainer.new()
		inner.add_theme_constant_override("separation", 6)
		card.add_child(inner)
		var name_l := UiTheme.make_label(p["name"], 30, UiTheme.COL_GOLD)
		name_l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		inner.add_child(name_l)
		var desc_l := UiTheme.make_label(p["desc"], 20, UiTheme.COL_TEXT)
		desc_l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		desc_l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		inner.add_child(desc_l)
		var btn := UiTheme.make_button("Pilih jalan ini", 22)
		var pid: String = p["id"]
		btn.pressed.connect(func() -> void: path_chosen.emit(pid))
		inner.add_child(btn)
		vbox.add_child(card)

	var back_btn := UiTheme.make_button("Kembali", 22)
	back_btn.pressed.connect(func() -> void: back_to_menu.emit())
	vbox.add_child(back_btn)
