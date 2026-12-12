class_name RoomBuilder
extends RefCounted
## Karanlık, terk edilmiş odayı kodla kurar: masa, tahta, mumlar, duvar, pencere,
## boş sandalye, sis ve toz parçacıkları, ortam ışığı.

const TEX := "res://assets/textures/"
const BOARD_Y := 0.0125

var root: Node3D
var camera: Camera3D
var environment: Environment
var candles: Array[Candle] = []
var board: Node3D
var letters: Dictionary = {}   # hedef -> Label3D
var highlight: MeshInstance3D
var highlight_mat: StandardMaterial3D
var shadow_figure: Sprite3D
var moon: DirectionalLight3D
var window_mat: StandardMaterial3D


func _init(parent: Node3D) -> void:
	root = parent


func build() -> void:
	_environment()
	_camera()
	_room()
	_table()
	_board()
	_candles()
	_particles()
	_figure()


func _tex(name: String) -> Texture2D:
	return load(TEX + name) as Texture2D


func _wood_mat(dark: float = 1.0) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.albedo_texture = _tex("table_albedo.png")
	m.albedo_color = Color(dark, dark, dark)
	m.normal_enabled = true
	m.normal_texture = _tex("table_normal.png")
	m.normal_scale = 0.7
	m.roughness = 0.62
	m.uv1_triplanar = true
	m.uv1_scale = Vector3(0.75, 0.75, 0.75)
	return m


func _environment() -> void:
	var we := WorldEnvironment.new()
	var e := Environment.new()
	e.background_mode = Environment.BG_COLOR
	e.background_color = Color(0.004, 0.003, 0.006)
	e.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	e.ambient_light_color = Color(0.32, 0.3, 0.42)
	e.ambient_light_energy = 0.05
	e.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	e.tonemap_exposure = 1.05
	e.glow_enabled = true
	e.glow_intensity = 0.7
	e.glow_strength = 1.0
	e.glow_bloom = 0.04
	e.glow_hdr_threshold = 0.85
	e.glow_blend_mode = Environment.GLOW_BLEND_MODE_SCREEN
	e.fog_enabled = true
	e.fog_light_color = Color(0.05, 0.05, 0.065)
	e.fog_density = 0.16
	e.fog_sky_affect = 0.0
	e.adjustment_enabled = true
	e.adjustment_contrast = 1.08
	e.adjustment_saturation = 0.88
	we.environment = e
	environment = e
	root.add_child(we)


func _camera() -> void:
	camera = Camera3D.new()
	camera.keep_aspect = Camera3D.KEEP_WIDTH
	camera.fov = 45.0
	camera.near = 0.03
	camera.far = 12.0
	root.add_child(camera)
	camera.position = Vector3(0.0, 1.16, 0.93)
	camera.look_at(Vector3(0.0, 0.0, -0.07), Vector3.UP)
	camera.current = true


