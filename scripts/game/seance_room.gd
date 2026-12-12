class_name SeanceRoom
extends Node3D
## Ruh çağırma odası: oyunun ana sahnesi ve akış yöneticisi.
##
## Akış: mumlar yanar -> oyuncu parmağını fincana koyup basılı tutar (çağırma)
## -> ruh uyanır -> mikrofon ile soru sorulur -> fincan harf harf cevap verir
## -> rastgele korku olayları -> veda / final -> demo sonu.

enum State { INTRO, WAIT_TOUCH, SUMMONING, AWAKENING, READY, LISTENING, PICKING, BUSY, FINALE }

const SUMMON_TIME := 3.2
const MIN_ANSWERS_FOR_END := 5
const AUTO_END_ANSWERS := 9

var builder: RoomBuilder
var cup: OuijaCup
var hud: SeanceHUD
var brain: SpiritBrain
var director: ScareDirector
## Canlı yayın modunda hediye olaylarını yöneten yönetmen (normal oyunda null).
var live: LiveDirector
var state: State = State.INTRO
var answered := 0
var questions_asked := 0

var _fx_mat: ShaderMaterial
var _touch_index := -1
var _summon := 0.0
var _cam_base: Transform3D
var _shake := 0.0
var _shake_time := 0.0
var _glance := 0.0
var _t := 0.0
var _idle_timer := 10.0
var _paused_panel: SettingsPanel
var _hover_key := ""


func _ready() -> void:
	builder = RoomBuilder.new(self)
	builder.build()
	_cam_base = builder.camera.transform

	cup = OuijaCup.new()
	add_child(cup)
	cup.position = rest_position()

	_build_overlays()

	brain = SpiritBrain.new(SceneRouter.resolve_spirit())
	Loc.changed.connect(_on_language_changed)
	director = ScareDirector.new(self)
	if LiveBridge.aktif:
		live = LiveDirector.new(self)
		add_child(live)

	for c in builder.candles:
		c.lit = false

	AudioManager.play_music("cin_ambient.ogg", 3.0, -3.0)
	AudioManager.play_loop("wind", "wind_loop.ogg", -16.0, 3.0)
	AudioManager.play_loop("candles", "candle_crackle_loop.ogg", -12.0, 3.0)
	AudioManager.play_loop("drone", "pool/drone_dark_loop.ogg", -20.0 + brain.korku() * 6.0, 6.0)
	if brain.id in ["kara", "gizli"]:
		AudioManager.play_loop("breath", "cin_breath_loop.ogg", -24.0, 6.0)
	if brain.id in ["kayip", "gizli"]:
		AudioManager.play_loop("tef", "tef_loop.ogg", -26.0, 8.0)
	_intro()


func _build_overlays() -> void:
	var fx_layer := CanvasLayer.new()
	fx_layer.layer = 1
	add_child(fx_layer)
	var fx := ColorRect.new()
	fx.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	fx.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_fx_mat = ShaderMaterial.new()
	_fx_mat.shader = load("res://shaders/vignette.gdshader")
	_fx_mat.set_shader_parameter("pulse", 0.0)
	_fx_mat.set_shader_parameter("tint", Color(0, 0, 0, 0))
	_fx_mat.set_shader_parameter("vignette", 0.7)
	_fx_mat.set_shader_parameter("grain", 0.06)
	fx.material = _fx_mat
	fx_layer.add_child(fx)

	var ui_layer := CanvasLayer.new()
	ui_layer.layer = 2
	add_child(ui_layer)
	hud = SeanceHUD.new()
	ui_layer.add_child(hud)
	hud.mic_pressed.connect(_on_mic)
	hud.question_chosen.connect(_on_question)
	hud.custom_question.connect(_on_custom)
	hud.farewell_chosen.connect(_on_farewell)
	hud.pause_pressed.connect(_open_pause)


