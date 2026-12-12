class_name LiveDirector
extends Node
## Canlı yayın yönetmeni: kontrol programından gelen hediye olaylarını mevcut odanın
## efektleriyle (mumlar, fincan, gölge, sesler) oynatır, yapay zekâ konuşmasını çalar.
## Sadece canlı modda (LiveBridge.aktif) oluşturulur; normal oyun akışına dokunmaz.

const KUYRUK_SINIRI := 8
const KORUNMA_SURESI := 30.0

var room: SeanceRoom
var korunma_bitis := 0.0

var _kuyruk: Array = []
var _calisiyor := false
var _ses: AudioStreamPlayer
var _konusma_id := ""
var _konusma_suresi := 0.0
var _banner: Control
var _banner_ad: Label
var _banner_alt: Label
var _durum: Label
var _t := 0.0


func _init(r: SeanceRoom) -> void:
	room = r


func _ready() -> void:
	_ses = AudioStreamPlayer.new()
	_ses.bus = AudioManager.BUS_VOICE
	_ses.volume_db = 3.0
	_ses.finished.connect(_konusma_bitti)
	add_child(_ses)
	_arayuz()
	LiveBridge.mesaj_geldi.connect(_mesaj)
	LiveBridge.baglanti_degisti.connect(func(_b: bool) -> void: _durum_yaz())
	_durum_yaz()


# ======================= ARAYÜZ =======================
func _arayuz() -> void:
	# canlıda kullanılmayan dokunmatik öğeleri gizle (mikrofon, duraklatma)
	room.hud.mic.visible = false
	for c in room.hud.get_children():
		if c is Button:
			c.visible = false

	var katman := CanvasLayer.new()
	katman.layer = 3
	add_child(katman)
	var kok := Control.new()
	kok.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	kok.mouse_filter = Control.MOUSE_FILTER_IGNORE
	katman.add_child(kok)

	_banner = VBoxContainer.new()
	_banner.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	_banner.offset_top = -470
	_banner.offset_bottom = -170
	_banner.offset_left = 50
	_banner.offset_right = -50
	_banner.alignment = BoxContainer.ALIGNMENT_CENTER
	_banner.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_banner.modulate.a = 0.0
	kok.add_child(_banner)

	_banner_ad = UITheme.label("", 84, Color(1.0, 0.78, 0.42), UITheme.FONT_TITLE)
	_banner_ad.add_theme_color_override("font_shadow_color", Color(0.75, 0.12, 0.02, 0.8))
	_banner_ad.add_theme_constant_override("shadow_outline_size", 22)
	_banner_ad.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_banner.add_child(_banner_ad)
	_banner_alt = UITheme.label("", 50, Color(0.9, 0.84, 0.76), UITheme.FONT_ITALIC)
	_banner_alt.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.95))
	_banner_alt.add_theme_constant_override("shadow_outline_size", 12)
	_banner_alt.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_banner.add_child(_banner_alt)

	_durum = UITheme.label("", 30, Color(0.85, 0.3, 0.25), UITheme.FONT_BODY)
	_durum.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	_durum.offset_top = -80
	_durum.offset_bottom = -30
	_durum.mouse_filter = Control.MOUSE_FILTER_IGNORE
	kok.add_child(_durum)


func _durum_yaz() -> void:
	# bağlantı varken ekranda hiçbir şey yazmaz; kopunca yayıncı fark etsin diye küçük uyarı
	_durum.text = "" if LiveBridge.bagli else "● kontrol programı bekleniyor"


func _banner_goster(ad: String, alt: String) -> void:
	if ad == "":
		return
	_banner_ad.text = ad
	_banner_alt.text = alt
	_banner.scale = Vector2(0.9, 0.9)
	_banner.pivot_offset = _banner.size * 0.5
	var tw := create_tween().set_parallel(true)
	tw.tween_property(_banner, "modulate:a", 1.0, 0.35)
	tw.tween_property(_banner, "scale", Vector2.ONE, 0.5).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tw.chain().tween_interval(3.6)
	tw.chain().tween_property(_banner, "modulate:a", 0.0, 1.2)


