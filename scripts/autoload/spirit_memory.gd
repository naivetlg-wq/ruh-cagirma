extends Node
## RUHLARIN HAFIZASI
## Her ruhun hafızası ayrı tutulur ve oyunlar arasında saklanır (user://ruh_hafiza.cfg):
## - kaç kez çağrıldığı, adının öğrenilip öğrenilmediği,
## - hangi soruların daha önce sorulduğu (önceki oyunlar dahil),
## - verdiği cevaplar (aynı soruya çelişkili cevap vermemesi için),
## - hikâyesinin hangi aşamasına kadar anlattığı,
## - oyuncunun ruhun sorularına verdiği cevaplar.
## Ayrıca tamamlanan seans sayısı (Gizli Varlık kilidi) burada tutulur.

const PATH := "user://ruh_hafiza.cfg"

var _cfg := ConfigFile.new()
var _session_snapshot: Dictionary = {}   # ruh -> {soru_anahtari: önceki oyunlardaki sayısı}


func _ready() -> void:
	_cfg.load(PATH)


func _save() -> void:
	_cfg.save(PATH)


func _mget(spirit: String, key: String, def: Variant) -> Variant:
	return _cfg.get_value(spirit, key, def)


func _mput(spirit: String, key: String, v: Variant) -> void:
	_cfg.set_value(spirit, key, v)
	_save()


# ---------------- seans ----------------
func begin_session(spirit: String) -> void:
	var asked: Dictionary = _mget(spirit, "sorulan", {})
	_session_snapshot[spirit] = asked.duplicate()
	_mput(spirit, "cagri", calls(spirit) + 1)


func calls(spirit: String) -> int:
	return int(_mget(spirit, "cagri", 0))


func completed_seances() -> int:
	return int(_cfg.get_value("genel", "tamamlanan", 0))


func add_completed_seance() -> int:
	var n := completed_seances() + 1
	_cfg.set_value("genel", "tamamlanan", n)
	_save()
	return n


func is_unlocked(spirit: String) -> bool:
	var d: Dictionary = (SpiritContent.SPIRITS["tr"] as Dictionary).get(spirit, {})
	if not d.get("kilitli", false):
		return true
	return completed_seances() >= SpiritContent.UNLOCK_SEANCES


# ---------------- sorular ----------------
func asked_before_session(spirit: String, key: String) -> int:
	var snap: Dictionary = _session_snapshot.get(spirit, {})
	return int(snap.get(key, 0))


func note_asked(spirit: String, key: String) -> void:
	var asked: Dictionary = _mget(spirit, "sorulan", {})
	asked[key] = int(asked.get(key, 0)) + 1
	_mput(spirit, "sorulan", asked)


func has_value(spirit: String, key: String) -> bool:
	var vals: Dictionary = _mget(spirit, "degerler", {})
	return vals.has(key)


func get_value(spirit: String, key: String) -> Variant:
	var vals: Dictionary = _mget(spirit, "degerler", {})
	return vals.get(key)


func set_value(spirit: String, key: String, v: Variant) -> void:
	var vals: Dictionary = _mget(spirit, "degerler", {})
	vals[key] = v
	_mput(spirit, "degerler", vals)


# ---------------- hikâye ----------------
func story_stage(spirit: String, qid: String) -> int:
	var st: Dictionary = _mget(spirit, "hikaye", {})
	return int(st.get(qid, 0))


func advance_story(spirit: String, qid: String) -> void:
	var st: Dictionary = _mget(spirit, "hikaye", {})
	st[qid] = int(st.get(qid, 0)) + 1
	_mput(spirit, "hikaye", st)


func name_known(spirit: String) -> bool:
	return bool(_mget(spirit, "ad_biliniyor", false))


func set_name_known(spirit: String) -> void:
	_mput(spirit, "ad_biliniyor", true)


func remember_player_answer(spirit: String, question: String, yes: bool) -> void:
	var a: Dictionary = _mget(spirit, "oyuncu", {})
	a[question] = yes
	_mput(spirit, "oyuncu", a)


func get_text(spirit: String, key: String, def: String = "") -> String:
	return str(_mget(spirit, key, def))


func set_text(spirit: String, key: String, v: String) -> void:
	_mput(spirit, key, v)


## Ayarlardan: bütün ruhların hafızasını ve kilitleri sıfırlar.
func reset_all() -> void:
	_cfg = ConfigFile.new()
	_session_snapshot.clear()
	_save()
