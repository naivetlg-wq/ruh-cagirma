class_name BoardLayout
extends RefCounted
## Harf tahtasının yerleşimi seçilen dilin alfabesine göre hesaplanır.
## İki yay halinde harfler, alt sırada 0-9, sol üstte EVET (YES/SÍ/SIM/YA),
## sağ üstte HAYIR (NO/NÃO/TIDAK), altta VEDA (GOODBYE/ADIÓS/ADEUS/SELAMAT TINGGAL).
## Konumlar tahta dokusu koordinatlarında (2048x1792) hesaplanıp 0-1 UV'ye çevrilir.

const BOARD_SIZE := Vector2(1.0, 0.875)
const TEX := Vector2(2048, 1792)

static var _cache_lang := ""
static var _targets: Dictionary = {}
static var _angles: Dictionary = {}
static var _sizes: Dictionary = {}
static var _labels: Dictionary = {}   # hedef anahtarı -> tahtada yazan metin


static func _build() -> void:
	if _cache_lang == Loc.lang and not _targets.is_empty():
		return
	_cache_lang = Loc.lang
	_targets.clear()
	_angles.clear()
	_sizes.clear()
	_labels.clear()
	var b: Dictionary = Loc.board()
	var alfabe: String = b["alfabe"]
	var n := alfabe.length()
	var n1 := int(ceil(n / 2.0))
	var cx := TEX.x * 0.5
	_arc(alfabe.substr(0, n1), 1350.0, 1950.0, 1.36, cx)
	_arc(alfabe.substr(n1), 1100.0, 1900.0, 1.56, cx)
	var digits := "1234567890"
	for i in digits.length():
		_put(digits[i], Vector2(TEX.x * 0.2 + i * (TEX.x * 0.6 / 9.0), TEX.y * 0.70), 0.0, 118)
	_put_word("EVET", b["evet"], Vector2(TEX.x * 0.17, TEX.y * 0.12), 520.0)
	_put_word("HAYIR", b["hayir"], Vector2(TEX.x * 0.83, TEX.y * 0.12), 520.0)
	_put_word("VEDA", b["veda"], Vector2(TEX.x * 0.5, TEX.y * 0.86), 1100.0)
	_targets["CENTER"] = Vector2(0.5, 0.47)


static func _arc(letters: String, r: float, cy: float, span: float, cx: float) -> void:
	var n := letters.length()
	for i in n:
		var t := (float(i) / float(maxi(n - 1, 1)) - 0.5) * span
		_put(letters[i], Vector2(cx + r * sin(t), cy - r * cos(t)), t, 122)


static func _put(key: String, px: Vector2, ang: float, size: int) -> void:
	_targets[key] = Vector2(px.x / TEX.x, px.y / TEX.y)
	_angles[key] = ang
	_sizes[key] = size
	_labels[key] = key


## Kelime alanları (EVET/HAYIR/VEDA): anahtar sabit kalır, yazı dile göre değişir; genişliğe sığdırılır.
static func _put_word(key: String, text: String, px: Vector2, max_w: float) -> void:
	var size := 120
	var approx_w := text.length() * 92.0
	if approx_w > max_w:
		size = int(120.0 * max_w / approx_w)
	_put(key, px, 0.0, size)
	_labels[key] = text


static func targets() -> Dictionary:
	_build()
	return _targets


static func angle(key: String) -> float:
	_build()
	return float(_angles.get(key, 0.0))


static func size(key: String) -> int:
	_build()
	return int(_sizes.get(key, 120))


static func label(key: String) -> String:
	_build()
	return str(_labels.get(key, key))


static func has(key: String) -> bool:
	_build()
	return _targets.has(key)


static func uv(key: String) -> Vector2:
	_build()
	return _targets.get(key, _targets["CENTER"])
