class_name SpiritBrain
extends RefCounted
## AKILLI CEVAP SİSTEMİ
## Ruh, sorunun kategorisine uygun cevap havuzundan seçer (aşk -> aşk cevapları, para -> para...).
## Her cevapta bir "mod" seçilir: doğrudan, kaçamak, red, şaşırtma, oyuncuya soru sorma
## ve daha önce sorulmuşsa hatırlama ("Yine onu soruyorsun...").
## Verilen cevaplar SpiritMemory'de saklanır; ruh önceki cevaplarıyla çelişmez.
## Ruhun hikâyesi aşama aşama, oyunlar boyunca devam ederek açılır.

const MODES := ["dogrudan", "kacamak", "red", "sasirt", "soru"]

var id: String
## Ruhun seçili dildeki içeriği (dil oyun içinde değişirse anında uyum sağlar)
var data: Dictionary:
	get:
		return SpiritContent.SPIRITS[Loc.lang][id]
var gender := "m"
var _bags: Dictionary = {}
var _session_counts: Dictionary = {}
var _last_key := ""
var _streak := 0


func _init(spirit_id: String) -> void:
	if not SpiritContent.SPIRITS["tr"].has(spirit_id):
		spirit_id = "kara"
	id = spirit_id
	gender = "m"
	if id == "kayip":
		var pref := GameSettings.spirit_voice
		if pref == "kadin":
			gender = "f"
		elif pref == "erkek":
			gender = "m"
		else:
			# rastgele seçilir ama bu ruh için hep aynı kalır (hafıza tutarlılığı)
			var saved := SpiritMemory.get_text(id, "cinsiyet", "")
			if saved == "":
				saved = ["f", "m"].pick_random()
				SpiritMemory.set_text(id, "cinsiyet", saved)
			gender = saved
	AudioManager.spirit_gender = gender
	SpiritMemory.begin_session(id)


func display_name() -> String:
	return data["ad"]


func korku() -> float:
	return float(data.get("korku", 0.5))


func real_name() -> String:
	if id == "kayip":
		return "ZEYNEP" if gender == "f" else "YUSUF"
	return str(data.get("gercek_ad", ""))


## Ruhun hafızadaki adı (oyuncu öğrendiyse), yoksa görünen adı.
func known_name() -> String:
	if SpiritMemory.name_known(id) and real_name() != "":
		return real_name()
	return display_name()


# ---------------- satır seçimi ----------------
func pick(key: String) -> Dictionary:
	var pool: Array = data.get(key, [])
	if key.contains(":"):
		pool = (data["cevap"] as Dictionary).get(key, [])
	if pool.is_empty():
		return {}
	var bag: Array = _bags.get(key, [])
	if bag.is_empty():
		bag = range(pool.size())
		bag.shuffle()
	var i: int = bag.pop_front()
	_bags[key] = bag
	return (pool[i] as Dictionary).duplicate()


func fill(line: Dictionary, vars: Dictionary = {}) -> Dictionary:
	if line.is_empty():
		return line
	var ad_proper := "Zeynep" if gender == "f" else "Yusuf"
	var v := vars.duplicate()
	v["kayip_ad"] = ad_proper
	v["AD"] = real_name()
	v["ilk"] = real_name().substr(0, 1)
	for k in ["yaz", "soz"]:
		var s: String = line[k]
		for key in v.keys():
			s = s.replace("{" + str(key) + "}", str(v[key]))
		line[k] = s
	return line


func _result(line: Dictionary, mode: String, scare: float) -> Dictionary:
	return {"yaz": line.get("yaz", "..."), "soz": line.get("soz", ""), "ses": line.get("ses", ""),
		"mode": mode, "scare": scare, "askback": mode == "soru", "prefix": {}}


# ---------------- sorular ----------------
func _with_text(q: Dictionary) -> Dictionary:
	var r := q.duplicate()
	r["soru"] = (SpiritContent.QUESTION_TEXT[Loc.lang] as Dictionary).get(q["id"], q["id"])
	return r


func questions_in(cat: String) -> Array:
	var out: Array = []
	for q in SpiritContent.QUESTIONS:
		if q["kat"] == cat:
			out.append(_with_text(q))
	return out


func question_by_id(qid: String) -> Dictionary:
	for q in SpiritContent.QUESTIONS:
		if q["id"] == qid:
			return _with_text(q)
	return {}


func times_asked_total(qid: String) -> int:
	return SpiritMemory.asked_before_session(id, qid) + int(_session_counts.get(qid, 0))


func _choose_mode() -> String:
	var w: Dictionary = data["modlar"]
	var r := randf() * (w.values().reduce(func(a, b): return a + b, 0.0) as float)
	for m in MODES:
		r -= float(w.get(m, 0.0))
		if r <= 0.0:
			return m
	return "dogrudan"


