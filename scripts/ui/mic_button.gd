class_name MicButton
extends Control
## Yuvarlak mikrofon butonu (kodla çizilir). Hazırken nabız gibi parlar.

signal pressed

var ready_to_ask := false:
	set(v):
		ready_to_ask = v
		queue_redraw()
var listening := false:
	set(v):
		listening = v
		queue_redraw()

var _t := 0.0
var _down := false


func _ready() -> void:
	custom_minimum_size = Vector2(210, 210)
	mouse_filter = Control.MOUSE_FILTER_STOP


func _process(delta: float) -> void:
	_t += delta
	if ready_to_ask or listening:
		queue_redraw()


func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			_down = true
			queue_redraw()
		elif _down:
			_down = false
			queue_redraw()
			if ready_to_ask and not listening:
				AudioManager.click()
				pressed.emit()
		accept_event()


func _draw() -> void:
	var c := size * 0.5
	var r := minf(size.x, size.y) * 0.5 - 12.0
	var active := ready_to_ask or listening
	var base_col := Color(0.85, 0.55, 0.3) if active else Color(0.4, 0.35, 0.3)
	if active:
		var pulse := 0.5 + 0.5 * sin(_t * (9.0 if listening else 3.0))
		for i in 3:
			var rr := r + 6.0 + i * 10.0 + pulse * 8.0
			draw_arc(c, rr, 0.0, TAU, 64, Color(base_col.r, base_col.g, base_col.b, (0.28 - i * 0.08) * (0.5 + pulse * 0.5)), 4.0, true)
	draw_circle(c, r, Color(0.05, 0.035, 0.03, 0.92 if not _down else 1.0))
	draw_arc(c, r, 0.0, TAU, 72, base_col, 4.0, true)
	if listening:
		draw_circle(c, r - 4.0, Color(0.45, 0.06, 0.04, 0.5 + 0.2 * sin(_t * 9.0)))
	# mikrofon simgesi
	var s := r / 70.0
	var head := Rect2(c + Vector2(-16, -46) * s, Vector2(32, 58) * s)
	draw_rect(Rect2(head.position + Vector2(0, 16 * s), Vector2(head.size.x, head.size.y - 32 * s)), base_col)
	draw_circle(head.position + Vector2(16, 16) * s, 16 * s, base_col)
	draw_circle(head.position + Vector2(16, 42) * s, 16 * s, base_col)
	draw_arc(c + Vector2(0, 2) * s, 28 * s, 0.15, PI - 0.15, 24, base_col, 5.0 * s, true)
	draw_line(c + Vector2(0, 30) * s, c + Vector2(0, 46) * s, base_col, 5.0 * s, true)
	draw_line(c + Vector2(-16, 46) * s, c + Vector2(16, 46) * s, base_col, 5.0 * s, true)