# ======================= MESAJLAR =======================
func _mesaj(v: Dictionary) -> void:
	match str(v.get("tip", "")):
		"olay":
			_olay_ekle(v)
		"konus":
			_konus(v)
		"sustur":
			_kuyruk.clear()
			_ses.stop()
			_konusma_bitti()


func _olay_ekle(v: Dictionary) -> void:
	var ad := str(v.get("kullanici", ""))
	if ad != "":
		var hediye := str(v.get("hediye", ""))
		var adet := int(v.get("adet", 1))
		_banner_goster(ad, ("%d %s gönderdi" % [adet, hediye]) if adet > 1 else ("%s gönderdi" % hediye))
	# kuyruk taşarsa en eski küçük olay atılır
	if _kuyruk.size() >= KUYRUK_SINIRI:
		for i in _kuyruk.size():
			if str(_kuyruk[i].get("olay", "")) in ["mum_titret", "fisilti"]:
				_kuyruk.remove_at(i)
				break
	if _kuyruk.size() < KUYRUK_SINIRI:
		_kuyruk.append(v)
	_isle()


func _isle() -> void:
	if _calisiyor:
		return
	_calisiyor = true
	while not _kuyruk.is_empty():
		# oda hazır olana kadar bekle (açılış, çağırma)
		while room.state != SeanceRoom.State.READY:
			await room.wait(0.25)
		var v: Dictionary = _kuyruk.pop_front()
		room.state = SeanceRoom.State.BUSY
		await _oynat(str(v.get("olay", "")), v)
		room._set_ready()
		await room.wait(0.4)
	_calisiyor = false


# ======================= KONUŞMA =======================
func _konus(v: Dictionary) -> void:
	var yol := str(v.get("dosya", ""))
	var akis: AudioStream = null
	if FileAccess.file_exists(yol):
		match yol.get_extension().to_lower():
			"wav":
				akis = AudioStreamWAV.load_from_file(yol)
			"mp3":
				akis = AudioStreamMP3.load_from_file(yol)
			"ogg":
				akis = AudioStreamOggVorbis.load_from_file(yol)
	if akis == null:
		LiveBridge.gonder({"tip": "hata", "metin": "ses dosyası açılamadı: " + yol})
		LiveBridge.gonder({"tip": "konusma_bitti", "id": v.get("id", "")})
		return
	if _ses.playing:
		_ses.stop()
		_konusma_bitti()
	_konusma_id = str(v.get("id", ""))
	_konusma_suresi = akis.get_length()
	_ses.stream = akis
	_ses.play()
	_kis(true)
	room.hud.show_say(str(v.get("metin", "")), maxf(_konusma_suresi - 1.0, 2.5))


func _konusma_bitti() -> void:
	_kis(false)
	if _konusma_id != "":
		LiveBridge.gonder({"tip": "konusma_bitti", "id": _konusma_id})
		_konusma_id = ""


## Yapay zekâ konuşurken müzik ve efektleri kısar, bitince eski haline getirir.
func _kis(ac: bool) -> void:
	var muzik := AudioServer.get_bus_index(AudioManager.BUS_MUSIC)
	var efekt := AudioServer.get_bus_index(AudioManager.BUS_SFX)
	if ac:
		var m0 := AudioServer.get_bus_volume_db(muzik)
		var e0 := AudioServer.get_bus_volume_db(efekt)
		var tw := create_tween().set_parallel(true)
		tw.tween_method(func(x: float) -> void: AudioServer.set_bus_volume_db(muzik, x), m0, m0 - 11.0, 0.4)
		tw.tween_method(func(x: float) -> void: AudioServer.set_bus_volume_db(efekt, x), e0, e0 - 6.0, 0.4)
	else:
		AudioManager.apply_volumes()


func _process(delta: float) -> void:
	_t += delta


func korunuyor() -> bool:
	return Time.get_ticks_msec() / 1000.0 < korunma_bitis


# ======================= OLAYLAR =======================
func _oynat(olay: String, v: Dictionary) -> void:
	var koruma := korunuyor() or bool(v.get("korunuyor", false))
	match olay:
		"mum_titret":
			await _mum_titret()
		"fisilti":
			await room.director._whisper_behind()
		"tahta_hareket":
			await _tahta(str(v.get("kullanici", "")))
		"kapi_acilir":
			await _kapi()
		"muska":
			await _muska()
		"mumlar_soner":
			await _mumlar_soner()
		"cin_gorunur":
			await _cin_gorunur()
			if koruma:
				await _muska_savunur()
		"buyuk_saldiri":
			await _buyuk_saldiri(koruma)