# ======================= AKIŞ =======================
func _intro() -> void:
	state = State.INTRO
	hud.set_hint("")
	await wait(1.2)
	for c in builder.candles:
		AudioManager.play_sfx("match_strike.ogg", -6.0, randf_range(0.9, 1.1))
		await wait(0.25)
		c.relight()
		await wait(0.45)
	await wait(0.6)
	if LiveBridge.aktif:
		# canlı yayında kimse fincana dokunmaz: ruh kendiliğinden çağrılır
		hud.set_hint("")
		AudioManager.play_voice("call_who")
		await wait(2.8)
		_awaken()
		return
	hud.set_hint(Loc.t("hint_called") % brain.known_name() + "\n" + Loc.t("hint_touch"))
	state = State.WAIT_TOUCH


func _start_summon() -> void:
	state = State.SUMMONING
	AudioManager.play_voice("call_who")
	hud.set_hint(Loc.t("hint_hold"))


func _awaken() -> void:
	state = State.AWAKENING
	hud.ring_visible = false
	_touch_index = -1
	cup.dragging = false
	AudioManager.play_sfx("summon_rise.ogg", 0.0)
	hud.set_hint("")
	for c in builder.candles:
		c.gust(1.0)
	set_fx(0.6, Color(0.1, 0.03, 0.02, 0.2), 0.8)
	cup.tremble = 1.0
	GameSettings.vibrate(400, 0.8)
	await wait(2.0)
	shake(0.35, 0.6)
	if brain.id in ["kara", "gizli"]:
		AudioManager.play_sfx(["cin_growl_1.ogg", "cin_growl_2.ogg"].pick_random(), -2.0)
	else:
		AudioManager.play_sfx("knocks.ogg", -3.0)
	if brain.id == "gizli":
		AudioManager.play_sfx("demonic_laugh.ogg", -4.0)
	await wait(1.4)
	cup.tremble = 0.2
	cup.spirit_glow = 0.5
	hud.clear_answer()
	await spell(Loc.board()["evet"], 0.35)
	cup.tremble = 0.0
	set_fx(0.0, Color(0, 0, 0, 0), 2.0)
	await say(brain.greeting(), 0.8)
	await cup.glide_to(rest_position(), 0.3)
	cup.release_autopilot()
	create_tween().tween_property(cup, "spirit_glow", 0.0, 2.0)
	hud.fade_answer(1.0)
	_set_ready()


## Ruhun sözünü seslendirir ve altyazı olarak gösterir. Konuşma bitene kadar (yaklaşık) bekler.
func say(line: Dictionary, wait_factor: float = 0.7) -> void:
	if line.is_empty():
		return
	# önceki konuşma bitmeden yenisi başlamaz (sesler yarıda kesilmez)
	var guard := 0.0
	while AudioManager.is_voice_playing() and guard < 8.0:
		await wait(0.1)
		guard += 0.1
	var d := AudioManager.play_line(line.get("ses", ""))
	hud.show_say(line.get("soz", ""), maxf(d * 0.7, 3.0))
	# konuşma bitene kadar bekle (sondaki yankı kuyruğu hariç)
	await wait(clampf(maxf(d - 0.9, d * maxf(wait_factor, 0.6)), 1.2, 16.0))


func _on_language_changed() -> void:
	builder.rebuild_letters()


func _set_ready() -> void:
	state = State.READY
	if LiveBridge.aktif:
		hud.mic.ready_to_ask = false
		hud.set_hint("")
		_idle_timer = minf(_idle_timer, randf_range(7.0, 14.0))
		# tahtadaki yazı birkaç saniye sonra tamamen kaybolur (yayında ekran temiz kalsın)
		create_tween().tween_property(hud.answer_label, "modulate:a", 0.0, 1.5).set_delay(3.0)
		return
	hud.mic.ready_to_ask = true
	if answered >= MIN_ANSWERS_FOR_END and director.count() >= 3:
		hud.set_hint(Loc.t("hint_bye"))
	else:
		hud.set_hint(Loc.t("hint_ask"))
	_idle_timer = randf_range(7.0, 14.0)


func _on_mic() -> void:
	if state != State.READY:
		return
	state = State.LISTENING
	hud.mic.ready_to_ask = false
	hud.set_hint("")
	hud.set_listening(true)
	AudioManager.play_sfx("heartbeat.ogg", -16.0)
	await wait(1.5)
	hud.set_listening(false)
	if state != State.LISTENING:
		return
	state = State.PICKING
	hud.open_picker(brain, answered >= MIN_ANSWERS_FOR_END)


