class_name SettingsPanel
extends Control
## Ayarlar penceresi. Menüde ve oyun içinde (duraklatma) kullanılır.

signal closed
signal main_menu_requested

var show_main_menu_button := false

const VOICE_OPTIONS := ["rastgele", "kadin", "erkek"]
const VOICE_KEYS := {"rastgele": "v_random", "kadin": "v_female", "erkek": "v_male"}

var _voice_btn: Button


func _init(in_game: bool = false) -> void:
	show_main_menu_button = in_game


func _ready() -> void:
	theme = UITheme.get_theme()
	process_mode = Node.PROCESS_MODE_ALWAYS
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_STOP

	var dim := ColorRect.new()
	dim.color = Color(0, 0, 0, 0.78)
	dim.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(dim)

	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(center)

	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(900, 0)
	center.add_child(panel)

	# küçük ekranlarda kaydırılabilir
	var scroll := ScrollContainer.new()
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	scroll.custom_minimum_size = Vector2(0, minf(1640.0, get_viewport_rect().size.y - 220.0))
	panel.add_child(scroll)
	var box := VBoxContainer.new()
	box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	box.add_theme_constant_override("separation", 18)
	scroll.add_child(box)

	var title := UITheme.label(Loc.t("settings"), 64, UITheme.COL_ACCENT, UITheme.FONT_TITLE)
	box.add_child(title)
	box.add_child(_sep())

	var gs := GameSettings
	box.add_child(_slider_row(Loc.t("vol_master"), gs.master_volume, "master_volume"))
	box.add_child(_slider_row(Loc.t("vol_music"), gs.music_volume, "music_volume"))
	box.add_child(_slider_row(Loc.t("vol_sfx"), gs.sfx_volume, "sfx_volume"))
	box.add_child(_slider_row(Loc.t("vol_voice"), gs.voice_volume, "voice_volume"))
	box.add_child(_sep())
	box.add_child(_check(Loc.t("sound_enabled"), gs.sound_enabled, "sound_enabled"))
	box.add_child(_check(Loc.t("vibration"), gs.vibration, "vibration"))
	box.add_child(_check(Loc.t("shake"), gs.screen_shake, "screen_shake"))
	box.add_child(_check(Loc.t("shadows"), gs.shadows, "shadows"))

	var lang_btn := UITheme.button(Loc.t("language") % Loc.LANG_NAMES[Loc.lang])
	lang_btn.add_theme_font_size_override("font_size", 40)
	lang_btn.pressed.connect(func() -> void:
		Loc.next_language()
		_rebuild())
	box.add_child(lang_btn)

	_voice_btn = UITheme.button("")
	_voice_btn.pressed.connect(_cycle_voice)
	_update_voice_text()
	box.add_child(_voice_btn)

	var reset := UITheme.button(Loc.t("reset_mem"))
	reset.add_theme_font_size_override("font_size", 38)
	var armed := [false]
	reset.pressed.connect(func() -> void:
		if not armed[0]:
			armed[0] = true
			reset.text = Loc.t("reset_sure")
		else:
			SpiritMemory.reset_all()
			reset.text = Loc.t("reset_done")
			reset.disabled = true)
	box.add_child(reset)
	box.add_child(_sep())
	if show_main_menu_button:
		var menu_btn := UITheme.button(Loc.t("to_menu"))
		menu_btn.pressed.connect(func() -> void: main_menu_requested.emit())
		box.add_child(menu_btn)
	var close := UITheme.button(Loc.t("close"))
	close.pressed.connect(_close)
	box.add_child(close)

	modulate.a = 0.0
	create_tween().tween_property(self, "modulate:a", 1.0, 0.25)


## Dil değişince paneli yeni dille yeniden kurar.
func _rebuild() -> void:
	var p := SettingsPanel.new(show_main_menu_button)
	get_parent().add_child(p)
	for c in closed.get_connections():
		p.closed.connect(c["callable"])
	for c in main_menu_requested.get_connections():
		p.main_menu_requested.connect(c["callable"])
	p.modulate.a = 1.0
	queue_free()


func _sep() -> Control:
	var c := ColorRect.new()
	c.color = Color(0.5, 0.33, 0.2, 0.35)
	c.custom_minimum_size = Vector2(0, 2)
	return c


func _slider_row(text: String, value: float, key: String) -> Control:
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 6)
	var l := UITheme.label(text, 42, UITheme.COL_TEXT)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	v.add_child(l)
	var s := HSlider.new()
	s.min_value = 0.0
	s.max_value = 1.0
	s.step = 0.05
	s.value = value
	s.custom_minimum_size = Vector2(0, 64)
	s.focus_mode = Control.FOCUS_NONE
	s.value_changed.connect(func(val: float) -> void: GameSettings.set_value(key, val))
	v.add_child(s)
	return v


func _check(text: String, value: bool, key: String) -> Control:
	var c := CheckButton.new()
	c.text = text
	c.button_pressed = value
	c.focus_mode = Control.FOCUS_NONE
	c.custom_minimum_size = Vector2(0, 78)
	c.toggled.connect(func(on: bool) -> void:
		AudioManager.click()
		GameSettings.set_value(key, on))
	return c


func _cycle_voice() -> void:
	var i := VOICE_OPTIONS.find(GameSettings.spirit_voice)
	i = (i + 1) % VOICE_OPTIONS.size()
	GameSettings.set_value("spirit_voice", VOICE_OPTIONS[i])
	_update_voice_text()


func _update_voice_text() -> void:
	_voice_btn.text = Loc.t("lost_voice") % Loc.t(VOICE_KEYS.get(GameSettings.spirit_voice, "v_random"))


func _close() -> void:
	var tw := create_tween()
	tw.tween_property(self, "modulate:a", 0.0, 0.2)
	await tw.finished
	closed.emit()
	queue_free()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		get_viewport().set_input_as_handled()
		_close()
