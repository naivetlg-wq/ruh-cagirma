extends Node
## Tüm müzik, ortam sesi, efekt ve seslendirmeleri yönetir.
## Ses yolları (bus): Master -> Muzik, Efekt, Konusma

const BUS_MUSIC := "Muzik"
const BUS_SFX := "Efekt"
const BUS_VOICE := "Konusma"

const SFX := "res://assets/audio/sfx/"
const MUSIC := "res://assets/audio/music/"
const VOICE := "res://assets/audio/voice/"

## Ruhun ses cinsiyeti: "f" (kadın) veya "m" (erkek). SpiritBrain ayarlar.
var spirit_gender: String = "f"

var _music_a: AudioStreamPlayer
var _music_b: AudioStreamPlayer
var _music_current: AudioStreamPlayer
var _loops: Dictionary = {}
var _pool: Array[AudioStreamPlayer] = []
var _voice_player: AudioStreamPlayer
var _voice_players: Array[AudioStreamPlayer] = []
var _cache: Dictionary = {}


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	_ensure_bus(BUS_MUSIC)
	_ensure_bus(BUS_SFX)
	_ensure_bus(BUS_VOICE)
	_music_a = _make_player(BUS_MUSIC)
	_music_b = _make_player(BUS_MUSIC)
	_music_current = _music_a
	for i in 3:
		_voice_players.append(_make_player(BUS_VOICE))
	_voice_player = _voice_players[0]
	for i in 12:
		_pool.append(_make_player(BUS_SFX))
	GameSettings.changed.connect(apply_volumes)
	apply_volumes()


func _ensure_bus(bus_name: String) -> void:
	if AudioServer.get_bus_index(bus_name) != -1:
		return
	AudioServer.add_bus()
	var idx := AudioServer.bus_count - 1
	AudioServer.set_bus_name(idx, bus_name)
	AudioServer.set_bus_send(idx, "Master")


func _make_player(bus: String) -> AudioStreamPlayer:
	var p := AudioStreamPlayer.new()
	p.bus = bus
	add_child(p)
	return p


func _vol_db(v: float) -> float:
	return linear_to_db(maxf(v, 0.0001))


func apply_volumes() -> void:
	var gs := GameSettings
	AudioServer.set_bus_mute(0, not gs.sound_enabled)
	AudioServer.set_bus_volume_db(0, _vol_db(gs.master_volume))
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index(BUS_MUSIC), _vol_db(gs.music_volume))
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index(BUS_SFX), _vol_db(gs.sfx_volume))
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index(BUS_VOICE), _vol_db(gs.voice_volume))


func _load(path: String, loop: bool = false) -> AudioStream:
	var key := path + ("#loop" if loop else "")
	if _cache.has(key):
		return _cache[key]
	if not ResourceLoader.exists(path):
		push_warning("Ses dosyası bulunamadı: " + path)
		return null
	var s: AudioStream = load(path)
	if loop:
		s = s.duplicate()
		if s is AudioStreamOggVorbis:
			(s as AudioStreamOggVorbis).loop = true
	_cache[key] = s
	return s


# ---------------- MÜZİK ----------------
func play_music(file: String, fade: float = 2.0, volume_db: float = 0.0) -> void:
	var stream := _load(MUSIC + file, true)
	if stream == null:
		return
	if _music_current.playing and _music_current.stream == stream:
		return
	var old := _music_current
	var nxt := _music_b if old == _music_a else _music_a
	nxt.stream = stream
	nxt.volume_db = -60.0
	nxt.play()
	var tw := create_tween().set_parallel(true)
	tw.tween_property(nxt, "volume_db", volume_db, fade)
	if old.playing:
		tw.tween_property(old, "volume_db", -60.0, fade)
		tw.chain().tween_callback(old.stop)
	_music_current = nxt


func stop_music(fade: float = 2.0) -> void:
	for p in [_music_a, _music_b]:
		if p.playing:
			var tw := create_tween()
			tw.tween_property(p, "volume_db", -60.0, fade)
			tw.tween_callback(p.stop)