func _on_question(id: String) -> void:
	if state != State.PICKING:
		return
	state = State.BUSY
	var q := brain.question_by_id(id)
	await _answer(brain.ask(id), q.get("soru", ""))


func _on_custom(text: String) -> void:
	if state != State.PICKING:
		return
	state = State.BUSY
	await _answer(brain.ask_custom(text), text)


func _on_farewell() -> void:
	if state != State.PICKING:
		return
	state = State.BUSY
	questions_asked += 1
	hud.show_question(Loc.t("goodbye_q"))
	hud.clear_answer()
	hud.set_hint("")
	if answered >= MIN_ANSWERS_FOR_END - 1:
		await _finale()
		return
	# ruh henüz gitmek istemiyor
	var l := brain.line("gitme")
	cup.tremble = 0.4
	await spell(l.get("yaz", Loc.board()["hayir"]), 0.8)
	cup.tremble = 0.0
	await say(l)
	await cup.glide_to(rest_position(), 0.3)
	cup.release_autopilot()
	answered += 1
	await director.after_answer(answered, 0.9, true)
	_set_ready()


## Akıllı cevabı oynatır: (hatırlama) -> heceleme -> söz -> (oyuncuya soru) -> korku olayı
func _answer(res: Dictionary, question_text: String) -> void:
	questions_asked += 1
	hud.show_question(question_text)
	hud.clear_answer()
	hud.set_hint("")

	# düşünme anı
	cup.tremble = 0.35
	create_tween().tween_property(cup, "spirit_glow", 0.45, 1.0)
	AudioManager.play_sfx(["wood_creak_1.ogg", "wood_creak_2.ogg", "wood_creak_3.ogg"].pick_random(), -10.0)
	if randf() < 0.3:
		AudioManager.play_sfx(["pool/whisper_ear_1.ogg", "pool/whisper_ear_2.ogg", "pool/whisper_ear_3.ogg"].pick_random(), randf_range(-14.0, -6.0))
	await wait(randf_range(1.1, 2.2))

	var prefix: Dictionary = res.get("prefix", {})
	if not prefix.is_empty():
		await say(prefix, 0.55)

	var mode: String = res["mode"]
	var fast := mode in ["red", "sasirt"]
	if mode == "red" and brain.id in ["kara", "gizli"]:
		AudioManager.play_sfx(["cin_growl_1.ogg", "cin_growl_2.ogg"].pick_random(), -4.0)
		shake(0.3, 0.6)
	cup.tremble = 0.1
	await spell(res["yaz"], 0.8 if fast else 0.42)
	cup.tremble = 0.0
	await say(res)

	if res.get("askback", false):
		await _ask_back(res.get("soz", ""))

	answered += 1
	hud.fade_answer(3.0)
	await cup.glide_to(rest_position(), 0.3)
	cup.release_autopilot()
	create_tween().tween_property(cup, "spirit_glow", 0.0, 1.5)

	var scare: float = float(res.get("scare", 0.2)) * (0.6 + brain.korku())
	await director.after_answer(answered, scare, mode in ["red", "sasirt"])

	if answered >= AUTO_END_ANSWERS:
		await _finale()
		return
	_set_ready()


## Ruh oyuncuya soru sorar; oyuncunun cevabına göre fincan EVET/HAYIR'a gider, ruh tepki verir.
func _ask_back(question_text: String) -> void:
	hud.show_askback(question_text)
	var yes: bool = await hud.askback_answered
	cup.spirit_glow = 0.3
	await cup.glide_to(builder.target_world("EVET" if yes else "HAYIR"), 0.45)
	cup.settle()
	_highlight("EVET" if yes else "HAYIR")
	await say(brain.reaction(question_text, yes))


