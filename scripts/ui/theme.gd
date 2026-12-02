class_name UiTheme
extends RefCounted
## Tema UI bersama: warna gelap + aksen emas (gaya Murim).
## Semua view membangun tampilannya dari helper di sini supaya konsisten.

const COL_BG := Color(0.07, 0.07, 0.1)
const COL_PANEL := Color(0.1, 0.1, 0.14, 0.93)
const COL_GOLD := Color(0.83, 0.66, 0.31)
const COL_TEXT := Color(0.93, 0.93, 0.9)
const COL_MUTED := Color(0.62, 0.62, 0.65)
const COL_BTN := Color(0.16, 0.14, 0.2)
const COL_BTN_HOVER := Color(0.26, 0.21, 0.3)
const COL_BTN_PRESSED := Color(0.35, 0.28, 0.18)


static func panel_style() -> StyleBoxFlat:
	var sb := StyleBoxFlat.new()
	sb.bg_color = COL_PANEL
	sb.set_corner_radius_all(10)
	sb.content_margin_left = 20
	sb.content_margin_right = 20
	sb.content_margin_top = 14
	sb.content_margin_bottom = 14
	return sb


static func button_style(bg: Color) -> StyleBoxFlat:
	var sb := StyleBoxFlat.new()
	sb.bg_color = bg
	sb.set_corner_radius_all(8)
	sb.content_margin_left = 16
	sb.content_margin_right = 16
	sb.content_margin_top = 10
	sb.content_margin_bottom = 10
	return sb


static func make_button(text: String, font_size: int = 26) -> Button:
	var b := Button.new()
	b.text = text
	b.add_theme_font_size_override("font_size", font_size)
	b.add_theme_color_override("font_color", COL_TEXT)
	b.add_theme_color_override("font_hover_color", Color.WHITE)
	b.add_theme_stylebox_override("normal", button_style(COL_BTN))
	b.add_theme_stylebox_override("hover", button_style(COL_BTN_HOVER))
	b.add_theme_stylebox_override("pressed", button_style(COL_BTN_PRESSED))
	b.add_theme_stylebox_override("disabled", button_style(Color(0.1, 0.1, 0.12)))
	b.add_theme_stylebox_override("focus", StyleBoxEmpty.new())
	b.custom_minimum_size = Vector2(0, 64)
	return b


static func make_label(text: String, font_size: int, color: Color = COL_TEXT) -> Label:
	var l := Label.new()
	l.text = text
	l.add_theme_font_size_override("font_size", font_size)
	l.add_theme_color_override("font_color", color)
	return l


static func full_rect(c: Control) -> void:
	# JANGAN pakai set_anchors_preset(PRESET_FULL_RECT) di sini: preset
	# itu MEMPERTAHANKAN rect saat ini — bila kontrol masih 0x0 (baru
	# dibuat, _ready), offset-nya dihitung supaya rect tetap 0x0 dan
	# kontrol TIDAK PERNAH mengisi layar (penyebab bug 2 Des 09:21:
	# semua view 0x0, latar tidak tampil, panel dialog menciut).
	# Set anchor + offset secara eksplisit supaya selalu isi parent.
	c.anchor_left = 0.0
	c.anchor_top = 0.0
	c.anchor_right = 1.0
	c.anchor_bottom = 1.0
	c.offset_left = 0.0
	c.offset_top = 0.0
	c.offset_right = 0.0
	c.offset_bottom = 0.0
