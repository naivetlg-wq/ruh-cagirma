class_name Candle
extends Node3D
## Gerçekçi titreyen mum: balmumu gövde, fitil, alev (shader) ve titreyen ışık.

const FLAME_SHADER := preload("res://shaders/flame.gdshader")

@export var height := 0.16
@export var radius := 0.028
@export var light_energy := 1.25
@export var light_range := 2.2
@export var cast_shadow := false

var lit := true
var _light: OmniLight3D
var _flame: MeshInstance3D
var _flame_mat: ShaderMaterial
var _t := 0.0
var _seed := 0.0
var _lit_factor := 1.0
var _dip := 0.0
var _color_override := Color(1, 1, 1)
var _base_color := Color(1.0, 0.6, 0.3)
var _gust := 0.0


func _ready() -> void:
	_seed = randf() * 100.0
	_t = _seed
	_build()


func _build() -> void:
	var wax_mat := StandardMaterial3D.new()
	wax_mat.albedo_color = Color(0.86, 0.8, 0.68)
	wax_mat.roughness = 0.55
	# Balmumunun içinden ışık geçiyormuş gibi hafif parlama
	wax_mat.emission_enabled = true
	wax_mat.emission = Color(0.55, 0.28, 0.08)
	wax_mat.emission_energy_multiplier = 0.08
	wax_mat.rim_enabled = true
	wax_mat.rim = 0.3

	var body := MeshInstance3D.new()
	var cyl := CylinderMesh.new()
	cyl.top_radius = radius * 0.97
	cyl.bottom_radius = radius
	cyl.height = height
	cyl.radial_segments = 20
	cyl.rings = 2
	body.mesh = cyl
	body.material_override = wax_mat
	body.position.y = height * 0.5
	add_child(body)

	# erimiş balmumu damlası (kenarda)
	var drip := MeshInstance3D.new()
	var cap := CapsuleMesh.new()
	cap.radius = radius * 0.22
	cap.height = height * 0.45
	drip.mesh = cap
	drip.material_override = wax_mat
	drip.position = Vector3(radius * 0.92, height * 0.72, 0.0)
	drip.rotation.y = randf() * TAU
	add_child(drip)

	# tabak
	var dish := MeshInstance3D.new()
	var dmesh := CylinderMesh.new()
	dmesh.top_radius = radius * 2.0
	dmesh.bottom_radius = radius * 1.7
	dmesh.height = 0.01
	dish.mesh = dmesh
	var metal := StandardMaterial3D.new()
	metal.albedo_color = Color(0.32, 0.24, 0.14)
	metal.metallic = 0.85
	metal.roughness = 0.38
	dish.material_override = metal
	dish.position.y = 0.005
	add_child(dish)

	# fitil
	var wick := MeshInstance3D.new()
	var wm := CylinderMesh.new()
	wm.top_radius = 0.0018
	wm.bottom_radius = 0.0022
	wm.height = 0.014
	wm.radial_segments = 6
	wick.mesh = wm
	var wick_mat := StandardMaterial3D.new()
	wick_mat.albedo_color = Color(0.05, 0.04, 0.03)
	wick.material_override = wick_mat
	wick.position.y = height + 0.007
	add_child(wick)

	# alev
	_flame = MeshInstance3D.new()
	var q := QuadMesh.new()
	q.size = Vector2(0.05, 0.11)
	_flame.mesh = q
	_flame_mat = ShaderMaterial.new()
	_flame_mat.shader = FLAME_SHADER
	_flame_mat.set_shader_parameter("seed", _seed)
	_flame.material_override = _flame_mat
	_flame.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	_flame.position.y = height + 0.045
	_flame.custom_aabb = AABB(Vector3(-0.1, -0.1, -0.1), Vector3(0.2, 0.25, 0.2))
	add_child(_flame)

	_light = OmniLight3D.new()
	_light.light_color = _base_color
	_light.light_energy = light_energy
	_light.omni_range = light_range
	_light.omni_attenuation = 1.6
	_light.position.y = height + 0.06
	_light.shadow_enabled = cast_shadow and GameSettings.shadows
	_light.shadow_bias = 0.03
	_light.shadow_normal_bias = 1.2
	_light.light_specular = 0.6
	add_child(_light)
	GameSettings.changed.connect(_on_settings)


func _on_settings() -> void:
	_light.shadow_enabled = cast_shadow and GameSettings.shadows


func _process(delta: float) -> void:
	_t += delta
	var target := 1.0 if lit else 0.0
	_lit_factor = move_toward(_lit_factor, target, delta * (6.0 if not lit else 1.5))
	# rastgele kısa sönümler (hava akımı)
	if lit and randf() < delta * 0.25:
		_dip = randf_range(0.15, 0.4)
	_dip = move_toward(_dip, 0.0, delta * 1.2)
	_gust = move_toward(_gust, 0.0, delta * 0.8)
	var f := sin(_t * 9.1) * 0.06 + sin(_t * 15.7 + 1.1) * 0.05 + sin(_t * 23.3 + 2.7) * 0.03
	f += (randf() - 0.5) * 0.05
	var flicker := clampf(1.0 + f - _dip - _gust * 0.5 * (0.5 + 0.5 * sin(_t * 30.0)), 0.2, 1.3)
	_light.light_energy = light_energy * flicker * _lit_factor
	_light.light_color = _base_color * _color_override
	_light.position.x = sin(_t * 7.3) * 0.004
	_light.position.z = cos(_t * 6.1) * 0.004
	_flame_mat.set_shader_parameter("intensity", _lit_factor * clampf(flicker, 0.5, 1.2))
	_flame_mat.set_shader_parameter("tint", Vector3(_color_override.r, _color_override.g, _color_override.b))
	_flame.visible = _lit_factor > 0.01


func blow_out() -> void:
	lit = false


func relight() -> void:
	lit = true
	_lit_factor = 0.0


func gust(amount: float = 1.0) -> void:
	_gust = maxf(_gust, amount)


## Korku anlarında ışığın rengini değiştirir (ör. soğuk mavi / kızıl).
func set_color_override(c: Color, time: float = 0.3) -> void:
	var tw := create_tween()
	tw.tween_property(self, "_color_override", c, time)