# ---------------- DÖNGÜ ORTAM SESLERİ ----------------
func play_loop(id: String, file: String, volume_db: float = 0.0, fade: float = 1.5) -> AudioStreamPlayer:
	var p: AudioStreamPlayer = _loops.get(id)
	if p == null:
		p = _make_player(BUS_SFX)
		_loops[id] = p
	var stream := _load(SFX + file, true)
	if stream == null:
		return p
	if not p.playing or p.stream != stream:
		p.stream = stream
		p.volume_db = -60.0
		p.play()
	create_tween().tween_property(p, "volume_db", volume_db, fade)
	return p


func set_loop_volume(id: String, volume_db: float, time: float = 0.1) -> void:
	var p: AudioStreamPlayer = _loops.get(id)
	if p:
		if time <= 0.0:
			p.volume_db = volume_db
		else:
			create_tween().tween_property(p, "volume_db", volume_db, time)


func set_loop_pitch(id: String, pitch: float) -> void:
	var p: AudioStreamPlayer = _loops.get(id)
	if p:
		p.pitch_scale = clampf(pitch, 0.5, 2.0)


func stop_loop(id: String, fade: float = 1.0) -> void:
	var p: AudioStreamPlayer = _loops.get(id)
	if p and p.playing:
		var tw := create_tween()
		tw.tween_property(p, "volume_db", -60.0, fade)
		tw.tween_callback(p.stop)


func stop_all_loops(fade: float = 1.0) -> void:
	for id in _loops.keys():
		stop_loop(id, fade)


# ---------------- EFEKTLER ----------------
func play_sfx(file: String, volume_db: float = 0.0, pitch: float = 1.0) -> AudioStreamPlayer:
	var stream := _load(SFX + file)
	if stream == null:
		return null
	var p: AudioStreamPlayer = null
	for cand in _pool:
		if not cand.playing:
			p = cand
			break
	if p == null:
		p = _pool[0]
	p.stream = stream
	p.volume_db = volume_db
	p.pitch_scale = pitch
	p.play()
	return p


func click() -> void:
	play_sfx("ui_click.ogg", -6.0, randf_range(0.95, 1.05))


# ---------------- SESLENDİRME ----------------
## Anlatıcı sesi (seçili dilde) çalar, süresini (saniye) döndürür. ör: "intro_not_alone", "call_who"
func play_voice(key: String, volume_db: float = 0.0) -> float:
	var stream := _load(VOICE + Loc.lang + "/" + key + ".ogg")
	if stream == null:
		return 0.0
	_voice_player = _free_voice_player()
	_voice_player.stream = stream
	_voice_player.volume_db = volume_db
	_voice_player.play()
	return stream.get_length()


## Ruh repliklerini çalar. ses örn: "voice/ruh/kara_red_0" (Kayıp Ruh için _f/_m eki otomatik)
func play_line(ses: String, volume_db: float = 0.0) -> float:
	if ses == "":
		return 0.0
	var path := "res://assets/audio/" + ses + ".ogg"
	if not ResourceLoader.exists(path):
		path = "res://assets/audio/" + ses + "_" + spirit_gender + ".ogg"
	var stream := _load(path)
	if stream == null:
		return 0.0
	_voice_player = _free_voice_player()
	_voice_player.stream = stream
	_voice_player.volume_db = volume_db
	_voice_player.play()
	return stream.get_length()


func stop_voice() -> void:
	for p in _voice_players:
		p.stop()


## Ana seslendirmeyi kesmeden ikinci bir ses (ör. kulağın dibinden fısıltı)
func play_voice_layer(key: String, volume_db: float = 0.0) -> float:
	var stream := _load(VOICE + Loc.lang + "/" + key + ".ogg")
	if stream == null:
		return 0.0
	var p := _make_player(BUS_VOICE)
	p.stream = stream
	p.volume_db = volume_db
	p.finished.connect(p.queue_free)
	p.play()
	return stream.get_length()


func is_voice_playing() -> bool:
	for p in _voice_players:
		if p.playing:
			return true
	return false


## Boşta olan konuşma oynatıcısını verir; hepsi doluysa en eski konuşmayı (bitmeye en yakın) seçer.
## Böylece yeni bir konuşma, süren konuşmayı ortasından kesmez.
func _free_voice_player() -> AudioStreamPlayer:
	var best: AudioStreamPlayer = _voice_players[0]
	var best_left := INF
	for p in _voice_players:
		if not p.playing:
			return p
		var left := p.stream.get_length() - p.get_playback_position()
		if left < best_left:
			best_left = left
			best = p
	return best