## Ana fonksiyon: bir soruya cevap üretir.
## Dönüş: {yaz, soz, ses, mode, scare, askback, prefix:{soz, ses}}
func ask(qid: String, key_override: String = "") -> Dictionary:
	var q := question_by_id(qid)
	var key := key_override if key_override != "" else qid
	if q.is_empty() and key_override == "":
		return _result(fill(pick("anlamadim")), "anlamadim", 0.1)
	var tur: String = q.get("tur", "evethayir")
	var kat: String = q.get("kat", "sir")

	# aynı soru üst üste: sinirlenir
	if key == _last_key:
		_streak += 1
	else:
		_streak = 0
	_last_key = key
	var prev_sessions := SpiritMemory.asked_before_session(id, key)
	var this_session := int(_session_counts.get(key, 0))
	_session_counts[key] = this_session + 1
	SpiritMemory.note_asked(id, key)
	if _streak >= 2:
		return _result(fill(pick("tekrar")), "red", 0.9)

	var asked_before := prev_sessions > 0 or this_session > 0

	# ------- ruhun kendi hikâyesi -------
	if tur == "hikaye":
		var stages: Array = (data["hikaye"] as Dictionary).get(qid, [])
		if stages.is_empty():
			return _result(fill(pick("kacamak")), "kacamak", 0.2)
		var stage := SpiritMemory.story_stage(id, qid)
		if stage >= stages.size():
			var res := _result(fill((stages[-1] as Dictionary).duplicate()), "hatirla", korku() * 0.3)
			res["prefix"] = fill(pick("hatirla"))
			return res
		if stage > 0 and randf() < float(data["modlar"].get("red", 0.0)) * 0.5:
			return _result(fill(pick("red")), "red", korku() * 0.6)
		var line := fill((stages[stage] as Dictionary).duplicate())
		SpiritMemory.advance_story(id, qid)
		if qid == "ad" and stage == stages.size() - 1 and real_name() != "":
			SpiritMemory.set_name_known(id)
		return _result(line, "hikaye", korku() * 0.35)

	if tur == "varlik":
		return _result(fill(pick("varlik")), "dogrudan", 0.1)

	# ------- kişisel sorular -------
	var has_val := SpiritMemory.has_value(id, key)
	var mode := _choose_mode()
	if asked_before and has_val and randf() < 0.75:
		mode = "hatirla"
	# ölüm yaşı gibi ağır sorularda bazı ruhlar hep reddeder (satırları zaten "SORMA")
	match mode:
		"kacamak", "red":
			return _result(fill(pick(mode)), mode, korku() * (0.6 if mode == "red" else 0.25))
		"sasirt":
			return _result(fill(pick("sasirt")), "sasirt", 1.0)
		"soru":
			var l := fill(pick("soru"))
			if not l.is_empty():
				return _result(l, "soru", 0.2)
	var res2 := _direct(tur, kat, key)
	if mode == "hatirla":
		res2["mode"] = "hatirla"
		res2["prefix"] = fill(pick("hatirla"))
	return res2


func _direct(tur: String, kat: String, key: String) -> Dictionary:
	var parts := tur.split(":")
	var kind: String = parts[0]
	var lo := int(parts[1]) if parts.size() > 1 else 0
	var hi := int(parts[2]) if parts.size() > 2 else 9
	var stored: Variant = SpiritMemory.get_value(id, key)
	var line: Dictionary
	match kind:
		"evethayir":
			var v: String = stored if stored != null else _yes_no()
			SpiritMemory.set_value(id, key, v)
			line = fill(pick(kat + ":" + v))
			if line.is_empty():
				line = {"yaz": v, "soz": "", "ses": ""}
		"harf", "isim_kismi":
			var h: String = stored if stored != null else _rand_letter()
			SpiritMemory.set_value(id, key, h)
			line = fill(pick("isim_kismi" if kind == "isim_kismi" else "harf"), {"harf": h})
		"harfler":
			var hs: String = stored if stored != null else _letters(3)
			SpiritMemory.set_value(id, key, hs)
			line = fill(pick("harfler"), {"harfler": hs})
		"sayi", "zaman", "olum":
			var n: int = int(stored) if stored != null else randi_range(lo, hi)
			SpiritMemory.set_value(id, key, n)
			line = fill(pick(kind), {"sayi": str(n)})
		"gelecek":
			var pool: Array = data.get("gelecek", [])
			var gi: int = int(stored) if stored != null else randi() % maxi(pool.size(), 1)
			SpiritMemory.set_value(id, key, gi)
			line = fill((pool[gi] as Dictionary).duplicate()) if not pool.is_empty() else {}
		_:
			line = fill(pick("kacamak"))
	return _result(line, "dogrudan", korku() * 0.3)


