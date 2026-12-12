class_name UITheme
extends RefCounted
## Karanlık, modern menü teması (kodla oluşturulur, ek dosya gerektirmez).

const FONT_TITLE := "res://assets/fonts/Cinzel-Bold.ttf"
const FONT_TITLE_REG := "res://assets/fonts/Cinzel-Regular.ttf"
const FONT_BODY := "res://assets/fonts/Cormorant-SemiBold.ttf"
const FONT_ITALIC := "res://assets/fonts/Cormorant-Italic.ttf"

const COL_TEXT := Color(0.86, 0.80, 0.70)
const COL_DIM := Color(0.55, 0.50, 0.44)
const COL_ACCENT := Color(0.85, 0.52, 0.25)
const COL_BLOOD := Color(0.62, 0.08, 0.06)

static var _theme: Theme


static func font(path: String) -> Font:
	return load(path) as Font


static func get_theme() -> Theme:
	if _theme:
		return _theme
	var t := Theme.new()
	t.default_font = font(FONT_BODY)
	t.default_font_size = 44

	var normal := _box(Color(0.06, 0.045, 0.04, 0.86), Color(0.55, 0.38, 0.22, 0.55))
	var hover := _box(Color(0.12, 0.07, 0.05, 0.92), Color(0.9, 0.6, 0.3, 0.9))
	var pressed := _box(Color(0.22, 0.06, 0.04, 0.95), Color(1.0, 0.55, 0.3, 1.0))
	var disabled := _box(Color(0.04, 0.035, 0.03, 0.6), Color(0.3, 0.25, 0.2, 0.3))
	var focus := StyleBoxEmpty.new()
	for type in ["Button", "OptionButton"]:
		t.set_stylebox("normal", type, normal)
		t.set_stylebox("hover", type, hover)
		t.set_stylebox("pressed", type, pressed)
		t.set_stylebox("hover_pressed", type, pressed)
		t.set_stylebox("disabled", type, disabled)
		t.set_stylebox("focus", type, focus)
		t.set_font("font", type, font(FONT_TITLE))
		t.set_font_size("font_size", type, 46)
		t.set_color("font_color", type, COL_TEXT)
		t.set_color("font_hover_color", type, Color(1, 0.88, 0.7))
		t.set_color("font_pressed_color", type, Color(1, 0.8, 0.6))
		t.set_color("font_disabled_color", type, COL_DIM)
		t.set_color("font_focus_color", type, COL_TEXT)
	t.set_color("font_color", "Label", COL_TEXT)
	t.set_font_size("font_size", "Label", 44)

	var panel := _box(Color(0.03, 0.022, 0.02, 0.94), Color(0.5, 0.33, 0.2, 0.6), 18)
	panel.content_margin_left = 48
	panel.content_margin_right = 48
	panel.content_margin_top = 44
	panel.content_margin_bottom = 44
	t.set_stylebox("panel", "PanelContainer", panel)

	# Slider
	var track := StyleBoxFlat.new()
	track.bg_color = Color(0.2, 0.15, 0.12)
	track.set_corner_radius_all(8)
	track.content_margin_top = 8
	track.content_margin_bottom = 8
	var fill := track.duplicate() as StyleBoxFlat
	fill.bg_color = COL_ACCENT.darkened(0.2)
	t.set_stylebox("slider", "HSlider", track)
	t.set_stylebox("grabber_area", "HSlider", fill)
	t.set_stylebox("grabber_area_highlight", "HSlider", fill)
	t.set_icon("grabber", "HSlider", _circle_tex(48, Color(0.95, 0.7, 0.45)))
	t.set_icon("grabber_highlight", "HSlider", _circle_tex(56, Color(1, 0.8, 0.55)))
	t.set_constant("center_grabber", "HSlider", 1)

	# CheckButton
	t.set_font("font", "CheckButton", font(FONT_BODY))
	t.set_font_size("font_size", "CheckButton", 46)
	t.set_color("font_color", "CheckButton", COL_TEXT)
	t.set_color("font_hover_color", "CheckButton", Color(1, 0.88, 0.7))
	t.set_color("font_pressed_color", "CheckButton", COL_TEXT)
	t.set_color("font_hover_pressed_color", "CheckButton", Color(1, 0.88, 0.7))
	t.set_color("font_focus_color", "CheckButton", COL_TEXT)
	t.set_icon("checked", "CheckButton", _toggle_tex(true))
	t.set_icon("unchecked", "CheckButton", _toggle_tex(false))
	t.set_stylebox("focus", "CheckButton", focus)
	t.set_stylebox("normal", "CheckButton", StyleBoxEmpty.new())
	t.set_stylebox("hover", "CheckButton", StyleBoxEmpty.new())
	t.set_stylebox("pressed", "CheckButton", StyleBoxEmpty.new())
	t.set_stylebox("hover_pressed", "CheckButton", StyleBoxEmpty.new())

	# Scroll
	var grab := StyleBoxFlat.new()
	grab.bg_color = Color(0.5, 0.35, 0.22, 0.6)
	grab.set_corner_radius_all(6)
	t.set_stylebox("grabber", "VScrollBar", grab)
	t.set_stylebox("grabber_highlight", "VScrollBar", grab)
	t.set_stylebox("grabber_pressed", "VScrollBar", grab)
	t.set_stylebox("scroll", "VScrollBar", StyleBoxEmpty.new())
	_theme = t
	return t