func _mum_titret() -> void:
	AudioManager.play_sfx(["pool/breath_deep_1.ogg", "pool/breath_deep_2.ogg"].pick_random(), -10.0)
	for i in 4:
		for c in room.builder.candles:
			c.gust(randf_range(0.7, 1.0))
		if i == 1:
			AudioManager.play_sfx(["wood_creak_1.ogg", "wood_creak_2.ogg"].pick_random(), -12.0)
		await room.wait(0.55)


## Fincan, hediye gönderenin adını tahtada harf harf yazar.
func _tahta(ad: String) -> void:
	var kelime := ""
	for parca in ad.split(" ", false):
		var harfler := Loc.to_board_letters(parca)
		var temiz := ""
		for ch in harfler:
			if BoardLayout.has(ch):
				temiz += ch
		if temiz.length() >= 2:
			kelime = temiz.substr(0, 8)
			break
	if kelime == "":
		kelime = (Loc.board()["kendiliginden"] as Array).pick_random()
	room.hud.clear_answer()
	AudioManager.play_sfx("distant_moan.ogg", -6.0)
	room.cup.tremble = 0.35
	room.create_tween().tween_property(room.cup, "spirit_glow", 0.7, 0.6)
	await room.wait(0.6)
	room.cup.tremble = 0.1
	await room.spell(kelime, 0.55)
	room.cup.tremble = 0.0
	AudioManager.play_sfx("scare_stinger.ogg", -14.0)
	room.hud.fade_answer(2.5)
	await room.cup.glide_to(room.rest_position(), 0.35)
	room.cup.release_autopilot()
	room.create_tween().tween_property(room.cup, "spirit_glow", 0.0, 1.5)


## Kapı ekranın dışında, odanın yan tarafında: gıcırtı, buz gibi rüzgâr, soğuk ışık, çarpma.
func _kapi() -> void:
	AudioManager.play_sfx("wood_creak_3.ogg", 2.0, 0.62)
	AudioManager.play_sfx("wood_creak_1.ogg", -4.0, 0.55)
	AudioManager.set_loop_volume("wind", -3.0, 1.2)
	room.look_glance(deg_to_rad(-9.0), 1.6)
	room.set_fx(0.35, Color(0.12, 0.2, 0.42, 0.28), 1.4)
	for c in room.builder.candles:
		c.set_color_override(Color(0.6, 0.75, 1.3), 1.2)
	for i in 6:
		for c in room.builder.candles:
			c.gust(1.0)
		await room.wait(0.45)
	AudioManager.play_sfx(["pool/whisper_female_1.ogg", "pool/whisper_female_3.ogg"].pick_random(), -8.0)
	await room.wait(0.8)
	AudioManager.play_sfx("door_slam.ogg", 3.0)
	SceneRouter.flash(Color(0.6, 0.7, 0.9, 0.22), 0.3)
	room.shake(0.7, 0.7)
	AudioManager.set_loop_volume("wind", -16.0, 2.0)
	room.look_glance(0.0, 1.2)
	await room.wait(1.0)
	for c in room.builder.candles:
		c.set_color_override(Color(1, 1, 1), 2.0)
	room.set_fx(0.0, Color(0, 0, 0, 0), 2.0)
	await room.wait(1.0)


