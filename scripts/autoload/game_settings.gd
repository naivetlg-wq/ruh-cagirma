extends Node
## Oyun ayarları: ses düzeyleri, titreşim, ekran sarsıntısı, gölgeler, ruh sesi.
## Ayarlar user://ayarlar.cfg dosyasına kaydedilir.

signal changed

const SAVE_PATH := "user://ayarlar.cfg"

var sound_enabled: bool = true
var master_volume: float = 0.9
var music_volume: float = 0.7
var sfx_volume: float = 0.9
var voice_volume: float = 1.0
var vibration: bool = true
var screen_shake: bool = true
var shadows: bool = true
## "rastgele", "kadin" veya "erkek"
var spirit_voice: String = "kadin"
## "" = telefonun dili (otomatik), yoksa tr/en/es/pt/id
var language: String = ""


func _ready() -> void:
	load_settings()


func load_settings() -> void:
	var cfg := ConfigFile.new()
	if cfg.load(SAVE_PATH) != OK:
		return
	sound_enabled = cfg.get_value("ses", "acik", sound_enabled)
	master_volume = cfg.get_value("ses", "ana", master_volume)
	music_volume = cfg.get_value("ses", "muzik", music_volume)
	sfx_volume = cfg.get_value("ses", "efekt", sfx_volume)
	voice_volume = cfg.get_value("ses", "konusma", voice_volume)
	vibration = cfg.get_value("oyun", "titresim", vibration)
	screen_shake = cfg.get_value("oyun", "sarsinti", screen_shake)
	shadows = cfg.get_value("grafik", "golgeler", shadows)
	spirit_voice = cfg.get_value("oyun", "ruh_sesi", spirit_voice)
	language = cfg.get_value("oyun", "dil", language)


func save_settings() -> void:
	var cfg := ConfigFile.new()
	cfg.set_value("ses", "acik", sound_enabled)
	cfg.set_value("ses", "ana", master_volume)
	cfg.set_value("ses", "muzik", music_volume)
	cfg.set_value("ses", "efekt", sfx_volume)
	cfg.set_value("ses", "konusma", voice_volume)
	cfg.set_value("oyun", "titresim", vibration)
	cfg.set_value("oyun", "sarsinti", screen_shake)
	cfg.set_value("grafik", "golgeler", shadows)
	cfg.set_value("oyun", "ruh_sesi", spirit_voice)
	cfg.set_value("oyun", "dil", language)
	cfg.save(SAVE_PATH)


func set_value(key: String, value: Variant) -> void:
	set(key, value)
	save_settings()
	changed.emit()


## Telefon titreşimi (ayar açıksa).
func vibrate(ms: int, amplitude: float = -1.0) -> void:
	if vibration and OS.has_feature("mobile"):
		Input.vibrate_handheld(ms, amplitude)