## Cevabı fincanla harf harf heceler.
func spell(answer: String, speed: float = 0.42) -> void:
	var tokens := SpiritBrain.tokenize(answer)
	for tok in tokens:
		var key: String = tok["hedef"]
		if key == "_":
			hud.push_answer_part(" ")
			var c := builder.target_world("CENTER")
			var mid := cup.position.lerp(c, 0.25)
			await cup.glide_to(mid, speed * 0.6)
			await wait(0.25)
			continue
		await cup.glide_to(builder.target_world(key), speed)
		cup.settle()
		_highlight(key)
		hud.push_answer_part(tok["goster"])
		await wait(0.55 if speed < 0.6 else 0.2)


func _highlight(key: String) -> void:
	builder.light_letter(key, true)
	var p := builder.target_world(key)
	builder.highlight.position = Vector3(p.x, builder.highlight.position.y, p.z)
	var big := key.length() > 2
	builder.highlight.scale = Vector3(2.6, 1, 1.4) if big else Vector3.ONE
	var m := builder.highlight_mat
	var tw := create_tween()
	tw.tween_property(m, "albedo_color:a", 0.75, 0.12)
	tw.tween_property(m, "albedo_color:a", 0.0, 0.9)


func rest_position() -> Vector3:
	var c := builder.target_world("CENTER")
	return c + Vector3(randf_range(-0.05, 0.05), 0.0, randf_range(-0.02, 0.04))


# ======================= FİNAL =======================
func _finale() -> void:
	state = State.FINALE
	hud.mic.ready_to_ask = false
	hud.set_hint("")
	await director.ensure_minimum(3)
	hud.clear_answer()
	cup.tremble = 0.5
	cup.spirit_glow = 0.6
	var g := brain.line("gitme")
	await spell(g.get("yaz", Loc.board()["hayir"]), 0.9)
	await say(g, 0.5)
	# her şey kararır
	AudioManager.stop_music(0.3)
	AudioManager.play_sfx("candle_blowout.ogg", 2.0)
	for c in builder.candles:
		c.blow_out()
	set_fx(1.0, Color(0, 0, 0, 0), 0.2)
	await wait(1.4)
	AudioManager.play_sfx("scare_stinger.ogg", 0.0)
	AudioManager.play_sfx("cin_scream.ogg", -4.0)
	GameSettings.vibrate(700, 1.0)
	shake(1.0, 1.0)
	builder.shadow_figure.position = Vector3(0.0, 0.62, -0.55)
	builder.shadow_figure.pixel_size = 0.0011
	show_figure(0.05, 0.6, 0.1)
	SceneRouter.flash(Color(0.6, 0.05, 0.02, 0.5), 0.5)
	await wait(1.6)
	cup.tremble = 0.0
	cup.spirit_glow = 1.0
	AudioManager.play_sfx("heartbeat.ogg", -2.0)
	hud.clear_answer()
	await spell(Loc.board()["veda"], 0.22)
	await say(brain.line("veda"), 0.9)
	var d := AudioManager.play_voice("end_still_here")
	await wait(d + 0.5)
	AudioManager.stop_all_loops(1.5)
	var before := SpiritMemory.is_unlocked("gizli")
	SpiritMemory.add_completed_seance()
	SceneRouter.last_result = {
		"ruh": brain.known_name(),
		"sorular": questions_asked,
		"olaylar": director.count(),
		"yeni_kilit": (not before) and SpiritMemory.is_unlocked("gizli"),
	}
	SceneRouter.go(SceneRouter.DEMO_END, 1.5, 1.5)


# ======================= GİRDİ =======================
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		var st := event as InputEventScreenTouch
		if st.pressed:
			if _touch_index != -1:
				return
			var hit = _board_hit(st.position)
			if hit == null:
				return
			if not cup.contains_point(hit, 0.07):
				return
			if state in [State.WAIT_TOUCH, State.SUMMONING, State.READY]:
				_touch_index = st.index
				cup.drag_target = hit
				cup.dragging = true
				AudioManager.play_sfx("glass_tick.ogg", -18.0, 0.8)
				GameSettings.vibrate(20, 0.3)
				if state == State.WAIT_TOUCH:
					_start_summon()
		elif st.index == _touch_index:
			_touch_index = -1
			cup.dragging = false
	elif event is InputEventScreenDrag:
		var sd := event as InputEventScreenDrag
		if sd.index == _touch_index and cup.dragging:
			var hit2 = _board_hit(sd.position)
			if hit2 != null:
				cup.drag_target = hit2