func _room() -> void:
	# zemin
	var floor_mi := MeshInstance3D.new()
	var fp := PlaneMesh.new()
	fp.size = Vector2(8, 8)
	floor_mi.mesh = fp
	floor_mi.position.y = -0.76
	var fm := _wood_mat(0.35)
	fm.uv1_scale = Vector3(0.4, 0.4, 0.4)
	floor_mi.material_override = fm
	root.add_child(floor_mi)

	# duvarlar
	var wall_mat := StandardMaterial3D.new()
	wall_mat.albedo_texture = _tex("wall_albedo.png")
	wall_mat.roughness = 0.95
	wall_mat.uv1_scale = Vector3(2.0, 1.4, 1.0)
	var back := MeshInstance3D.new()
	var wq := QuadMesh.new()
	wq.size = Vector2(6.0, 3.6)
	back.mesh = wq
	back.material_override = wall_mat
	back.position = Vector3(0, 1.04, -2.05)
	root.add_child(back)
	for side in [-1.0, 1.0]:
		var sw := MeshInstance3D.new()
		var sq := QuadMesh.new()
		sq.size = Vector2(5.0, 3.6)
		sw.mesh = sq
		sw.material_override = wall_mat
		sw.position = Vector3(2.4 * side, 1.04, 0.3)
		sw.rotation.y = -PI * 0.5 * side
		root.add_child(sw)

	# pencere (ay ışığı)
	window_mat = StandardMaterial3D.new()
	window_mat.albedo_color = Color(0.05, 0.07, 0.12)
	window_mat.emission_enabled = true
	window_mat.emission = Color(0.35, 0.45, 0.7)
	window_mat.emission_energy_multiplier = 0.55
	var win := MeshInstance3D.new()
	var wm := QuadMesh.new()
	wm.size = Vector2(0.7, 0.95)
	win.mesh = wm
	win.material_override = window_mat
	win.position = Vector3(-0.85, 0.3, -2.04)
	root.add_child(win)
	var frame_mat := _wood_mat(0.25)
	var vbar := MeshInstance3D.new()
	var vb := BoxMesh.new()
	vb.size = Vector3(0.05, 0.98, 0.04)
	vbar.mesh = vb
	vbar.material_override = frame_mat
	vbar.position = Vector3(-0.85, 0.3, -2.02)
	root.add_child(vbar)
	var hbar := MeshInstance3D.new()
	var hb := BoxMesh.new()
	hb.size = Vector3(0.74, 0.05, 0.04)
	hbar.mesh = hb
	hbar.material_override = frame_mat
	hbar.position = Vector3(-0.85, 0.37, -2.02)
	root.add_child(hbar)
	var outer := MeshInstance3D.new()
	var ob := BoxMesh.new()
	ob.size = Vector3(0.84, 1.08, 0.03)
	outer.mesh = ob
	outer.material_override = frame_mat
	outer.position = Vector3(-0.85, 0.3, -2.045)
	root.add_child(outer)

	# eski çerçeve (duvarda)
	var pic := MeshInstance3D.new()
	var pb := BoxMesh.new()
	pb.size = Vector3(0.42, 0.55, 0.03)
	pic.mesh = pb
	pic.material_override = _wood_mat(0.3)
	pic.position = Vector3(0.9, 0.3, -2.03)
	pic.rotation.z = deg_to_rad(4.0)
	root.add_child(pic)
	var canvas := MeshInstance3D.new()
	var cq := QuadMesh.new()
	cq.size = Vector2(0.32, 0.45)
	canvas.mesh = cq
	var cm := StandardMaterial3D.new()
	cm.albedo_color = Color(0.06, 0.05, 0.045)
	cm.roughness = 0.9
	canvas.material_override = cm
	canvas.position = Vector3(0.9, 0.3, -2.012)
	canvas.rotation.z = deg_to_rad(4.0)
	root.add_child(canvas)

	# ay ışığı
	moon = DirectionalLight3D.new()
	moon.light_color = Color(0.5, 0.6, 0.9)
	moon.light_energy = 0.1
	moon.rotation_degrees = Vector3(-35.0, -25.0, 0.0)
	moon.shadow_enabled = false
	root.add_child(moon)


