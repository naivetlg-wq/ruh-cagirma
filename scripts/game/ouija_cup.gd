class_name OuijaCup
extends Node3D
## Tahtanın üzerindeki ters çevrilmiş cam fincan.
## - Oyuncu parmağıyla sürükleyebilir (hafif dirençle).
## - Ruh cevap verirken kendi kendine, doğal eğrilerle harflere gider.
## - Hareket hızına göre cam sürtünme sesi ve titreşim.

signal arrived

const RADIUS := 0.072
const HEIGHT := 0.105

var bounds := Rect2(-0.45, -0.39, 0.9, 0.78)  # x,z sınırları (tahta üzeri)
var dragging := false
var drag_target := Vector3.ZERO
var autopilot := false
var tremble := 0.0          # 0..1 düşünürken/korkuda titreme
var spirit_glow := 0.0:     # fincanın altındaki soluk ışık
	set(v):
		spirit_glow = v
		if _glow_mat:
			_glow_mat.albedo_color = Color(0.75, 0.85, 1.0, clampf(v, 0.0, 1.0) * 0.55)

var _visual: Node3D
var _glow: MeshInstance3D
var _glow_mat: StandardMaterial3D
var _last_pos := Vector3.ZERO
var _speed := 0.0
var _slide_db := -60.0
var _move_tween: Tween
var _p0: Vector3
var _p1: Vector3
var _pc: Vector3


func _ready() -> void:
	_build()
	_last_pos = position
	drag_target = position
	AudioManager.play_loop("cup_slide", "glass_slide_loop.ogg", -60.0, 0.1)


func _exit_tree() -> void:
	AudioManager.stop_loop("cup_slide", 0.2)


func _build() -> void:
	_visual = Node3D.new()
	add_child(_visual)

	# Cam gövde (ters çevrilmiş bardak: ağız aşağıda, taban yukarıda)
	var glass := StandardMaterial3D.new()
	glass.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	glass.albedo_color = Color(0.78, 0.86, 0.9, 0.16)
	glass.roughness = 0.04
	glass.metallic = 0.0
	glass.metallic_specular = 1.0
	glass.rim_enabled = true
	glass.rim = 1.0
	glass.rim_tint = 0.2
	glass.cull_mode = BaseMaterial3D.CULL_BACK

	var body := MeshInstance3D.new()
	var cyl := CylinderMesh.new()
	cyl.bottom_radius = RADIUS
	cyl.top_radius = RADIUS * 0.82
	cyl.height = HEIGHT
	cyl.radial_segments = 40
	cyl.rings = 3
	cyl.cap_top = false
	cyl.cap_bottom = false
	body.mesh = cyl
	body.material_override = glass
	body.position.y = HEIGHT * 0.5
	body.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON
	_visual.add_child(body)

	# iç yüzey (kalınlık hissi)
	var inner := MeshInstance3D.new()
	var icyl := cyl.duplicate() as CylinderMesh
	icyl.bottom_radius = RADIUS * 0.93
	icyl.top_radius = RADIUS * 0.76
	inner.mesh = icyl
	var glass_in := glass.duplicate() as StandardMaterial3D
	glass_in.cull_mode = BaseMaterial3D.CULL_FRONT
	glass_in.albedo_color = Color(0.7, 0.8, 0.85, 0.1)
	inner.material_override = glass_in
	inner.position.y = HEIGHT * 0.5
	_visual.add_child(inner)

	# kalın cam taban (üstte)
	var base := MeshInstance3D.new()
	var bcyl := CylinderMesh.new()
	bcyl.top_radius = RADIUS * 0.82
	bcyl.bottom_radius = RADIUS * 0.8
	bcyl.height = 0.016
	bcyl.radial_segments = 40
	base.mesh = bcyl
	var thick := glass.duplicate() as StandardMaterial3D
	thick.albedo_color = Color(0.8, 0.9, 0.92, 0.35)
	base.material_override = thick
	base.position.y = HEIGHT - 0.008
	_visual.add_child(base)

	# alt kenar halkası (ağız)
	var rim := MeshInstance3D.new()
	var tor := TorusMesh.new()
	tor.inner_radius = RADIUS * 0.93
	tor.outer_radius = RADIUS * 1.0
	tor.rings = 40
	tor.ring_segments = 8
	rim.mesh = tor
	var rim_mat := glass.duplicate() as StandardMaterial3D
	rim_mat.albedo_color = Color(0.85, 0.92, 0.95, 0.45)
	rim.material_override = rim_mat
	rim.position.y = 0.003
	_visual.add_child(rim)

	# yumuşak gölge
	var shadow := MeshInstance3D.new()
	var sq := QuadMesh.new()
	sq.size = Vector2(RADIUS * 3.2, RADIUS * 3.2)
	shadow.mesh = sq
	shadow.rotation.x = -PI * 0.5
	shadow.position.y = 0.0015
	var smat := StandardMaterial3D.new()
	smat.albedo_texture = load("res://assets/textures/shadow_blob.png")
	smat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	smat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	smat.albedo_color = Color(1, 1, 1, 0.55)
	shadow.material_override = smat
	shadow.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(shadow)

	# ruh ışığı
	_glow = MeshInstance3D.new()
	var gq := QuadMesh.new()
	gq.size = Vector2(RADIUS * 4.0, RADIUS * 4.0)
	_glow.mesh = gq
	_glow.rotation.x = -PI * 0.5
	_glow.position.y = 0.002
	_glow_mat = StandardMaterial3D.new()
	_glow_mat.albedo_texture = load("res://assets/textures/glow.png")
	_glow_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	_glow_mat.blend_mode = BaseMaterial3D.BLEND_MODE_ADD
	_glow_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	_glow.material_override = _glow_mat
	_glow.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(_glow)
	spirit_glow = 0.0


