class_name SeanceHUD
extends Control
## Oyun içi arayüz: cevap göstergesi, soru alt yazısı, ipuçları, mikrofon, soru listesi.

signal mic_pressed
signal question_chosen(id: String)
signal custom_question(text: String)
signal farewell_chosen
signal askback_answered(yes: bool)
signal pause_pressed

var mic: MicButton
var answer_label: Label
var question_label: Label
var say_label: Label
var hint_label: Label
var listen_label: Label
var whisper_label: Label
var ring: Control
var ring_progress := 0.0:
	set(v):
		ring_progress = v
		ring.queue_redraw()
var ring_screen_pos := Vector2.ZERO
var ring_visible := false:
	set(v):
		ring_visible = v
		ring.visible = v

var _picker: Control
var _answer_parts: PackedStringArray = []
var _t := 0.0


func _ready() -> void:
	theme = UITheme.get_theme()
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE

	var safe_top := 70

	# Cevap göstergesi (üstte)
	var top := VBoxContainer.new()
	top.set_anchors_preset(Control.PRESET_TOP_WIDE)
	top.offset_top = safe_top + 40
	top.offset_left = 40
	top.offset_right = -40
	top.mouse_filter = Control.MOUSE_FILTER_IGNORE
	top.add_theme_constant_override("separation", 10)
	add_child(top)

	answer_label = UITheme.label("", 76, Color(1.0, 0.82, 0.6), UITheme.FONT_TITLE)
	answer_label.add_theme_color_override("font_shadow_color", Color(0.9, 0.3, 0.05, 0.55))
	answer_label.add_theme_constant_override("shadow_outline_size", 18)
	answer_label.add_theme_constant_override("shadow_offset_x", 0)
	answer_label.add_theme_constant_override("shadow_offset_y", 0)
	answer_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	top.add_child(answer_label)

	question_label = UITheme.label("", 46, Color(0.8, 0.74, 0.66), UITheme.FONT_ITALIC)
	question_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	top.add_child(question_label)

	say_label = UITheme.label("", 48, Color(0.72, 0.82, 0.95), UITheme.FONT_ITALIC)
	say_label.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.9))
	say_label.add_theme_constant_override("shadow_outline_size", 10)
	say_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	top.add_child(say_label)

	# Ayarlar / duraklatma butonu
	var gear := Button.new()
	gear.text = "II"
	gear.focus_mode = Control.FOCUS_NONE
	gear.custom_minimum_size = Vector2(110, 110)
	gear.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	gear.offset_left = -150
	gear.offset_top = safe_top - 30
	gear.offset_right = -40
	gear.offset_bottom = safe_top + 80
	gear.add_theme_font_size_override("font_size", 40)
	gear.pressed.connect(func() -> void:
		AudioManager.click()
		pause_pressed.emit())
	add_child(gear)

	# Alt bölüm: ipucu + mikrofon
	var bottom := VBoxContainer.new()
	bottom.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	bottom.offset_top = -560
	bottom.offset_bottom = -90
	bottom.offset_left = 60
	bottom.offset_right = -60
	bottom.alignment = BoxContainer.ALIGNMENT_END
	bottom.mouse_filter = Control.MOUSE_FILTER_IGNORE
	bottom.add_theme_constant_override("separation", 22)
	add_child(bottom)

	listen_label = UITheme.label(Loc.t("listening"), 44, Color(1, 0.6, 0.45), UITheme.FONT_ITALIC)
	listen_label.modulate.a = 0.0
	listen_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	bottom.add_child(listen_label)

	hint_label = UITheme.label("", 44, Color(0.85, 0.78, 0.68))
	hint_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	bottom.add_child(hint_label)

	var mic_row := CenterContainer.new()
	mic_row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	bottom.add_child(mic_row)
	mic = MicButton.new()
	mic.pressed.connect(func() -> void: mic_pressed.emit())
	mic_row.add_child(mic)

	# Fısıltı yazısı
	whisper_label = UITheme.label("", 52, Color(0.75, 0.8, 0.9), UITheme.FONT_ITALIC)
	whisper_label.set_anchors_preset(Control.PRESET_CENTER)
	whisper_label.custom_minimum_size = Vector2(900, 100)
	whisper_label.position = Vector2(-450, -50)
	whisper_label.modulate.a = 0.0
	whisper_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(whisper_label)

	# Çağırma halkası (fincanın etrafında)
	ring = Control.new()
	ring.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ring.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	ring.draw.connect(_draw_ring)
	ring.visible = false
	add_child(ring)


func _process(delta: float) -> void:
	_t += delta
	if ring.visible:
		ring.queue_redraw()
	if listen_label.modulate.a > 0.0:
		listen_label.modulate.a = 0.55 + 0.45 * sin(_t * 6.0)