static func _box(bg: Color, border: Color, radius: int = 14) -> StyleBoxFlat:
	var s := StyleBoxFlat.new()
	s.bg_color = bg
	s.border_color = border
	s.set_border_width_all(3)
	s.set_corner_radius_all(radius)
	s.content_margin_left = 36
	s.content_margin_right = 36
	s.content_margin_top = 26
	s.content_margin_bottom = 26
	s.shadow_color = Color(0, 0, 0, 0.6)
	s.shadow_size = 10
	return s


static func _circle_tex(size: int, col: Color) -> Texture2D:
	var img := Image.create(size, size, false, Image.FORMAT_RGBA8)
	var c := Vector2(size, size) * 0.5
	for y in size:
		for x in size:
			var d := Vector2(x + 0.5, y + 0.5).distance_to(c)
			var a := clampf(size * 0.5 - d, 0.0, 1.0)
			img.set_pixel(x, y, Color(col.r, col.g, col.b, a))
	return ImageTexture.create_from_image(img)


static func _toggle_tex(on: bool) -> Texture2D:
	var w := 120
	var h := 64
	var img := Image.create(w, h, false, Image.FORMAT_RGBA8)
	var bg := Color(0.55, 0.22, 0.1) if on else Color(0.18, 0.15, 0.13)
	var knob := Color(1, 0.8, 0.55) if on else Color(0.55, 0.5, 0.45)
	var r := h * 0.5
	var kx := w - r if on else r
	for y in h:
		for x in w:
			var p := Vector2(x + 0.5, y + 0.5)
			var cx := clampf(p.x, r, w - r)
			var d := p.distance_to(Vector2(cx, r))
			var a := clampf(r - d, 0.0, 1.0)
			var col := bg
			var dk := p.distance_to(Vector2(kx, r))
			if dk < r - 6:
				col = knob
			img.set_pixel(x, y, Color(col.r, col.g, col.b, a))
	return ImageTexture.create_from_image(img)


## Uzun başlıkların (ör. PEMANGGILAN ARWAH) ekrana sığması için yazı boyunu küçültür.
static func fit_size(text: String, max_size: int, width: float) -> int:
	var longest := 0
	for line in text.split("\n"):
		longest = maxi(longest, line.length())
	if longest == 0:
		return max_size
	return mini(max_size, int(width / (longest * 0.8)))


## Yazı için hazır Label.
static func label(text: String, size: int = 44, color: Color = COL_TEXT, font_path: String = FONT_BODY) -> Label:
	var l := Label.new()
	l.text = text
	l.add_theme_font_override("font", font(font_path))
	l.add_theme_font_size_override("font_size", size)
	l.add_theme_color_override("font_color", color)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	return l


static func button(text: String, min_height: int = 132) -> Button:
	var b := Button.new()
	b.text = text
	b.custom_minimum_size = Vector2(0, min_height)
	b.focus_mode = Control.FOCUS_NONE
	b.pressed.connect(AudioManager.click)
	return b