func _table() -> void:
	var tm := _wood_mat(0.62)
	tm.uv1_scale = Vector3(0.48, 0.48, 0.48)
	tm.uv1_offset = Vector3(0.5, 0.0, 0.62)
	var top := MeshInstance3D.new()
	var tb := BoxMesh.new()
	tb.size = Vector3(2.0, 0.06, 1.7)
	top.mesh = tb
	top.material_override = tm
	top.position = Vector3(0, -0.03, -0.1)
	root.add_child(top)
	var apron := MeshInstance3D.new()
	var ab := BoxMesh.new()
	ab.size = Vector3(1.86, 0.12, 1.56)
	apron.mesh = ab
	apron.material_override = _wood_mat(0.5)
	apron.position = Vector3(0, -0.12, -0.1)
	root.add_child(apron)
	for lx in [-0.88, 0.88]:
		for lz in [-0.85, 0.65]:
			var leg := MeshInstance3D.new()
			var lb := BoxMesh.new()
			lb.size = Vector3(0.08, 0.72, 0.08)
			leg.mesh = lb
			leg.material_override = _wood_mat(0.45)
			leg.position = Vector3(lx, -0.42, lz)
			root.add_child(leg)

	# karşıdaki boş sandalye
	var chair_mat := _wood_mat(0.3)
	chair_mat.uv1_scale = Vector3(2.0, 2.0, 2.0)
	var parts := [
		[Vector3(0.5, 0.05, 0.45), Vector3(0, -0.3, -1.3)],
		[Vector3(0.05, 0.95, 0.05), Vector3(-0.23, 0.15, -1.53)],
		[Vector3(0.05, 0.95, 0.05), Vector3(0.23, 0.15, -1.53)],
		[Vector3(0.52, 0.09, 0.05), Vector3(0, 0.6, -1.53)],
		[Vector3(0.46, 0.05, 0.04), Vector3(0, 0.3, -1.53)],
		[Vector3(0.04, 0.5, 0.03), Vector3(-0.08, 0.32, -1.53)],
		[Vector3(0.04, 0.5, 0.03), Vector3(0.08, 0.32, -1.53)],
	]
	for p in parts:
		var mi := MeshInstance3D.new()
		var bm := BoxMesh.new()
		bm.size = p[0]
		mi.mesh = bm
		mi.material_override = chair_mat
		mi.position = p[1]
		root.add_child(mi)


func _board() -> void:
	board = Node3D.new()
	root.add_child(board)
	var bs := BoardLayout.BOARD_SIZE
	var base := MeshInstance3D.new()
	var bb := BoxMesh.new()
	bb.size = Vector3(bs.x * 0.985, 0.012, bs.y * 0.985)
	base.mesh = bb
	base.material_override = _wood_mat(0.3)
	base.position.y = 0.006
	board.add_child(base)

	var top := MeshInstance3D.new()
	var q := QuadMesh.new()
	q.size = bs
	top.mesh = q
	top.rotation.x = -PI * 0.5
	top.position.y = BOARD_Y
	var m := StandardMaterial3D.new()
	m.albedo_texture = _tex("board_albedo.png")
	m.albedo_color = Color(0.72, 0.68, 0.64)
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR
	m.alpha_scissor_threshold = 0.5
	m.normal_enabled = true
	m.normal_texture = _tex("board_normal.png")
	m.normal_scale = 0.6
	m.roughness = 0.5
	m.metallic_specular = 0.45
	top.material_override = m
	board.add_child(top)

	_board_letters()

	highlight = MeshInstance3D.new()
	var hq := QuadMesh.new()
	hq.size = Vector2(0.17, 0.17)
	highlight.mesh = hq
	highlight.rotation.x = -PI * 0.5
	highlight.position.y = BOARD_Y + 0.001
	highlight_mat = StandardMaterial3D.new()
	highlight_mat.albedo_texture = _tex("glow.png")
	highlight_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	highlight_mat.blend_mode = BaseMaterial3D.BLEND_MODE_ADD
	highlight_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	highlight_mat.albedo_color = Color(1.0, 0.62, 0.3, 0.0)
	highlight.material_override = highlight_mat
	highlight.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	board.add_child(highlight)


const INK := Color(0.13, 0.06, 0.03)
const INK_OUTLINE := Color(0.98, 0.86, 0.62, 0.32)
const GLOW := Color(1.0, 0.78, 0.42)
const GLOW_OUTLINE := Color(0.95, 0.25, 0.04, 0.95)


