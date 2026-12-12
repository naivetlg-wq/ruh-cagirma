extends Control
## Ana menü: OYUNA BAŞLA, SES AÇ/KAPAT, AYARLAR, OYUNDAN ÇIK

var _backdrop: MenuBackdrop
var _title: Label
var _sound_btn: Button
var _t := 0.0
var _next_flicker := 4.0
var _quit_confirm: Control


func _ready() -> void:
	theme = UITheme.get_theme()
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	get_tree().paused = false

	_backdrop = MenuBackdrop.new(true)
	add_child(_backdrop)

	var box := VBoxContainer.new()
	box.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	box.offset_left = 110
	box.offset_right = -110
	box.offset_top = 260
	box.offset_bottom = -200
	box.add_theme_constant_override("separation", 30)
	add_child(box)

	_title = UITheme.label(Loc.t("title_menu"), UITheme.fit_size(Loc.t("title_menu"), 150, 860), Color(0.92, 0.58, 0.32), UITheme.FONT_TITLE)
	_title.add_theme_color_override("font_shadow_color", Color(0.75, 0.12, 0.03, 0.55))
	_title.add_theme_constant_override("shadow_outline_size", 34)
	_title.add_theme_constant_override("line_spacing", -20)
	box.add_child(_title)

	var sub := UITheme.label(Loc.t("brand"), 40, UITheme.COL_DIM, UITheme.FONT_TITLE_REG)
	box.add_child(sub)

	var spacer := Control.new()
	spacer.size_flags_vertical = Control.SIZE_EXPAND_FILL
	box.add_child(spacer)

	var start := UITheme.button(Loc.t("start"), 150)
	start.add_theme_font_size_override("font_size", 56)
	start.pressed.connect(_on_start)
	box.add_child(start)

	_sound_btn = UITheme.button("")
	_sound_btn.pressed.connect(_toggle_sound)
	box.add_child(_sound_btn)
	_update_sound_text()

	var settings := UITheme.button(Loc.t("settings"))
	settings.pressed.connect(_open_settings)
	box.add_child(settings)

	var quit := UITheme.button(Loc.t("quit"))
	quit.pressed.connect(_ask_quit)
	box.add_child(quit)

	var ver := UITheme.label(Loc.t("version"), 30, Color(0.4, 0.36, 0.32))
	box.add_child(ver)

	AudioManager.stop_all_loops(1.0)
	AudioManager.play_music("menu_theme.ogg", 2.5, -3.0)
	AudioManager.play_loop("wind", "wind_loop.ogg", -18.0, 2.0)


func _process(delta: float) -> void:
	_t += delta
	_next_flicker -= delta
	if _next_flicker <= 0.0:
		_next_flicker = randf_range(5.0, 12.0)
		_flicker()


func _flicker() -> void:
	var tw := create_tween()
	for i in randi_range(2, 4):
		tw.tween_property(_title, "modulate:a", randf_range(0.1, 0.4), 0.04)
		tw.tween_property(_title, "modulate:a", 1.0, 0.06)
	if randf() < 0.35:
		_backdrop.blackout(0.12)
		AudioManager.play_sfx(["wood_creak_1.ogg", "wood_creak_3.ogg"].pick_random(), -14.0)


func _on_start() -> void:
	AudioManager.play_sfx("ui_bell.ogg", -4.0)
	SceneRouter.go(SceneRouter.SPIRIT_SELECT, 0.8, 1.0)


func _toggle_sound() -> void:
	GameSettings.set_value("sound_enabled", not GameSettings.sound_enabled)
	_update_sound_text()


func _update_sound_text() -> void:
	_sound_btn.text = Loc.t("sound_on") if GameSettings.sound_enabled else Loc.t("sound_off")


func _open_settings() -> void:
	var p := SettingsPanel.new(false)
	add_child(p)
	p.closed.connect(func() -> void: get_tree().reload_current_scene())


func _ask_quit() -> void:
	if is_instance_valid(_quit_confirm):
		return
	_quit_confirm = Control.new()
	_quit_confirm.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(_quit_confirm)
	var dim := ColorRect.new()
	dim.color = Color(0, 0, 0, 0.8)
	dim.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_quit_confirm.add_child(dim)
	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_quit_confirm.add_child(center)
	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(860, 0)
	center.add_child(panel)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 28)
	panel.add_child(v)
	v.add_child(UITheme.label(Loc.t("quit_q"), 50))
	var yes := UITheme.button(Loc.t("quit_yes"))
	yes.pressed.connect(func() -> void: get_tree().quit())
	v.add_child(yes)
	var no := UITheme.button(Loc.t("quit_no"))
	no.pressed.connect(func() -> void: _quit_confirm.queue_free())
	v.add_child(no)


func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_GO_BACK_REQUEST:
		_ask_quit()
