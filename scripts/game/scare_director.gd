class_name ScareDirector
extends RefCounted
## Beklenmedik korku olaylarını rastgele ama kontrollü şekilde yönetir.
## - Olaylar karıştırılmış bir torbadan seçilir (aynı olay arka arkaya gelmez).
## - Demo boyunca en az 3 farklı olay garanti edilir.
## - Olaylar arasında en az bir cevap bekleme süresi vardır (aşırıya kaçmaz).

const EVENTS := ["mumlar_soner", "fincan_cildirir", "oda_sarsilir", "arkadan_fisilti", "beklenmedik_kelime", "isik_degisir", "cin_hirlar"]

var room: Node   # SeanceRoom
var done: Array[String] = []
var _bag: Array = []
var _last_answer_index := -10


func _init(r: Node) -> void:
	room = r


func count() -> int:
	return done.size()


func _next_event() -> String:
	if _bag.is_empty():
		_bag = EVENTS.duplicate()
		_bag.shuffle()
		if not done.is_empty() and _bag[0] == done[-1]:
			_bag.append(_bag.pop_front())
	return _bag.pop_front()


## Her cevaptan sonra çağrılır. Gerekirse bir olay oynatır.
func after_answer(answered: int, weight: float, annoyed: bool) -> void:
	var since := answered - _last_answer_index
	var force := annoyed
	if answered >= 2 and count() == 0:
		force = true
	elif answered >= 3 and count() < 2 and since >= 2:
		force = true
	elif answered >= 4 and count() < 3 and since >= 1:
		force = true
	var chance := weight * 0.55 + (0.15 if since >= 3 else 0.0)
	if not force and (since < 2 or randf() > chance):
		return
	await play(_next_event())
	_last_answer_index = answered


func play(event_name: String) -> void:
	done.append(event_name)
	match event_name:
		"mumlar_soner":
			await _candles_out()
		"fincan_cildirir":
			await _cup_frenzy()
		"oda_sarsilir":
			await _room_shake()
		"arkadan_fisilti":
			await _whisper_behind()
		"beklenmedik_kelime":
			await _unexpected_word()
		"isik_degisir":
			await _light_change()
		"cin_hirlar":
			await _cin_growl()


func ensure_minimum(n: int) -> void:
	while count() < n:
		await play(_next_event())
		await room.wait(0.8)


# ---------------- OLAYLAR ----------------
func _candles_out() -> void:
	AudioManager.play_sfx(["pool/riser_1.ogg", "pool/riser_2.ogg", "pool/riser_3.ogg"].pick_random(), -6.0)
	await room.wait(2.4)
	AudioManager.play_sfx("candle_blowout.ogg", 0.0)
	room.cup.spirit_glow = 0.0
	for c in room.builder.candles:
		c.blow_out()
		await room.wait(0.06)
	room.set_fx(0.9, Color(0, 0, 0, 0), 0.3)
	AudioManager.play_sfx("heartbeat.ogg", -4.0)
	GameSettings.vibrate(250, 0.6)
	await room.wait(1.0)
	var tw := room.create_tween()
	tw.tween_property(room.cup, "spirit_glow", 0.9, 1.2)
	await room.wait(0.6)
	room.say(room.brain.line("sasirt"), 0.0)
	await room.wait(3.2)
	for c in room.builder.candles:
		AudioManager.play_sfx("match_strike.ogg", -8.0, randf_range(0.9, 1.1))
		c.relight()
		await room.wait(0.45)
	room.set_fx(0.0, Color(0, 0, 0, 0), 1.5)
	room.create_tween().tween_property(room.cup, "spirit_glow", 0.0, 1.5)


func _cup_frenzy() -> void:
	AudioManager.play_sfx("cup_rattle.ogg", 0.0)
	AudioManager.play_sfx("whisper_swarm.ogg", -6.0)
	GameSettings.vibrate(500, 0.8)
	room.cup.tremble = 1.0
	room.cup.spirit_glow = 0.7
	room.shake(0.25, 1.4)
	var keys: Array = BoardLayout.targets().keys()
	for i in 7:
		var k: String = keys.pick_random()
		await room.cup.glide_to(room.builder.target_world(k), 1.9, 0.4)
		AudioManager.play_sfx("glass_tick.ogg", -14.0, randf_range(1.0, 1.3))
	room.cup.tremble = 0.0
	await room.cup.glide_to(room.rest_position(), 0.5)
	room.cup.release_autopilot()
	room.create_tween().tween_property(room.cup, "spirit_glow", 0.0, 1.0)


