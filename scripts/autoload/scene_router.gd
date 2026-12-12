extends Node
## Sahneler arası kararan geçişler.

const SPLASH := "res://scenes/boot/splash.tscn"
const MENU := "res://scenes/menu/main_menu.tscn"
const SEANCE := "res://scenes/game/seance_room.tscn"
const DEMO_END := "res://scenes/end/demo_end.tscn"
const SPIRIT_SELECT := "res://scenes/menu/spirit_select.tscn"

## Ruh seçim ekranında seçilen ruh ("kara", "kayip", "bilinmeyen", "gizli" veya "rastgele")
var selected_spirit := "rastgele"

## Demo sonu ekranına taşınacak bilgiler.
var last_result: Dictionary = {}

var _layer: CanvasLayer
var _fade: ColorRect
var _busy := false


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	_layer = CanvasLayer.new()
	_layer.layer = 100
	add_child(_layer)
	_fade = ColorRect.new()
	_fade.color = Color(0, 0, 0, 0)
	_fade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_fade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_layer.add_child(_fade)


func resolve_spirit() -> String:
	if selected_spirit != "rastgele" and SpiritMemory.is_unlocked(selected_spirit):
		return selected_spirit
	var pool: Array = []
	for id in (SpiritContent.SPIRITS["tr"] as Dictionary).keys():
		if SpiritMemory.is_unlocked(id):
			pool.append(id)
	return pool.pick_random()


func go(path: String, fade_out: float = 0.8, fade_in: float = 1.0) -> void:
	if _busy:
		return
	_busy = true
	_fade.mouse_filter = Control.MOUSE_FILTER_STOP
	_fade.color = Color(0, 0, 0, _fade.color.a)
	var tw := create_tween()
	tw.tween_property(_fade, "color:a", 1.0, fade_out)
	await tw.finished
	get_tree().paused = false
	get_tree().change_scene_to_file(path)
	await get_tree().process_frame
	await get_tree().process_frame
	var tw2 := create_tween()
	tw2.tween_property(_fade, "color:a", 0.0, fade_in)
	await tw2.finished
	_fade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_busy = false


func flash(color: Color, time: float = 0.25) -> void:
	_fade.color = Color(color.r, color.g, color.b, color.a)
	var tw := create_tween()
	tw.tween_property(_fade, "color:a", 0.0, time)
