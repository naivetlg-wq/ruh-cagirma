extends Control
## 1) Açılış ekranı  2) Korkutucu giriş animasyonu  -> Ana menü
## Ekrana dokunarak atlanabilir.

const LINES := ["intro_1", "intro_2", "intro_3", "intro_4"]

var _backdrop: MenuBackdrop
var _warning: Label
var _line: Label
var _title: Label
var _tap: Label
var _skipping := false
var _done := false
var _t := 0.0


func _ready() -> void:
	theme = UITheme.get_theme()
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	_backdrop = MenuBackdrop.new(false)
	add_child(_backdrop)
	_backdrop.modulate.a = 0.0

	_warning = UITheme.label(Loc.t("warn"), 46, UITheme.COL_DIM, UITheme.FONT_ITALIC)
	_center(_warning)
	_warning.modulate.a = 0.0

	_line = UITheme.label("", 54, UITheme.COL_TEXT, UITheme.FONT_ITALIC)
	_center(_line)
	_line.modulate.a = 0.0

	_title = UITheme.label(Loc.t("title"), UITheme.fit_size(Loc.t("title"), 120, 940), Color(0.9, 0.55, 0.3), UITheme.FONT_TITLE)
	_title.add_theme_color_override("font_shadow_color", Color(0.7, 0.1, 0.02, 0.6))
	_title.add_theme_constant_override("shadow_outline_size", 30)
	_center(_title)
	_title.modulate.a = 0.0

	_tap = UITheme.label(Loc.t("tap"), 36, UITheme.COL_DIM, UITheme.FONT_ITALIC)
	_tap.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	_tap.offset_top = -200
	_tap.offset_bottom = -120
	_tap.modulate.a = 0.0
	add_child(_tap)

	_run()


func _center(l: Label) -> void:
	l.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	l.offset_left = 70
	l.offset_right = -70
	l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	add_child(l)


func _fade(node: CanvasItem, to: float, time: float) -> void:
	var tw := create_tween()
	tw.tween_property(node, "modulate:a", to, time)
	await tw.finished


func _wait(t: float) -> void:
	var tw := create_tween()
	tw.tween_interval(t)
	await tw.finished


func _run() -> void:
	# 1) Açılış ekranı
	await _wait(0.6)
	await _fade(_warning, 1.0, 1.2)
	_fade(_tap, 0.6, 1.0)
	await _wait(2.4)
	await _fade(_warning, 0.0, 1.0)
	if _skipping:
		return
	# 2) Giriş animasyonu
	AudioManager.play_loop("wind", "wind_loop.ogg", -10.0, 3.0)
	AudioManager.play_sfx("match_strike.ogg", -4.0)
	await _wait(0.3)
	_fade(_backdrop, 1.0, 2.5)
	for i in LINES.size():
		if _skipping:
			return
		_line.text = Loc.t(LINES[i])
		if i == 2:
			AudioManager.play_sfx("wood_creak_2.ogg", -6.0)
		if i == 3:
			AudioManager.play_sfx("heartbeat.ogg", -6.0)
		await _fade(_line, 1.0, 1.1)
		await _wait(2.1)
		await _fade(_line, 0.0, 0.8)
	if _skipping:
		return
	# fısıltı + başlık
	_backdrop.blackout(0.4)
	var d := AudioManager.play_voice("intro_not_alone")
	await _wait(0.5)
	AudioManager.play_sfx("scare_stinger.ogg", -10.0)
	await _fade(_title, 1.0, 0.6)
	await _wait(maxf(d - 0.6, 1.5))
	_go_menu()


func _process(delta: float) -> void:
	_t += delta
	if _title.modulate.a > 0.5 and randf() < delta * 3.0:
		_title.modulate.a = randf_range(0.55, 1.0)


func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		_skip()
	elif event is InputEventScreenTouch and event.pressed:
		_skip()


func _skip() -> void:
	if _skipping:
		return
	_skipping = true
	_go_menu()


func _go_menu() -> void:
	if _done:
		return
	_done = true
	if LiveBridge.aktif:
		# canlı yayın modu: menüyü atla, doğrudan odaya (Kara Ruh)
		SceneRouter.selected_spirit = "kara"
		SceneRouter.go(SceneRouter.SEANCE, 0.8, 1.0)
		return
	SceneRouter.go(SceneRouter.MENU, 0.8, 1.0)