func _room_shake() -> void:
	AudioManager.play_sfx("thunder.ogg", 0.0)
	SceneRouter.flash(Color(0.75, 0.8, 1.0, 0.35), 0.35)
	room.builder.window_mat.emission_energy_multiplier = 4.0
	room.create_tween().tween_property(room.builder.window_mat, "emission_energy_multiplier", 0.55, 0.6)
	await room.wait(0.4)
	AudioManager.play_sfx("knocks.ogg", 0.0)
	AudioManager.play_sfx(["wood_creak_1.ogg", "wood_creak_2.ogg", "wood_creak_3.ogg"].pick_random(), -2.0)
	room.shake(0.9, 1.1)
	GameSettings.vibrate(600, 1.0)
	for c in room.builder.candles:
		c.gust(1.0)
	room.cup.tremble = 0.6
	await room.wait(1.3)
	room.cup.tremble = 0.0
	await room.wait(0.8)


func _whisper_behind() -> void:
	AudioManager.play_voice_layer("whisper_behind", 2.0)
	AudioManager.play_sfx(["pool/whisper_ear_1.ogg", "pool/whisper_ear_2.ogg", "pool/whisper_ear_3.ogg"].pick_random(), -4.0)
	room.hud.whisper(Loc.t("whisper_behind"), 2.4)
	room.set_fx(0.6, Color(0.05, 0.08, 0.15, 0.25), 0.8)
	for c in room.builder.candles:
		c.gust(0.5)
	# kamera omzunun üzerinden bakıyormuş gibi hafifçe döner
	room.look_glance(deg_to_rad(5.0), 1.0)
	await room.wait(3.5)
	room.look_glance(0.0, 1.4)
	room.set_fx(0.0, Color(0, 0, 0, 0), 1.5)
	await room.wait(1.0)


func _unexpected_word() -> void:
	room.hud.clear_answer()
	room.hud.show_question(Loc.t("nobody_asked"))
	room.cup.spirit_glow = 0.6
	AudioManager.play_sfx("distant_moan.ogg", -4.0)
	room.cup.tremble = 0.4
	await room.spell((Loc.board()["kendiliginden"] as Array).pick_random(), 0.75)
	room.cup.tremble = 0.0
	AudioManager.play_sfx("scare_stinger.ogg", -12.0)
	room.hud.fade_answer(2.0)
	await room.cup.glide_to(room.rest_position(), 0.4)
	room.cup.release_autopilot()
	room.create_tween().tween_property(room.cup, "spirit_glow", 0.0, 1.5)


func _light_change() -> void:
	for c in room.builder.candles:
		c.set_color_override(Color(0.35, 0.55, 1.6), 0.4)
	room.set_fx(0.5, Color(0.1, 0.2, 0.5, 0.35), 0.4)
	AudioManager.play_sfx("scare_stinger.ogg", -6.0)
	GameSettings.vibrate(300, 0.7)
	await room.wait(0.6)
	room.show_figure(0.25, 0.9, 0.15)
	await room.wait(1.6)
	for c in room.builder.candles:
		c.set_color_override(Color(1, 1, 1), 1.2)
	room.set_fx(0.0, Color(0, 0, 0, 0), 1.5)
	await room.wait(1.0)


## Türk cin korkusu: boğuk hırlama, ağır nefes, alçak kahkaha, kızıl ışık ve gölge.
func _cin_growl() -> void:
	AudioManager.play_sfx("cin_breath_loop.ogg", -2.0)
	await room.wait(1.0)
	for c in room.builder.candles:
		c.set_color_override(Color(1.4, 0.35, 0.2), 0.6)
		c.gust(0.8)
	room.set_fx(0.7, Color(0.35, 0.02, 0.0, 0.3), 0.6)
	AudioManager.play_sfx(["cin_growl_1.ogg", "cin_growl_2.ogg"].pick_random(), 2.0)
	AudioManager.play_sfx("cin_murmur.ogg", -6.0)
	room.shake(0.5, 2.0)
	room.cup.tremble = 0.8
	GameSettings.vibrate(800, 0.9)
	await room.wait(1.6)
	room.show_figure(0.4, 0.5, 0.4)
	AudioManager.play_sfx("demonic_laugh.ogg", -6.0)
	AudioManager.play_sfx(["pool/inhuman_male_1.ogg", "pool/inhuman_male_2.ogg", "pool/inhuman_male_3.ogg"].pick_random(), -4.0)
	await room.wait(2.2)
	room.cup.tremble = 0.0
	for c in room.builder.candles:
		c.set_color_override(Color(1, 1, 1), 1.5)
	room.set_fx(0.0, Color(0, 0, 0, 0), 1.8)
	await room.wait(1.0)