## Harfler, rakamlar, EVET/HAYIR/VEDA tahtanın üzerine gerçek 3D yazı olarak yerleştirilir.
## Dokudan bağımsız oldukları için her cihazda net ve okunaklı görünürler.
func _board_letters() -> void:
	for old in letters.values():
		(old as Node).queue_free()
	letters.clear()
	var font: Font = load("res://assets/fonts/Cinzel-Bold.ttf")
	for key in BoardLayout.targets().keys():
		if key == "CENTER":
			continue
		var l := Label3D.new()
		l.text = BoardLayout.label(key)
		l.font = font
		l.font_size = 128
		var em: float = float(BoardLayout.size(key)) / 2048.0
		l.pixel_size = em / 128.0
		l.modulate = INK
		l.outline_size = 10
		l.outline_modulate = INK_OUTLINE
		l.shaded = false
		l.double_sided = false
		l.texture_filter = BaseMaterial3D.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
		l.render_priority = 1
		l.outline_render_priority = 0
		var ang: float = BoardLayout.angle(key)
		l.transform.basis = Basis(Vector3.UP, -ang) * Basis(Vector3.RIGHT, -PI * 0.5)
		var p := board_to_world(BoardLayout.uv(key), BOARD_Y + 0.0012)
		l.position = p
		l.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		board.add_child(l)
		letters[key] = l


## Dil değişince tahtadaki yazıları yeni alfabeyle yeniden kurar.
func rebuild_letters() -> void:
	_board_letters()


## Fincanın durduğu yazıyı parlatır. strong=false: sürüklerken hafif belirginleşme.
func light_letter(key: String, strong: bool = true) -> void:
	var l: Label3D = letters.get(key)
	if l == null:
		return
	var tw := l.create_tween()
	if strong:
		tw.set_parallel(true)
		tw.tween_property(l, "modulate", GLOW, 0.12)
		tw.tween_property(l, "outline_modulate", GLOW_OUTLINE, 0.12)
		tw.tween_property(l, "scale", Vector3.ONE * 1.35, 0.15)
		tw.chain().tween_interval(0.9)
		tw.chain().set_parallel(true)
		tw.tween_property(l, "modulate", INK, 1.4)
		tw.tween_property(l, "outline_modulate", INK_OUTLINE, 1.4)
		tw.tween_property(l, "scale", Vector3.ONE, 1.0)
	else:
		tw.set_parallel(true)
		tw.tween_property(l, "modulate", INK.lerp(GLOW, 0.55), 0.1)
		tw.tween_property(l, "scale", Vector3.ONE * 1.15, 0.1)
		tw.chain().set_parallel(true)
		tw.tween_property(l, "modulate", INK, 0.6)
		tw.tween_property(l, "scale", Vector3.ONE, 0.6)


## Dünya konumuna en yakın yazı (yarıçap içinde), yoksa "".
func nearest_letter(world: Vector3, radius: float = 0.045) -> String:
	var best := ""
	var bd := radius
	for key in letters.keys():
		var p: Vector3 = (letters[key] as Label3D).position
		var d := Vector2(p.x - world.x, p.z - world.z).length()
		if d < bd:
			bd = d
			best = key
	return best


func _candles() -> void:
	# [x, z, yükseklik, gölge]
	var defs := [
		[0.0, -0.66, 0.19, true],
		[-0.63, -0.5, 0.22, false],
		[0.62, -0.55, 0.26, false],
		[-0.57, 0.26, 0.12, false],
		[0.58, 0.3, 0.15, false],
	]
	for d in defs:
		var c := Candle.new()
		c.height = d[2]
		c.cast_shadow = d[3]
		c.light_energy = 0.95 if d[3] else 0.6
		c.light_range = 1.9
		c.position = Vector3(d[0], 0.0, d[1])
		root.add_child(c)
		candles.append(c)