func _draw_ring() -> void:
	var c := ring_screen_pos
	var r := 120.0 + sin(_t * 3.0) * 6.0
	ring.draw_arc(c, r, 0.0, TAU, 72, Color(1, 0.7, 0.4, 0.18), 6.0, true)
	if ring_progress > 0.0:
		ring.draw_arc(c, r, -PI * 0.5, -PI * 0.5 + TAU * ring_progress, 72, Color(1, 0.62, 0.3, 0.85), 8.0, true)


# ---------------- Cevap gösterimi ----------------
func clear_answer() -> void:
	_answer_parts.clear()
	answer_label.text = ""
	answer_label.modulate.a = 1.0


func push_answer_part(s: String) -> void:
	if s == " ":
		_answer_parts.append("  ")
	else:
		_answer_parts.append(s)
	var txt := ""
	for i in _answer_parts.size():
		var p := _answer_parts[i]
		if p == "  ":
			txt += "   "
			continue
		if i > 0 and _answer_parts[i - 1] != "  ":
			txt += " - "
		txt += p
	answer_label.text = txt
	var tw := create_tween()
	answer_label.scale = Vector2.ONE
	answer_label.pivot_offset = answer_label.size * 0.5
	tw.tween_property(answer_label, "scale", Vector2(1.06, 1.06), 0.08)
	tw.tween_property(answer_label, "scale", Vector2.ONE, 0.2)


func fade_answer(delay: float = 4.0) -> void:
	var tw := create_tween()
	tw.tween_interval(delay)
	tw.tween_property(answer_label, "modulate:a", 0.35, 1.5)


func show_question(text: String) -> void:
	question_label.text = "— " + text
	question_label.modulate.a = 0.0
	create_tween().tween_property(question_label, "modulate:a", 1.0, 0.4)


func set_hint(text: String) -> void:
	if hint_label.text == text:
		return
	var tw := create_tween()
	tw.tween_property(hint_label, "modulate:a", 0.0, 0.2)
	tw.tween_callback(func() -> void: hint_label.text = text)
	tw.tween_property(hint_label, "modulate:a", 1.0, 0.35)


func set_listening(on: bool) -> void:
	mic.listening = on
	listen_label.modulate.a = 1.0 if on else 0.0


func whisper(text: String, time: float = 2.5) -> void:
	whisper_label.text = text
	whisper_label.position = Vector2(randf_range(-520, -380), randf_range(-300, 300))
	var tw := create_tween()
	tw.tween_property(whisper_label, "modulate:a", 0.8, 0.6)
	tw.tween_interval(time)
	tw.tween_property(whisper_label, "modulate:a", 0.0, 1.2)


# ---------------- Ruhun sözü (altyazı) ----------------
func show_say(text: String, hold: float = 5.0) -> void:
	if text == "":
		return
	say_label.text = "«" + text + "»"
	say_label.modulate.a = 0.0
	var tw := create_tween()
	tw.tween_property(say_label, "modulate:a", 1.0, 0.5)
	tw.tween_interval(hold)
	tw.tween_property(say_label, "modulate:a", 0.0, 1.5)


# ---------------- Soru listesi (kategoriler + kendi sorun) ----------------
var _tab := "ruh"
var _list: VBoxContainer
var _brain: SpiritBrain
var _final_ready := false