func _board_hit(screen_pos: Vector2) -> Variant:
	var cam := builder.camera
	var from := cam.project_ray_origin(screen_pos)
	var dir := cam.project_ray_normal(screen_pos)
	var plane := Plane(Vector3.UP, RoomBuilder.BOARD_Y)
	return plane.intersects_ray(from, dir)


func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_GO_BACK_REQUEST:
		_open_pause()


func _open_pause() -> void:
	if is_instance_valid(_paused_panel):
		return
	get_tree().paused = true
	_paused_panel = SettingsPanel.new(true)
	hud.get_parent().add_child(_paused_panel)
	_paused_panel.closed.connect(func() -> void: get_tree().paused = false)
	_paused_panel.main_menu_requested.connect(func() -> void:
		AudioManager.stop_all_loops(0.5)
		SceneRouter.go(SceneRouter.MENU))


# ======================= HER KARE =======================
func _process(delta: float) -> void:
	_t += delta

	if state == State.SUMMONING:
		if _touch_index != -1:
			_summon += delta / SUMMON_TIME
			cup.tremble = _summon * 0.7
			if randf() < delta * 2.0:
				builder.candles.pick_random().gust(0.4)
		else:
			_summon = maxf(_summon - delta * 0.35, 0.0)
			cup.tremble = _summon * 0.4
		hud.ring_visible = true
		hud.ring_progress = clampf(_summon, 0.0, 1.0)
		set_fx_pulse(_summon * 0.4)
		if _summon >= 1.0:
			_awaken()
	if state in [State.WAIT_TOUCH, State.SUMMONING]:
		hud.ring_screen_pos = builder.camera.unproject_position(cup.position + Vector3(0, 0.05, 0))
		hud.ring_visible = true

	if cup.dragging:
		var hk := builder.nearest_letter(cup.position)
		if hk != _hover_key and hk != "":
			builder.light_letter(hk, false)
			GameSettings.vibrate(8, 0.2)
		_hover_key = hk

	if state == State.PICKING and not hud.is_picker_open():
		_set_ready()

	# boşta ortam olayları (sayılmaz, atmosfer içindir)
	if state == State.READY:
		_idle_timer -= delta
		if _idle_timer <= 0.0:
			_idle_timer = randf_range(6.0, 18.0) * (1.2 - brain.korku() * 0.4)
			_ambient_event()

	# kamera nefes alma + sarsıntı
	var tr := _cam_base
	var breathe := Vector3(sin(_t * 0.37) * 0.006, sin(_t * 0.52) * 0.005, 0.0)
	tr.origin += tr.basis * breathe
	tr.basis = tr.basis.rotated(Vector3.UP, _glance + sin(_t * 0.23) * 0.004)
	if _shake_time > 0.0 and GameSettings.screen_shake:
		_shake_time -= delta
		var s := _shake * clampf(_shake_time, 0.0, 1.0)
		tr.origin += Vector3(randf_range(-1, 1), randf_range(-1, 1), 0) * 0.02 * s
		tr.basis = tr.basis.rotated(Vector3.FORWARD, randf_range(-1, 1) * 0.02 * s)
	builder.camera.transform = tr