func _particles() -> void:
	# sis
	var fog := CPUParticles3D.new()
	fog.amount = 14
	fog.lifetime = 24.0
	fog.preprocess = 24.0
	fog.emission_shape = CPUParticles3D.EMISSION_SHAPE_BOX
	fog.emission_box_extents = Vector3(1.3, 0.12, 1.0)
	fog.position = Vector3(0, 0.22, -0.35)
	fog.direction = Vector3(1, 0.05, 0)
	fog.spread = 40.0
	fog.gravity = Vector3.ZERO
	fog.initial_velocity_min = 0.015
	fog.initial_velocity_max = 0.04
	fog.angular_velocity_min = -6.0
	fog.angular_velocity_max = 6.0
	fog.angle_min = 0.0
	fog.angle_max = 360.0
	fog.scale_amount_min = 0.7
	fog.scale_amount_max = 1.5
	var ramp := Gradient.new()
	ramp.set_color(0, Color(0.7, 0.68, 0.72, 0.0))
	ramp.set_color(1, Color(0.7, 0.68, 0.72, 0.0))
	ramp.add_point(0.3, Color(0.7, 0.68, 0.72, 0.13))
	ramp.add_point(0.7, Color(0.7, 0.68, 0.72, 0.13))
	fog.color_ramp = ramp
	var fq := QuadMesh.new()
	fq.size = Vector2(1.1, 1.1)
	var fmat := StandardMaterial3D.new()
	fmat.albedo_texture = _tex("smoke.png")
	fmat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	fmat.vertex_color_use_as_albedo = true
	fmat.billboard_mode = BaseMaterial3D.BILLBOARD_PARTICLES
	fmat.shading_mode = BaseMaterial3D.SHADING_MODE_PER_VERTEX
	fmat.depth_draw_mode = BaseMaterial3D.DEPTH_DRAW_DISABLED
	fq.material = fmat
	fog.mesh = fq
	fog.local_coords = false
	root.add_child(fog)

	# toz parçacıkları
	var dust := CPUParticles3D.new()
	dust.amount = 70
	dust.lifetime = 14.0
	dust.preprocess = 14.0
	dust.emission_shape = CPUParticles3D.EMISSION_SHAPE_BOX
	dust.emission_box_extents = Vector3(0.9, 0.45, 0.8)
	dust.position = Vector3(0, 0.5, -0.1)
	dust.direction = Vector3(0, 1, 0)
	dust.spread = 180.0
	dust.gravity = Vector3(0, -0.004, 0)
	dust.initial_velocity_min = 0.003
	dust.initial_velocity_max = 0.015
	dust.scale_amount_min = 0.4
	dust.scale_amount_max = 1.2
	var dramp := Gradient.new()
	dramp.set_color(0, Color(1, 0.8, 0.55, 0.0))
	dramp.set_color(1, Color(1, 0.8, 0.55, 0.0))
	dramp.add_point(0.25, Color(1, 0.8, 0.55, 0.55))
	dramp.add_point(0.75, Color(1, 0.8, 0.55, 0.55))
	dust.color_ramp = dramp
	var dq := QuadMesh.new()
	dq.size = Vector2(0.009, 0.009)
	var dmat := StandardMaterial3D.new()
	dmat.albedo_texture = _tex("glow.png")
	dmat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	dmat.blend_mode = BaseMaterial3D.BLEND_MODE_ADD
	dmat.vertex_color_use_as_albedo = true
	dmat.billboard_mode = BaseMaterial3D.BILLBOARD_PARTICLES
	dmat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	dq.material = dmat
	dust.mesh = dq
	root.add_child(dust)


func _figure() -> void:
	shadow_figure = Sprite3D.new()
	shadow_figure.texture = _tex("shadow_figure.png")
	shadow_figure.pixel_size = 0.0016
	shadow_figure.shaded = false
	shadow_figure.transparent = true
	shadow_figure.alpha_cut = SpriteBase3D.ALPHA_CUT_DISABLED
	shadow_figure.position = Vector3(0.0, 0.55, -1.35)
	shadow_figure.modulate = Color(1, 1, 1, 0)
	shadow_figure.visible = false
	shadow_figure.no_depth_test = false
	root.add_child(shadow_figure)


# ---------------- yardımcılar ----------------
func board_to_world(uv: Vector2, y: float = BOARD_Y) -> Vector3:
	var bs := BoardLayout.BOARD_SIZE
	return Vector3((uv.x - 0.5) * bs.x, y, (uv.y - 0.5) * bs.y)


func target_world(key: String) -> Vector3:
	var uv: Vector2 = BoardLayout.uv(key)
	return board_to_world(uv)
