class_name MenuBackdrop
extends Control
## Menü arka planı: karanlıkta silik tahta, titreyen mum ışığı, süzülen duman.

var show_board := true
var _glows: Array[TextureRect] = []
var _smokes: Array[TextureRect] = []
var _board: TextureRect
var _t := 0.0
var _dark: ColorRect
var _fx: ShaderMaterial


func _init(with_board: bool = true) -> void:
	show_board = with_board


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE

	var bg := ColorRect.new()
	bg.color = Color(0.012, 0.009, 0.008)
	bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(bg)

	if show_board:
		_board = TextureRect.new()
		_board.texture = load("res://assets/textures/board_albedo.png")
		_board.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		_board.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		_board.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
		_board.offset_top = -1150
		_board.offset_bottom = -150
		_board.offset_left = -120
		_board.offset_right = 120
		_board.modulate = Color(0.55, 0.42, 0.32, 0.5)
		_board.mouse_filter = Control.MOUSE_FILTER_IGNORE
		add_child(_board)

	var glow_tex: Texture2D = load("res://assets/textures/glow.png")
	for i in 3:
		var g := TextureRect.new()
		g.texture = glow_tex
		g.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		g.size = Vector2(1100, 1100)
		g.modulate = Color(1.0, 0.5, 0.18, 0.28)
		g.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var mat := CanvasItemMaterial.new()
		mat.blend_mode = CanvasItemMaterial.BLEND_MODE_ADD
		g.material = mat
		add_child(g)
		_glows.append(g)

	var smoke_tex: Texture2D = load("res://assets/textures/smoke.png")
	for i in 7:
		var s := TextureRect.new()
		s.texture = smoke_tex
		s.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		var sz := randf_range(700, 1300)
		s.size = Vector2(sz, sz)
		s.pivot_offset = s.size * 0.5
		s.position = Vector2(randf_range(-600, 1200), randf_range(200, 1900))
		s.modulate = Color(0.6, 0.58, 0.62, randf_range(0.05, 0.12))
		s.rotation = randf() * TAU
		s.mouse_filter = Control.MOUSE_FILTER_IGNORE
		add_child(s)
		_smokes.append(s)

	var fx := ColorRect.new()
	fx.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	fx.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_fx = ShaderMaterial.new()
	_fx.shader = load("res://shaders/vignette.gdshader")
	_fx.set_shader_parameter("vignette", 0.85)
	_fx.set_shader_parameter("grain", 0.07)
	_fx.set_shader_parameter("pulse", 0.0)
	_fx.set_shader_parameter("tint", Color(0, 0, 0, 0))
	fx.material = _fx
	add_child(fx)

	_dark = ColorRect.new()
	_dark.color = Color(0, 0, 0, 0)
	_dark.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_dark.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_dark)


func _process(delta: float) -> void:
	_t += delta
	var vs := get_viewport_rect().size
	var anchors := [Vector2(0.18, 0.78), Vector2(0.82, 0.74), Vector2(0.5, 0.95)]
	for i in _glows.size():
		var g := _glows[i]
		var f := 0.75 + 0.12 * sin(_t * (8.0 + i) + i) + 0.08 * sin(_t * 17.0 + i * 2.0) + randf() * 0.05
		var a: Vector2 = anchors[i]
		g.position = Vector2(vs.x * a.x, vs.y * a.y) - g.size * 0.5
		g.modulate.a = 0.26 * f
	for i in _smokes.size():
		var s := _smokes[i]
		s.position.x += delta * (12.0 + i * 3.0)
		s.position.y -= delta * (4.0 + i)
		s.rotation += delta * 0.03 * (1 if i % 2 == 0 else -1)
		if s.position.x > vs.x + 200:
			s.position.x = -s.size.x
			s.position.y = randf_range(vs.y * 0.2, vs.y)
	if _board:
		var b := 0.42 + 0.06 * sin(_t * 9.0) + 0.04 * sin(_t * 23.0)
		_board.modulate = Color(0.55 * b * 2.0, 0.42 * b * 2.0, 0.32 * b * 2.0, 0.5)


## Kısa süre her şeyi karartır (korkutucu titreme).
func blackout(time: float = 0.25) -> void:
	var tw := create_tween()
	_dark.color.a = 0.92
	tw.tween_interval(time)
	tw.tween_property(_dark, "color:a", 0.0, 0.15)