func _process(delta: float) -> void:
	if dragging and not autopilot:
		var tgt := _clamp_to_board(drag_target)
		# hafif direnç: parmağı biraz gecikmeyle takip eder
		position = position.lerp(tgt, 1.0 - exp(-delta * 9.0))

	# hız ve ses
	var v := (position - _last_pos).length() / maxf(delta, 0.0001)
	_last_pos = position
	_speed = lerpf(_speed, v, 1.0 - exp(-delta * 12.0))
	var target_db := -60.0
	if _speed > 0.015:
		target_db = lerpf(-24.0, -2.0, clampf(_speed / 0.9, 0.0, 1.0))
	_slide_db = lerpf(_slide_db, target_db, 1.0 - exp(-delta * 14.0))
	AudioManager.set_loop_volume("cup_slide", _slide_db, 0.0)
	AudioManager.set_loop_pitch("cup_slide", 0.85 + clampf(_speed, 0.0, 1.0) * 0.4)

	# titreme (sadece görsel)
	if tremble > 0.001:
		var a := tremble * 0.004
		_visual.position = Vector3(randf_range(-a, a), 0.0, randf_range(-a, a))
		_visual.rotation.z = randf_range(-a, a) * 3.0
	else:
		_visual.position = Vector3.ZERO
		_visual.rotation.z = 0.0


func _clamp_to_board(p: Vector3) -> Vector3:
	return Vector3(clampf(p.x, bounds.position.x, bounds.end.x), position.y, clampf(p.z, bounds.position.y, bounds.end.y))


func contains_point(world: Vector3, extra: float = 0.05) -> bool:
	var d := Vector2(world.x - position.x, world.z - position.z).length()
	return d <= RADIUS + extra


## Kendi kendine bir noktaya kayar. speed: m/sn. curve: yolun kavis miktarı.
func glide_to(target: Vector3, speed: float = 0.42, curve: float = 1.0) -> void:
	autopilot = true
	dragging = false
	if _move_tween and _move_tween.is_valid():
		_move_tween.kill()
	_p0 = position
	_p1 = _clamp_to_board(Vector3(target.x, position.y, target.z))
	var dist := _p0.distance_to(_p1)
	if dist < 0.004:
		await get_tree().process_frame
		arrived.emit()
		return
	var dir := (_p1 - _p0).normalized()
	var perp := Vector3(-dir.z, 0.0, dir.x)
	_pc = (_p0 + _p1) * 0.5 + perp * randf_range(-0.22, 0.22) * dist * curve
	var dur := clampf(dist / speed, 0.18, 2.2)
	_move_tween = create_tween()
	_move_tween.tween_method(_bezier, 0.0, 1.0, dur).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	await _move_tween.finished
	arrived.emit()


func _bezier(t: float) -> void:
	var a := _p0.lerp(_pc, t)
	var b := _pc.lerp(_p1, t)
	var p := a.lerp(b, t)
	# küçük, canlı sapmalar
	p.x += sin(t * PI * 3.0) * 0.003
	position = p


## Hedefte durduğunda hafif "oturma" hareketi + tık sesi + titreşim.
func settle() -> void:
	AudioManager.play_sfx("glass_tick.ogg", -8.0, randf_range(0.92, 1.08))
	GameSettings.vibrate(35, 0.4)
	var tw := create_tween()
	tw.tween_property(_visual, "scale", Vector3(1.03, 0.97, 1.03), 0.06)
	tw.tween_property(_visual, "scale", Vector3.ONE, 0.18)


func release_autopilot() -> void:
	autopilot = false
	drag_target = position