## Muska: mumlar altın rengine döner, varlık geri çekilir, bir süre saldırılar zayıflar.
func _muska() -> void:
	korunma_bitis = Time.get_ticks_msec() / 1000.0 + KORUNMA_SURESI
	AudioManager.play_sfx("ui_bell.ogg", 0.0, 0.7)
	AudioManager.play_sfx("summon_rise.ogg", -10.0, 1.3)
	AudioManager.set_loop_volume("breath", -60.0, 2.0)
	AudioManager.set_loop_volume("drone", -30.0, 2.0)
	room.cup.tremble = 0.0
	room.create_tween().tween_property(room.cup, "spirit_glow", 0.0, 0.8)
	for c in room.builder.candles:
		c.relight()
		c.set_color_override(Color(1.7, 1.25, 0.45), 0.8)
	room.set_fx(0.25, Color(0.45, 0.3, 0.04, 0.2), 0.8)
	SceneRouter.flash(Color(1.0, 0.8, 0.35, 0.25), 0.6)
	await room.wait(1.2)
	AudioManager.play_sfx(["pool/whisper_reversed_1.ogg", "pool/whisper_reversed_2.ogg"].pick_random(), -12.0, 0.8)
	await room.wait(3.0)
	for c in room.builder.candles:
		c.set_color_override(Color(1.15, 1.02, 0.85), 3.0)
	room.set_fx(0.0, Color(0, 0, 0, 0), 3.0)
	AudioManager.set_loop_volume("drone", -20.0 + room.brain.korku() * 6.0, 20.0)
	AudioManager.set_loop_volume("breath", -24.0, 30.0)
	await room.wait(1.0)


## Muska varken cin saldırmaya çalışır ama geri püskürtülür.
func _muska_savunur() -> void:
	AudioManager.play_sfx(["cin_growl_1.ogg", "cin_growl_2.ogg"].pick_random(), 0.0)
	room.shake(0.35, 0.8)
	_cin_goster(Vector3(0.0, 0.15, -0.85), 0.0010, Color(1.0, 0.2, 0.1), 2.0, 0.2, 0.5, 0.2)  # beklemeden başlar
	await room.wait(0.9)
	AudioManager.play_sfx("ui_bell.ogg", 0.0, 0.6)
	for c in room.builder.candles:
		c.set_color_override(Color(1.8, 1.3, 0.4), 0.2)
	SceneRouter.flash(Color(1.0, 0.82, 0.4, 0.35), 0.5)
	await room.wait(1.4)
	for c in room.builder.candles:
		c.set_color_override(Color(1.15, 1.02, 0.85), 2.0)
	await room.wait(0.8)


func _mumlar_soner() -> void:
	AudioManager.play_sfx(["pool/riser_1.ogg", "pool/riser_2.ogg", "pool/riser_3.ogg"].pick_random(), -6.0)
	await room.wait(1.8)
	AudioManager.play_sfx("candle_blowout.ogg", 2.0)
	room.cup.spirit_glow = 0.0
	for c in room.builder.candles:
		c.blow_out()
		await room.wait(0.05)
	room.set_fx(0.95, Color(0, 0, 0, 0), 0.3)
	AudioManager.play_sfx("heartbeat.ogg", -2.0)
	await room.wait(1.2)
	room.create_tween().tween_property(room.cup, "spirit_glow", 0.9, 1.5)
	AudioManager.play_sfx(["pool/whisper_ear_1.ogg", "pool/whisper_ear_2.ogg"].pick_random(), -6.0)
	await room.wait(4.0)
	for c in room.builder.candles:
		AudioManager.play_sfx("match_strike.ogg", -8.0, randf_range(0.9, 1.1))
		c.relight()
		await room.wait(0.5)
	room.set_fx(0.0, Color(0, 0, 0, 0), 1.5)
	room.create_tween().tween_property(room.cup, "spirit_glow", 0.0, 1.5)


## Gölge cin, arkasındaki duvar kızıl ışıkla aydınlanınca görünür olur (siyah siluet + kırmızı gözler).
func _cin_goster(konum: Vector3, boy: float, renk: Color, enerji: float, gelis: float, kalis: float, gidis: float) -> void:
	var f := room.builder.shadow_figure
	var eski_konum := f.position
	var eski_boy := f.pixel_size
	f.position = konum
	f.pixel_size = boy
	var isik := OmniLight3D.new()
	isik.position = Vector3(konum.x, 0.5, konum.z - 0.6)
	isik.light_color = renk
	isik.light_energy = 0.0
	isik.omni_range = 1.8
	room.add_child(isik)
	var tw := room.create_tween()
	tw.tween_property(isik, "light_energy", enerji, gelis)
	tw.tween_interval(kalis)
	tw.tween_property(isik, "light_energy", 0.0, gidis)
	room.show_figure(gelis, kalis, gidis)
	await room.wait(gelis + kalis + gidis + 0.05)
	isik.queue_free()
	f.position = eski_konum
	f.pixel_size = eski_boy