# Ortam korku sesleri: [dosya, en düşük dB, en yüksek dB, ağırlık]
const SOUNDSCAPE := [
	["wood_creak_1.ogg", -16.0, -6.0, 3.0], ["wood_creak_2.ogg", -16.0, -6.0, 3.0], ["wood_creak_3.ogg", -16.0, -6.0, 3.0],
	["dog_howl.ogg", -16.0, -8.0, 1.5], ["cin_murmur.ogg", -18.0, -8.0, 1.5], ["chains.ogg", -18.0, -10.0, 1.0],
	["knocks.ogg", -14.0, -6.0, 1.5], ["distant_moan.ogg", -16.0, -8.0, 1.0], ["thunder.ogg", -14.0, -6.0, 1.0],
	["pool/whisper_female_1.ogg", -18.0, -8.0, 1.5], ["pool/whisper_female_2.ogg", -18.0, -8.0, 1.5],
	["pool/whisper_female_3.ogg", -18.0, -8.0, 1.5], ["pool/whisper_female_4.ogg", -18.0, -8.0, 1.5],
	["pool/whisper_reversed_1.ogg", -16.0, -8.0, 1.2], ["pool/whisper_reversed_2.ogg", -16.0, -8.0, 1.2], ["pool/whisper_reversed_3.ogg", -16.0, -8.0, 1.2],
	["pool/whisper_ear_1.ogg", -10.0, -2.0, 1.0], ["pool/whisper_ear_2.ogg", -10.0, -2.0, 1.0], ["pool/whisper_ear_3.ogg", -10.0, -2.0, 1.0],
	["pool/inhuman_male_1.ogg", -16.0, -6.0, 1.0], ["pool/inhuman_male_2.ogg", -16.0, -6.0, 1.0], ["pool/inhuman_male_3.ogg", -16.0, -6.0, 1.0],
	["pool/scream_far_1.ogg", -18.0, -10.0, 0.7], ["pool/scream_far_2.ogg", -18.0, -10.0, 0.7], ["pool/scream_far_3.ogg", -18.0, -10.0, 0.7],
	["pool/breath_deep_1.ogg", -14.0, -6.0, 1.2], ["pool/breath_deep_2.ogg", -14.0, -6.0, 1.2],
	["pool/riser_1.ogg", -12.0, -4.0, 0.4], ["pool/riser_2.ogg", -12.0, -4.0, 0.4], ["pool/riser_3.ogg", -12.0, -4.0, 0.4],
]
var _recent_sounds: Array = []


## Ortamdan rastgele bir korku sesi seçer: son 6 ses tekrar etmez, şiddet seansla birlikte artar.
func _pick_ambient() -> Array:
	var total := 0.0
	for e in SOUNDSCAPE:
		if not _recent_sounds.has(e[0]):
			total += float(e[3])
	var r := randf() * total
	for e in SOUNDSCAPE:
		if _recent_sounds.has(e[0]):
			continue
		r -= float(e[3])
		if r <= 0.0:
			_recent_sounds.append(e[0])
			if _recent_sounds.size() > 6:
				_recent_sounds.pop_front()
			return e
	return SOUNDSCAPE[0]


func _ambient_event() -> void:
	var e := _pick_ambient()
	var intensity := clampf(0.3 + answered * 0.08 + brain.korku() * 0.4, 0.0, 1.0)
	var db := lerpf(float(e[1]), float(e[2]), randf() * intensity)
	AudioManager.play_sfx(e[0], db, randf_range(0.9, 1.08))
	for c in builder.candles:
		if randf() < 0.5:
			c.gust(randf_range(0.2, 0.6) * (0.5 + intensity))


# ======================= EFEKT YARDIMCILARI =======================
func wait(t: float) -> void:
	# Sahneye bağlı bekleme: sahne kapanırsa güvenle iptal olur, duraklatmada durur.
	var tw := create_tween()
	tw.tween_interval(t)
	await tw.finished


func shake(amount: float, time: float) -> void:
	_shake = amount
	_shake_time = time


func look_glance(angle: float, time: float) -> void:
	create_tween().tween_property(self, "_glance", angle, time).set_trans(Tween.TRANS_SINE)


func set_fx(pulse: float, tint: Color, time: float) -> void:
	var tw := create_tween().set_parallel(true)
	tw.tween_method(set_fx_pulse, float(_fx_mat.get_shader_parameter("pulse")), pulse, time)
	tw.tween_method(func(c: Color) -> void: _fx_mat.set_shader_parameter("tint", c),
		_fx_mat.get_shader_parameter("tint") as Color, tint, time)


func set_fx_pulse(v: float) -> void:
	_fx_mat.set_shader_parameter("pulse", v)


func show_figure(fade_in: float, hold: float, fade_out: float) -> void:
	var f := builder.shadow_figure
	f.visible = true
	var tw := create_tween()
	tw.tween_property(f, "modulate:a", 0.95, fade_in)
	tw.tween_interval(hold)
	tw.tween_property(f, "modulate:a", 0.0, fade_out)
	tw.tween_callback(func() -> void: f.visible = false)