func _yes_no() -> String:
	var w: Array = data["evet_hayir"]
	var r := randf()
	if r < float(w[0]):
		return "EVET"
	if r < float(w[0]) + float(w[1]):
		return "HAYIR"
	return "BELKİ"


func _rand_letter() -> String:
	var pool: String = Loc.board()["isim_harfleri"]
	return pool[randi() % pool.length()]


func _letters(n: int) -> String:
	var out: PackedStringArray = []
	while out.size() < n:
		var h := _rand_letter()
		if not out.has(h):
			out.append(h)
	return " ".join(out)


# ---------------- oyuncunun yazdığı soru ----------------
static func normalize(text: String) -> String:
	return Loc.normalize_question(text)


## Yazılan soruyu en uygun hazır soruya eşler. Bulamazsa "" döner.
static func classify(text: String) -> String:
	var t := normalize(text)
	for kw in SpiritContent.KEYWORDS[Loc.lang]:
		var ok := true
		for word in kw["kelimeler"]:
			if not t.contains(str(word)):
				ok = false
				break
		if ok:
			return kw["id"]
	return ""


const _WH := {
	"tr": ["ne ", "kim", "nasıl", "neden", "nerede", "kaç", "hangi"],
	"en": ["what", "who", "how", "why", "where", "when", "which"],
	"es": ["que ", "quien", "como", "por que", "donde", "cuando", "cual"],
	"pt": ["o que", "quem", "como", "por que", "onde", "quando", "qual"],
	"id": ["apa yang", "siapa", "bagaimana", "kenapa", "mengapa", "di mana", "kapan", "berapa"],
}
const _AUX_EN := ["will ", "do ", "does ", "is ", "are ", "am ", "can ", "should ", "did ", "has ", "have ", "would ", "could "]


## Evet/hayır sorusu mu? (soru kelimesiyle başlayan sorular hariç)
static func is_yes_no(text: String) -> bool:
	var t := normalize(text)
	for w in _WH.get(Loc.lang, []):
		if t.begins_with(w):
			return false
	match Loc.lang:
		"tr":
			var p := " " + t.replace("?", " ") + " "
			for m in [" mi ", " mı ", " mu ", " mü ", " miyim ", " mıyım ", " muyum ", " müyüm ", " mi", " mı"]:
				if p.contains(m):
					return true
			return false
		"en":
			for a in _AUX_EN:
				if t.begins_with(a):
					return true
			return t.ends_with("?")
		"id":
			return t.begins_with("apakah") or t.ends_with("?")
		_:
			return t.ends_with("?")


const TopicAnswers = preload("res://scripts/data/topic_answers.gd")

const _FOLD := {"ç": "c", "ğ": "g", "ı": "i", "ö": "o", "ş": "s", "ü": "u", "â": "a", "î": "i", "û": "u"}


## Türkçe metni karaktersiz, noktalamasız hale getirir: "Futbolcu olacak MIYIM?" -> "futbolcu olacak miyim"
static func fold_tr(text: String) -> String:
	var t := text.strip_edges().replace("İ", "i").replace("I", "ı").to_lower()
	var out := ""
	for ch in t:
		var c: String = _FOLD.get(ch, ch)
		if (c >= "a" and c <= "z") or (c >= "0" and c <= "9"):
			out += c
		else:
			out += " "
	while out.contains("  "):
		out = out.replace("  ", " ")
	return out.strip_edges()


## Yazılan soruyu hazır konulardan birine eşler (kelime başında arar, eklere bakmaz).
static func match_topic(text: String) -> Dictionary:
	var t := " " + fold_tr(text) + " "
	for topic in TopicAnswers.TOPICS:
		for kw in topic["kelimeler"]:
			if t.contains(" " + str(kw)):
				return topic
	return {}


## Eski anahtar kelimeleri de Türkçe karaktersiz yazılmış sorularla eşler.
static func classify_folded(text: String) -> String:
	var t := " " + fold_tr(text) + " "
	for kw in SpiritContent.KEYWORDS["tr"]:
		var ok := true
		for word in kw["kelimeler"]:
			var f := fold_tr(str(word))
			# "öl" -> "ol" gibi kısalıp anlamı değişen kökler atlanır ("olacak" ölüm sorusu sanılmasın)
			if f != str(word) and f.length() < 4:
				ok = false
				break
			if not t.contains(f):
				ok = false
				break
		if ok:
			return kw["id"]
	return ""