func _cin_gorunur() -> void:
	# önce soğuk ışık, ağır nefes; sonra kızıl ışıkta cin belirir, hırlar, güler
	AudioManager.play_sfx("cin_breath_loop.ogg", -2.0)
	for c in room.builder.candles:
		c.set_color_override(Color(0.35, 0.55, 1.6), 0.6)
	room.set_fx(0.5, Color(0.1, 0.2, 0.5, 0.3), 0.6)
	await room.wait(1.4)
	for c in room.builder.candles:
		c.set_color_override(Color(1.4, 0.35, 0.2), 0.4)
		c.gust(0.8)
	room.set_fx(0.6, Color(0.35, 0.02, 0.0, 0.25), 0.4)
	AudioManager.play_sfx("scare_stinger.ogg", -4.0)
	AudioManager.play_sfx(["cin_growl_1.ogg", "cin_growl_2.ogg"].pick_random(), 2.0)
	AudioManager.play_sfx("cin_murmur.ogg", -6.0)
	room.shake(0.5, 2.0)
	room.cup.tremble = 0.8
	_cin_goster(Vector3(0.0, 0.15, -0.8), 0.0010, Color(1.0, 0.15, 0.08), 3.0, 0.5, 2.6, 0.7)  # beklemeden başlar
	await room.wait(1.2)
	AudioManager.play_sfx("demonic_laugh.ogg", -6.0)
	AudioManager.play_sfx(["pool/inhuman_male_1.ogg", "pool/inhuman_male_2.ogg", "pool/inhuman_male_3.ogg"].pick_random(), -4.0)
	await room.wait(2.7)
	room.cup.tremble = 0.0
	for c in room.builder.candles:
		c.set_color_override(Color(1, 1, 1), 1.5)
	room.set_fx(0.0, Color(0, 0, 0, 0), 1.8)
	await room.wait(1.0)


func _buyuk_saldiri(koruma: bool) -> void:
	AudioManager.play_sfx("scare_stinger.ogg", 0.0)
	await room.director._room_shake()
	await room.director._cup_frenzy()
	# kızıl ışık: cin masanın hemen arkasında belirir
	for c in room.builder.candles:
		c.set_color_override(Color(1.6, 0.2, 0.1), 0.2)
		c.gust(1.0)
	room.set_fx(0.7, Color(0.35, 0.0, 0.0, 0.25), 0.2)
	AudioManager.play_sfx("cin_scream.ogg", 0.0)
	AudioManager.play_sfx("demonic_laugh.ogg", -4.0)
	room.shake(1.0, 1.8)
	SceneRouter.flash(Color(0.6, 0.05, 0.02, 0.5), 0.6)
	await _cin_goster(Vector3(0.0, 0.1, -0.55), 0.0010, Color(1.0, 0.1, 0.05), 4.0, 0.08, 1.8, 0.3)
	if koruma:
		await _muska_savunur()
		room.set_fx(0.0, Color(0, 0, 0, 0), 1.5)
		return
	AudioManager.play_sfx("candle_blowout.ogg", 2.0)
	for c in room.builder.candles:
		c.blow_out()
	room.set_fx(1.0, Color(0.2, 0.0, 0.0, 0.25), 0.2)
	AudioManager.play_sfx("heartbeat.ogg", -2.0)
	AudioManager.play_sfx(["cin_growl_1.ogg", "cin_growl_2.ogg"].pick_random(), 0.0)
	await room.wait(1.6)
	# karanlıkta sadece kızıl gözler ve duvardaki ışık
	await _cin_goster(Vector3(0.25, 0.15, -0.85), 0.0010, Color(0.8, 0.05, 0.02), 1.6, 0.6, 1.4, 0.8)
	await room.wait(0.8)
	for c in room.builder.candles:
		c.set_color_override(Color(1, 1, 1), 0.1)
		AudioManager.play_sfx("match_strike.ogg", -8.0, randf_range(0.9, 1.1))
		c.relight()
		await room.wait(0.4)
	room.set_fx(0.0, Color(0, 0, 0, 0), 2.0)
	await room.wait(1.0)
