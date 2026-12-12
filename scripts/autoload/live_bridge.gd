extends Node
## TikTok canlı yayın köprüsü.
## Oyun "--canli" ile başlatılırsa (ya da oyunun yanında canli_mod.txt varsa) canlı yayın
## kontrol programına (ws://127.0.0.1:8765/oyun) bağlanır, hediye olaylarını ve
## yapay zekâ konuşmalarını alır. Telefon sürümünde hiçbir şey yapmaz.

signal mesaj_geldi(veri: Dictionary)
signal baglanti_degisti(bagli: bool)

const ADRES := "ws://127.0.0.1:8765/oyun"

var aktif := false
## Bir seansın süresi (dakika); kontrol programından gelir.
var seans_dakika := 15.0
var bagli := false

var _ws: WebSocketPeer
var _bekleme := 0.0


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	aktif = _canli_mod_mu()
	if not aktif:
		set_process(false)
		return
	Loc.set_language("tr")
	if not OS.has_feature("mobile"):
		_pencereyi_ayarla()
	_baglan()


func _canli_mod_mu() -> bool:
	var args := OS.get_cmdline_args() + OS.get_cmdline_user_args()
	if args.has("--canli") or args.has("canli"):
		return true
	if OS.has_feature("mobile"):
		return false
	var klasor := OS.get_executable_path().get_base_dir()
	return FileAccess.file_exists(klasor.path_join("canli_mod.txt"))


## Dikey 9:16 pencere: ekrana sığan en büyük boy (en çok 1080x1920'nin üçte ikisi).
func _pencereyi_ayarla() -> void:
	DisplayServer.window_set_title("Ruh Çağırma – CANLI")
	var alan := DisplayServer.screen_get_usable_rect()
	var h := mini(1280, alan.size.y - 60)
	var w := int(h * 9.0 / 16.0)
	DisplayServer.window_set_size(Vector2i(w, h))
	DisplayServer.window_set_position(alan.position + Vector2i((alan.size.x - w) / 2, maxi(0, (alan.size.y - h) / 2 - 10)))


func _baglan() -> void:
	_ws = WebSocketPeer.new()
	_ws.inbound_buffer_size = 1 << 20
	var err := _ws.connect_to_url(ADRES)
	if err != OK:
		_bekleme = 2.0


func _process(delta: float) -> void:
	if _ws == null:
		_bekleme -= delta
		if _bekleme <= 0.0:
			_baglan()
		return
	_ws.poll()
	var st := _ws.get_ready_state()
	if st == WebSocketPeer.STATE_OPEN:
		if not bagli:
			bagli = true
			baglanti_degisti.emit(true)
		while _ws.get_available_packet_count() > 0:
			var veri = JSON.parse_string(_ws.get_packet().get_string_from_utf8())
			if veri is Dictionary:
				if veri.has("seans_dakika"):
					seans_dakika = maxf(3.0, float(veri["seans_dakika"]))
				mesaj_geldi.emit(veri)
	elif st == WebSocketPeer.STATE_CLOSED:
		if bagli:
			bagli = false
			baglanti_degisti.emit(false)
		_ws = null
		_bekleme = 2.0


func gonder(veri: Dictionary) -> void:
	if _ws and _ws.get_ready_state() == WebSocketPeer.STATE_OPEN:
		_ws.send_text(JSON.stringify(veri))