func _ask_topic(topic: Dictionary) -> Dictionary:
	var key := "konu:" + str(topic["id"])
	if key == _last_key:
		_streak += 1
	else:
		_streak = 0
	_last_key = key
	var asked_before := SpiritMemory.asked_before_session(id, key) > 0 or int(_session_counts.get(key, 0)) > 0
	_session_counts[key] = int(_session_counts.get(key, 0)) + 1
	SpiritMemory.note_asked(id, key)
	if _streak >= 2:
		return _result(fill(pick("tekrar")), "red", 0.9)
	# ara sıra ruh oyun oynar (ama çoğunlukla cevap verir)
	if not asked_before and randf() < 0.12:
		var m := ["kacamak", "sasirt"].pick_random() as String
		var l := fill(pick(m))
		if not l.is_empty():
			return _result(l, m, korku() * 0.5)
	var stored: Variant = SpiritMemory.get_value(id, key)
	var v: String = stored if stored != null else _yes_no()
	SpiritMemory.set_value(id, key, v)
	var slug := {"EVET": "evet", "HAYIR": "hayir"}.get(v, "belki") as String
	var line := {"yaz": Loc.board()["evet"] if v == "EVET" else (Loc.board()["hayir"] if v == "HAYIR" else "BELKİ"),
		"soz": str(topic.get(v, "")), "ses": "voice/tr/konu_%s_%s_%s" % [topic["id"], slug, id]}
	var res := _result(line, "dogrudan", korku() * 0.35)
	if asked_before:
		res["mode"] = "hatirla"
		res["prefix"] = fill(pick("hatirla"))
	return res


func ask_custom(text: String) -> Dictionary:
	if Loc.lang == "tr":
		var topic := match_topic(text)
		if not topic.is_empty():
			return _ask_topic(topic)
	var qid := classify(text)
	if qid == "" and Loc.lang == "tr":
		qid = classify_folded(text)
	if qid != "":
		return ask(qid)
	var long_enough := normalize(text).replace(" ", "").length() >= 4
	if is_yes_no(text) or (Loc.lang == "tr" and long_enough) or (long_enough and text.contains("?")):
		var key := "ozel:" + fold_tr(text).sha1_text().substr(0, 10)
		# kendi soruları "sırlar" havuzundan yanıtlanır, cevap hafızada saklanır
		var fake := {"id": key, "kat": "sir", "tur": "evethayir"}
		var before := SpiritMemory.asked_before_session(id, key) > 0
		_session_counts[key] = int(_session_counts.get(key, 0)) + 1
		SpiritMemory.note_asked(id, key)
		var mode := _choose_mode()
		if mode in ["kacamak", "sasirt"] and randf() < 0.5:
			return _result(fill(pick(mode)), mode, korku() * 0.5)
		var res := _direct("evethayir", fake["kat"], key)
		if before:
			res["mode"] = "hatirla"
			res["prefix"] = fill(pick("hatirla"))
		return res
	return _result(fill(pick("anlamadim")), "anlamadim", 0.1)


# ---------------- diğer ----------------
func greeting() -> Dictionary:
	var calls := SpiritMemory.calls(id)
	var line: Dictionary
	if calls <= 1:
		line = pick("selam_ilk")
	elif SpiritMemory.name_known(id) and not (data.get("selam_ad", []) as Array).is_empty():
		line = pick("selam_ad")
	else:
		line = pick("selam_tekrar")
	return fill(line)


func reaction(question_text: String, yes: bool) -> Dictionary:
	SpiritMemory.remember_player_answer(id, question_text, yes)
	return fill(pick("tepki_evet" if yes else "tepki_hayir"))


func line(key: String) -> Dictionary:
	return fill(pick(key))


## Fincanın gideceği hedeflere böler. Seçili dilin EVET/HAYIR/VEDA karşılıkları
## tahtadaki alanlara gider; diğer kelimeler o dilin alfabesiyle harf harf hecelenir.
static func tokenize(answer: String) -> Array:
	var b: Dictionary = Loc.board()
	var words_map := {b["evet"]: "EVET", b["hayir"]: "HAYIR", b["veda"]: "VEDA"}
	var a := answer.strip_edges()
	var bye: String = b["veda"]
	if bye.contains(" "):
		a = a.replace(bye, "§VEDA§")
	var tokens: Array = []
	var words := a.split(" ", false)
	for wi in words.size():
		var w: String = words[wi]
		if w == "§VEDA§":
			tokens.append({"hedef": "VEDA", "goster": bye})
		elif words_map.has(w):
			tokens.append({"hedef": words_map[w], "goster": w})
		else:
			for ch in Loc.to_board_letters(w):
				if BoardLayout.has(ch):
					tokens.append({"hedef": ch, "goster": ch})
		if wi < words.size() - 1:
			tokens.append({"hedef": "_", "goster": " "})
	return tokens