func open_picker(brain: SpiritBrain, final_ready: bool) -> void:
	close_picker()
	_brain = brain
	_final_ready = final_ready
	_picker = Control.new()
	_picker.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_picker.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(_picker)

	var dim := ColorRect.new()
	dim.color = Color(0, 0, 0, 0.6)
	dim.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_picker.add_child(dim)

	var panel := PanelContainer.new()
	panel.set_anchors_preset(Control.PRESET_FULL_RECT)
	panel.offset_top = 170
	panel.offset_left = 26
	panel.offset_right = -26
	panel.offset_bottom = -30
	_picker.add_child(panel)

	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 16)
	panel.add_child(v)
	v.add_child(UITheme.label(Loc.t("pick_title"), 50, UITheme.COL_ACCENT, UITheme.FONT_TITLE))

	# kategori sekmeleri (2 satır)
	var grid := GridContainer.new()
	grid.columns = 3
	grid.add_theme_constant_override("h_separation", 10)
	grid.add_theme_constant_override("v_separation", 10)
	v.add_child(grid)
	var tabs: Array = []
	for cid in SpiritContent.CATEGORY_IDS:
		tabs.append({"id": cid, "ad": (SpiritContent.CATEGORIES[Loc.lang] as Dictionary).get(cid, cid)})
	tabs.append({"id": "yaz", "ad": Loc.t("tab_custom")})
	for c in tabs:
		var b := UITheme.button(c["ad"], 96)
		b.add_theme_font_size_override("font_size", 36)
		b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		b.toggle_mode = true
		b.button_pressed = c["id"] == _tab
		var cid: String = c["id"]
		b.pressed.connect(func() -> void: _show_tab(cid, grid))
		b.set_meta("tab", cid)
		grid.add_child(b)

	var scroll := ScrollContainer.new()
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	v.add_child(scroll)
	_list = VBoxContainer.new()
	_list.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_list.add_theme_constant_override("separation", 12)
	scroll.add_child(_list)

	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 14)
	v.add_child(row)
	var veda := UITheme.button(Loc.t("farewell_btn"), 110)
	veda.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	veda.add_theme_color_override("font_color", Color(1, 0.55, 0.45) if final_ready else Color(0.75, 0.55, 0.5))
	veda.pressed.connect(func() -> void:
		close_picker()
		farewell_chosen.emit())
	row.add_child(veda)
	var cancel := UITheme.button(Loc.t("cancel"), 110)
	cancel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	cancel.pressed.connect(close_picker)
	row.add_child(cancel)

	_show_tab(_tab, grid)
	_picker.modulate.a = 0.0
	create_tween().tween_property(_picker, "modulate:a", 1.0, 0.25)


func _show_tab(cid: String, grid: GridContainer) -> void:
	_tab = cid
	for b in grid.get_children():
		(b as Button).button_pressed = b.get_meta("tab") == cid
	for c in _list.get_children():
		c.queue_free()
	if cid == "yaz":
		_list.add_child(UITheme.label(Loc.t("custom_info"), 40, UITheme.COL_DIM, UITheme.FONT_ITALIC))
		var le := LineEdit.new()
		le.placeholder_text = Loc.t("custom_ph")
		le.custom_minimum_size = Vector2(0, 120)
		le.add_theme_font_size_override("font_size", 48)
		le.max_length = 120
		var st := StyleBoxFlat.new()
		st.bg_color = Color(0.1, 0.07, 0.06)
		st.border_color = Color(0.6, 0.4, 0.25)
		st.set_border_width_all(3)
		st.set_corner_radius_all(12)
		st.content_margin_left = 24
		le.add_theme_stylebox_override("normal", st)
		le.add_theme_stylebox_override("focus", st)
		_list.add_child(le)
		var ask := UITheme.button(Loc.t("ask_btn"), 120)
		var send := func() -> void:
			var txt := le.text.strip_edges()
			if txt.length() < 2:
				return
			close_picker()
			custom_question.emit(txt)
		ask.pressed.connect(send)
		le.text_submitted.connect(func(_t: String) -> void: send.call())
		_list.add_child(ask)
		return
	var qs: Array = _brain.questions_in(cid)
	for q in qs:
		var b := UITheme.button(q["soru"], 112)
		b.add_theme_font_override("font", UITheme.font(UITheme.FONT_BODY))
		b.add_theme_font_size_override("font_size", 46)
		b.alignment = HORIZONTAL_ALIGNMENT_LEFT
		b.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		if _brain.times_asked_total(q["id"]) > 0:
			b.modulate = Color(0.72, 0.68, 0.64)
		var qid: String = q["id"]
		b.pressed.connect(func() -> void:
			close_picker()
			question_chosen.emit(qid))
		_list.add_child(b)


func close_picker() -> void:
	if is_instance_valid(_picker):
		_picker.queue_free()
	_picker = null


func is_picker_open() -> bool:
	return is_instance_valid(_picker)


# ---------------- Ruhun oyuncuya sorusu ----------------
var _askback: Control


func show_askback(question_text: String) -> void:
	if is_instance_valid(_askback):
		_askback.queue_free()
	_askback = VBoxContainer.new()
	_askback.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	_askback.offset_top = -620
	_askback.offset_bottom = -330
	_askback.offset_left = 80
	_askback.offset_right = -80
	_askback.add_theme_constant_override("separation", 18)
	add_child(_askback)
	_askback.add_child(UITheme.label(Loc.t("askback") + "\n" + question_text, 46, Color(0.75, 0.85, 1.0), UITheme.FONT_ITALIC))
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 30)
	_askback.add_child(row)
	for yes in [true, false]:
		var b := UITheme.button(Loc.board()["evet"] if yes else Loc.board()["hayir"], 130)
		b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		var y: bool = yes
		b.pressed.connect(func() -> void:
			_askback.queue_free()
			askback_answered.emit(y))
		row.add_child(b)
