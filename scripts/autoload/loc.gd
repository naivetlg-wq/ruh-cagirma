extends Node
## DİL SİSTEMİ
## - İlk açılışta telefonun sistem dili otomatik algılanır (tr, en, es, pt, id).
## - Desteklenmeyen dillerde İngilizce açılır.
## - Ayarlardan istenildiği an değiştirilebilir (GameSettings.language).
## - Menü yazıları + harf tahtasının alfabesi (EVET/HAYIR/VEDA karşılıkları) burada.
##   Ruh cevapları, hikâyeler ve sorular SpiritContent içinde dil başınadır.

signal changed

const LANGS := ["tr", "en", "es", "pt", "id"]
const LANG_NAMES := {"tr": "Türkçe", "en": "English", "es": "Español", "pt": "Português (Brasil)", "id": "Bahasa Indonesia"}
const FALLBACK := "en"

var lang := "tr"

# ---------------- HARF TAHTASI ----------------
const BOARD := {
	"tr": {"alfabe": "ABCÇDEFGĞHIİJKLMNOÖPRSŞTUÜVYZ", "evet": "EVET", "hayir": "HAYIR", "veda": "VEDA",
		"isim_harfleri": "AAAEEEİİMMSSRRNNLLKKYYBBDDZZHHTTÇŞÜÖOUGCFP",
		"kendiliginden": ["KAÇ", "BAK", "ARKANDA", "ÖLÜM", "SOĞUK", "GEL", "SUS", "AÇ"]},
	"en": {"alfabe": "ABCDEFGHIJKLMNOPQRSTUVWXYZ", "evet": "YES", "hayir": "NO", "veda": "GOODBYE",
		"isim_harfleri": "AAAEEEIIMMSSRRNNLLKKJJBBDDTTCCHHOOGPWYZ",
		"kendiliginden": ["RUN", "LOOK", "BEHIND", "DEATH", "COLD", "COME", "HUSH", "OPEN"]},
	"es": {"alfabe": "ABCDEFGHIJKLMNÑOPQRSTUVWXYZ", "evet": "SÍ", "hayir": "NO", "veda": "ADIÓS",
		"isim_harfleri": "AAAEEEIIMMSSRRNNLLCCJJDDTTOOGPBVZÑ",
		"kendiliginden": ["CORRE", "MIRA", "DETRAS", "MUERTE", "FRIO", "VEN", "CALLA", "ABRE"]},
	"pt": {"alfabe": "ABCDEFGHIJKLMNOPQRSTUVWXYZ", "evet": "SIM", "hayir": "NÃO", "veda": "ADEUS",
		"isim_harfleri": "AAAEEEIIMMSSRRNNLLCCJJDDTTOOGPBVFL",
		"kendiliginden": ["CORRA", "OLHE", "ATRAS", "MORTE", "FRIO", "VENHA", "SILENCIO", "ABRA"]},
	"id": {"alfabe": "ABCDEFGHIJKLMNOPQRSTUVWXYZ", "evet": "YA", "hayir": "TIDAK", "veda": "SELAMAT TINGGAL",
		"isim_harfleri": "AAAAIIIUUEEDDRRSSNNMMWWYYHHTTKKBBLLPFG",
		"kendiliginden": ["LARI", "LIHAT", "BELAKANG", "MATI", "DINGIN", "DATANG", "DIAM", "BUKA"]},
}

# ---------------- ARAYÜZ METİNLERİ ----------------
const UI := {
	"title": {"tr": "RUH ÇAĞIRMA", "en": "THE SUMMONING", "es": "LA INVOCACIÓN", "pt": "INVOCAÇÃO", "id": "PEMANGGILAN ARWAH"},
	"title_menu": {"tr": "RUH\nÇAĞIRMA", "en": "THE\nSUMMONING", "es": "LA\nINVOCACIÓN", "pt": "INVOCAÇÃO", "id": "PEMANGGILAN\nARWAH"},
	"brand": {"tr": "— THE SUMMONING · DEMO —", "en": "— DEMO —", "es": "— THE SUMMONING · DEMO —", "pt": "— THE SUMMONING · DEMO —", "id": "— THE SUMMONING · DEMO —"},
	"warn": {"tr": "Bu oyun tamamen kurgusaldır.\nEn iyi deneyim için kulaklık takın\nve ışıkları kapatın.",
		"en": "This game is entirely fiction.\nFor the best experience, wear headphones\nand turn off the lights.",
		"es": "Este juego es pura ficción.\nPara una mejor experiencia, usa auriculares\ny apaga las luces.",
		"pt": "Este jogo é pura ficção.\nPara a melhor experiência, use fones de ouvido\ne apague as luzes.",
		"id": "Game ini sepenuhnya fiksi.\nUntuk pengalaman terbaik, pakai headphone\ndan matikan lampu."},
	"intro_1": {"tr": "Eski evin en üst katında,\nkimsenin girmeye cesaret edemediği bir oda var.",
		"en": "On the top floor of the old house\nthere is a room no one dares to enter.",
		"es": "En el último piso de la vieja casa\nhay una habitación donde nadie se atreve a entrar.",
		"pt": "No último andar da casa velha\nexiste um quarto onde ninguém ousa entrar.",
		"id": "Di lantai paling atas rumah tua itu\nada sebuah kamar yang tak seorang pun berani masuki."},
	"intro_2": {"tr": "Masada eski bir tahta...\nTahtanın üstünde ters çevrilmiş bir fincan.",
		"en": "An old board lies on the table...\nand on it, an upturned glass.",
		"es": "Sobre la mesa, un viejo tablero...\ny encima, un vaso boca abajo.",
		"pt": "Sobre a mesa, um tabuleiro antigo...\ne em cima dele, um copo virado.",
		"id": "Di atas meja ada papan tua...\ndan di atasnya, sebuah gelas terbalik."},
	"intro_3": {"tr": "Mumları yakan son kişi\no odadan hiç çıkamadı.",
		"en": "The last person who lit the candles\nnever left that room.",
		"es": "La última persona que encendió las velas\nnunca salió de esa habitación.",
		"pt": "A última pessoa que acendeu as velas\nnunca saiu daquele quarto.",
		"id": "Orang terakhir yang menyalakan lilin\ntak pernah keluar dari kamar itu."},
	"intro_4": {"tr": "Bu gece...\no odadasın.", "en": "Tonight...\nyou are in that room.", "es": "Esta noche...\nestás en esa habitación.",
		"pt": "Esta noite...\nvocê está naquele quarto.", "id": "Malam ini...\nkamu ada di kamar itu."},
	"tap": {"tr": "geçmek için dokun", "en": "tap to skip", "es": "toca para saltar", "pt": "toque para pular", "id": "ketuk untuk lewati"},
	"start": {"tr": "OYUNA BAŞLA", "en": "START GAME", "es": "EMPEZAR", "pt": "COMEÇAR", "id": "MULAI"},
	"sound_on": {"tr": "SES: AÇIK", "en": "SOUND: ON", "es": "SONIDO: SÍ", "pt": "SOM: LIGADO", "id": "SUARA: AKTIF"},
	"sound_off": {"tr": "SES: KAPALI", "en": "SOUND: OFF", "es": "SONIDO: NO", "pt": "SOM: DESLIGADO", "id": "SUARA: MATI"},
	"settings": {"tr": "AYARLAR", "en": "SETTINGS", "es": "AJUSTES", "pt": "CONFIGURAÇÕES", "id": "PENGATURAN"},
	"quit": {"tr": "OYUNDAN ÇIK", "en": "QUIT", "es": "SALIR", "pt": "SAIR", "id": "KELUAR"},
	"version": {"tr": "Demo sürümü 0.3", "en": "Demo version 0.3", "es": "Versión demo 0.3", "pt": "Versão demo 0.3", "id": "Versi demo 0.3"},
	"quit_q": {"tr": "Gerçekten gidiyor musun?\nO burada kalacak...", "en": "Are you really leaving?\nIt will stay here...",
		"es": "¿De verdad te vas?\nÉl se quedará aquí...", "pt": "Você vai mesmo embora?\nEle vai ficar aqui...", "id": "Kamu benar-benar pergi?\nDia akan tetap di sini..."},
	"quit_yes": {"tr": "EVET, ÇIK", "en": "YES, QUIT", "es": "SÍ, SALIR", "pt": "SIM, SAIR", "id": "YA, KELUAR"},
	"quit_no": {"tr": "HAYIR", "en": "NO", "es": "NO", "pt": "NÃO", "id": "TIDAK"},
	"sel_title": {"tr": "KİMİ ÇAĞIRACAKSIN?", "en": "WHO WILL YOU CALL?", "es": "¿A QUIÉN LLAMARÁS?", "pt": "QUEM VOCÊ VAI CHAMAR?", "id": "SIAPA YANG AKAN KAU PANGGIL?"},
	"sel_random": {"tr": "RASTGELE BİRİNİ ÇAĞIR", "en": "CALL A RANDOM SPIRIT", "es": "LLAMAR A UNO AL AZAR", "pt": "CHAMAR UM ALEATÓRIO", "id": "PANGGIL SECARA ACAK"},
	"back": {"tr": "GERİ", "en": "BACK", "es": "VOLVER", "pt": "VOLTAR", "id": "KEMBALI"},
	"locked": {"tr": "KİLİTLİ", "en": "LOCKED", "es": "BLOQUEADO", "pt": "BLOQUEADO", "id": "TERKUNCI"},
	"called_1": {"tr": "1 kez çağrıldı", "en": "Called once", "es": "Invocado 1 vez", "pt": "Chamado 1 vez", "id": "Dipanggil 1 kali"},
	"called_n": {"tr": "%d kez çağrıldı", "en": "Called %d times", "es": "Invocado %d veces", "pt": "Chamado %d vezes", "id": "Dipanggil %d kali"},
	"know_name": {"tr": "Adını biliyorsun: %s", "en": "You know its name: %s", "es": "Conoces su nombre: %s", "pt": "Você sabe o nome: %s", "id": "Kamu tahu namanya: %s"},
	"unlock_req": {"tr": "%d seans tamamlayınca açılır (%d/%d)", "en": "Unlocks after %d séances (%d/%d)", "es": "Se desbloquea tras %d sesiones (%d/%d)",
		"pt": "Desbloqueia após %d sessões (%d/%d)", "id": "Terbuka setelah %d sesi (%d/%d)"},
	"vol_master": {"tr": "Ana Ses", "en": "Master Volume", "es": "Volumen general", "pt": "Volume geral", "id": "Volume Utama"},
	"vol_music": {"tr": "Müzik", "en": "Music", "es": "Música", "pt": "Música", "id": "Musik"},
	"vol_sfx": {"tr": "Efektler", "en": "Effects", "es": "Efectos", "pt": "Efeitos", "id": "Efek"},
	"vol_voice": {"tr": "Ruh Sesi Düzeyi", "en": "Spirit Voice Volume", "es": "Volumen de la voz", "pt": "Volume da voz", "id": "Volume Suara Arwah"},
	"sound_enabled": {"tr": "Ses Açık", "en": "Sound On", "es": "Sonido activado", "pt": "Som ligado", "id": "Suara Aktif"},
	"vibration": {"tr": "Titreşim", "en": "Vibration", "es": "Vibración", "pt": "Vibração", "id": "Getaran"},
	"shake": {"tr": "Ekran Sarsıntısı", "en": "Screen Shake", "es": "Temblor de pantalla", "pt": "Tremor de tela", "id": "Guncangan Layar"},
	"shadows": {"tr": "Gerçekçi Gölgeler", "en": "Realistic Shadows", "es": "Sombras realistas", "pt": "Sombras realistas", "id": "Bayangan Realistis"},
	"lost_voice": {"tr": "KAYIP RUHUN SESİ: %s", "en": "LOST SOUL VOICE: %s", "es": "VOZ DEL ALMA PERDIDA: %s", "pt": "VOZ DA ALMA PERDIDA: %s", "id": "SUARA ARWAH TERSESAT: %s"},
	"v_random": {"tr": "RASTGELE", "en": "RANDOM", "es": "AL AZAR", "pt": "ALEATÓRIA", "id": "ACAK"},
	"v_female": {"tr": "KADIN", "en": "FEMALE", "es": "MUJER", "pt": "MULHER", "id": "PEREMPUAN"},
	"v_male": {"tr": "ERKEK", "en": "MALE", "es": "HOMBRE", "pt": "HOMEM", "id": "LAKI-LAKI"},
	"language": {"tr": "DİL: %s", "en": "LANGUAGE: %s", "es": "IDIOMA: %s", "pt": "IDIOMA: %s", "id": "BAHASA: %s"},
	"reset_mem": {"tr": "RUHLARIN HAFIZASINI SİL", "en": "ERASE SPIRIT MEMORIES", "es": "BORRAR MEMORIA DE ESPÍRITUS", "pt": "APAGAR MEMÓRIA DOS ESPÍRITOS", "id": "HAPUS INGATAN ARWAH"},
	"reset_sure": {"tr": "EMİN MİSİN? TEKRAR BAS", "en": "ARE YOU SURE? TAP AGAIN", "es": "¿SEGURO? TOCA OTRA VEZ", "pt": "TEM CERTEZA? TOQUE DE NOVO", "id": "YAKIN? KETUK LAGI"},
	"reset_done": {"tr": "HAFIZA SİLİNDİ", "en": "MEMORIES ERASED", "es": "MEMORIA BORRADA", "pt": "MEMÓRIA APAGADA", "id": "INGATAN DIHAPUS"},
	"to_menu": {"tr": "ANA MENÜYE DÖN", "en": "BACK TO MAIN MENU", "es": "VOLVER AL MENÚ", "pt": "VOLTAR AO MENU", "id": "KEMBALI KE MENU"},
	"close": {"tr": "KAPAT", "en": "CLOSE", "es": "CERRAR", "pt": "FECHAR", "id": "TUTUP"},
	"listening": {"tr": "Dinliyorum...", "en": "Listening...", "es": "Escuchando...", "pt": "Ouvindo...", "id": "Mendengarkan..."},
	"hint_called": {"tr": "Çağırdığın: %s", "en": "You are calling: %s", "es": "Estás llamando a: %s", "pt": "Você está chamando: %s", "id": "Yang kamu panggil: %s"},
	"hint_touch": {"tr": "Parmağını fincanın üzerine koy\nve ruh gelene kadar basılı tut.", "en": "Place your finger on the glass\nand hold until the spirit arrives.",
		"es": "Pon tu dedo sobre el vaso\ny mantenlo hasta que llegue el espíritu.", "pt": "Coloque o dedo sobre o copo\ne segure até o espírito chegar.",
		"id": "Letakkan jarimu di atas gelas\ndan tahan sampai arwah datang."},
	"hint_hold": {"tr": "Bırakma... Ruhu çağırıyorsun.", "en": "Don't let go... You are calling the spirit.", "es": "No lo sueltes... Estás llamando al espíritu.",
		"pt": "Não solte... Você está chamando o espírito.", "id": "Jangan lepaskan... Kamu sedang memanggil arwah."},
	"hint_ask": {"tr": "Mikrofona dokun ve ruha bir soru sor.", "en": "Tap the microphone and ask the spirit a question.", "es": "Toca el micrófono y hazle una pregunta al espíritu.",
		"pt": "Toque no microfone e faça uma pergunta ao espírito.", "id": "Ketuk mikrofon dan ajukan pertanyaan pada arwah."},
	"hint_bye": {"tr": "Mikrofona dokun. Bitirmek için ruha veda edebilirsin.", "en": "Tap the microphone. You can say goodbye to end the séance.",
		"es": "Toca el micrófono. Puedes despedirte para terminar la sesión.", "pt": "Toque no microfone. Você pode se despedir para encerrar a sessão.",
		"id": "Ketuk mikrofon. Kamu bisa berpamitan untuk mengakhiri sesi."},
	"pick_title": {"tr": "RUHA NE SORMAK İSTERSİN?", "en": "WHAT WILL YOU ASK THE SPIRIT?", "es": "¿QUÉ LE PREGUNTARÁS AL ESPÍRITU?", "pt": "O QUE VOCÊ VAI PERGUNTAR?", "id": "APA YANG INGIN KAU TANYAKAN?"},
	"tab_custom": {"tr": "KENDİ SORUN", "en": "YOUR QUESTION", "es": "TU PREGUNTA", "pt": "SUA PERGUNTA", "id": "PERTANYAANMU"},
	"custom_info": {"tr": "Aklındaki soruyu yaz. Ruh anlarsa cevap verir.", "en": "Type your question. If the spirit understands, it will answer.",
		"es": "Escribe tu pregunta. Si el espíritu la entiende, responderá.", "pt": "Escreva sua pergunta. Se o espírito entender, vai responder.",
		"id": "Tulis pertanyaanmu. Jika arwah mengerti, dia akan menjawab."},
	"custom_ph": {"tr": "Örn: Bu yıl taşınacak mıyım?", "en": "E.g. Will I move this year?", "es": "Ej: ¿Me mudaré este año?", "pt": "Ex: Vou me mudar este ano?", "id": "Contoh: Apakah aku pindah tahun ini?"},
	"ask_btn": {"tr": "SOR", "en": "ASK", "es": "PREGUNTAR", "pt": "PERGUNTAR", "id": "TANYA"},
	"farewell_btn": {"tr": "VEDA ET", "en": "SAY GOODBYE", "es": "DESPEDIRSE", "pt": "DESPEDIR-SE", "id": "PAMIT"},
	"cancel": {"tr": "VAZGEÇ", "en": "CANCEL", "es": "CANCELAR", "pt": "CANCELAR", "id": "BATAL"},
	"askback": {"tr": "Ruh sana soruyor:", "en": "The spirit asks you:", "es": "El espíritu te pregunta:", "pt": "O espírito pergunta:", "id": "Arwah bertanya padamu:"},
	"goodbye_q": {"tr": "Hoşça kal.", "en": "Goodbye.", "es": "Adiós.", "pt": "Adeus.", "id": "Selamat tinggal."},
	"nobody_asked": {"tr": "(kimse bir şey sormadı...)", "en": "(no one asked anything...)", "es": "(nadie preguntó nada...)", "pt": "(ninguém perguntou nada...)", "id": "(tak ada yang bertanya...)"},
	"whisper_behind": {"tr": "...arkandayım...", "en": "...I'm behind you...", "es": "...estoy detrás de ti...", "pt": "...estou atrás de você...", "id": "...aku di belakangmu..."},
	"end_title": {"tr": "DEMO SONU", "en": "END OF DEMO", "es": "FIN DE LA DEMO", "pt": "FIM DA DEMO", "id": "AKHIR DEMO"},
	"end_sub": {"tr": "Bağlantı koptu...\nama o hâlâ burada.", "en": "The connection is broken...\nbut it is still here.", "es": "La conexión se rompió...\npero sigue aquí.",
		"pt": "A conexão se rompeu...\nmas ele ainda está aqui.", "id": "Hubungan terputus...\ntapi dia masih di sini."},
	"end_stats": {"tr": "Çağırdığın ruh: %s\nSorduğun soru: %d\nYaşanan olay: %d", "en": "Spirit called: %s\nQuestions asked: %d\nEvents witnessed: %d",
		"es": "Espíritu invocado: %s\nPreguntas: %d\nSucesos: %d", "pt": "Espírito chamado: %s\nPerguntas: %d\nEventos: %d", "id": "Arwah dipanggil: %s\nPertanyaan: %d\nKejadian: %d"},
	"unlocked": {"tr": "%s UYANDI.\nArtık onu çağırabilirsin...", "en": "%s HAS AWAKENED.\nNow you can call it...", "es": "%s HA DESPERTADO.\nAhora puedes llamarla...",
		"pt": "%s DESPERTOU.\nAgora você pode chamá-la...", "id": "%s TELAH BANGUN.\nKini kamu bisa memanggilnya..."},
	"seances_left": {"tr": "Gizli Varlık için %d seans daha...", "en": "%d more séances to awaken the Hidden One...", "es": "Faltan %d sesiones para la Entidad Oculta...",
		"pt": "Faltam %d sessões para a Entidade Oculta...", "id": "%d sesi lagi untuk Entitas Tersembunyi..."},
	"full_version": {"tr": "Tam sürümde: yeni ruhlar, yeni odalar,\nsesli soru sorma ve daha fazlası.", "en": "Full version: new spirits, new rooms,\nvoice questions and more.",
		"es": "Versión completa: nuevos espíritus, nuevas salas,\npreguntas por voz y más.", "pt": "Versão completa: novos espíritos, novos quartos,\nperguntas por voz e mais.",
		"id": "Versi lengkap: arwah baru, ruangan baru,\npertanyaan suara, dan lainnya."},
	"again": {"tr": "TEKRAR OYNA", "en": "PLAY AGAIN", "es": "JUGAR DE NUEVO", "pt": "JOGAR DE NOVO", "id": "MAIN LAGI"},
	"main_menu": {"tr": "ANA MENÜ", "en": "MAIN MENU", "es": "MENÚ PRINCIPAL", "pt": "MENU PRINCIPAL", "id": "MENU UTAMA"},
}


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	var saved := GameSettings.language
	lang = saved if saved in LANGS else detect_system_language()
	TranslationServer.set_locale(lang)


## Telefonun sistem dilini algılar. Android Endonezce için eski "in" kodunu da verebilir.
static func detect_system_language() -> String:
	var l := OS.get_locale_language().to_lower()
	if l == "in":
		l = "id"
	if l in LANGS:
		return l
	return FALLBACK


func set_language(l: String) -> void:
	if not l in LANGS:
		return
	lang = l
	GameSettings.set_value("language", l)
	TranslationServer.set_locale(l)
	changed.emit()


func next_language() -> void:
	set_language(LANGS[(LANGS.find(lang) + 1) % LANGS.size()])


func t(key: String) -> String:
	var d: Dictionary = UI.get(key, {})
	return str(d.get(lang, d.get("en", key)))


func board() -> Dictionary:
	return BOARD[lang]


## Bir metni bu dilin tahtasındaki harflere uygun hale getirir (aksanları tahtada yoksa siler).
func to_board_letters(word: String) -> String:
	var alfabe: String = BOARD[lang]["alfabe"]
	var out := ""
	for ch in word.to_upper():
		if alfabe.contains(ch) or "0123456789".contains(ch):
			out += ch
			continue
		var base := _strip(ch)
		if alfabe.contains(base):
			out += base
	return out


const _ACCENTS := {"Á": "A", "À": "A", "Â": "A", "Ã": "A", "Ä": "A", "É": "E", "È": "E", "Ê": "E", "Ë": "E",
	"Í": "I", "Ì": "I", "Î": "I", "Ï": "I", "İ": "I", "Ó": "O", "Ò": "O", "Ô": "O", "Õ": "O", "Ö": "O",
	"Ú": "U", "Ù": "U", "Û": "U", "Ü": "U", "Ç": "C", "Ñ": "N", "Ş": "S", "Ğ": "G", "I": "I"}


static func _strip(ch: String) -> String:
	return _ACCENTS.get(ch, ch)


## Yazılan soruyu karşılaştırma için sadeleştirir (küçük harf, aksansız; Türkçe'de ı/i korunur).
func normalize_question(text: String) -> String:
	var t := text.strip_edges()
	if lang == "tr":
		return t.replace("İ", "i").replace("I", "ı").to_lower()
	t = t.to_lower()
	for k in ["á", "à", "â", "ã", "é", "ê", "í", "ó", "ô", "õ", "ú", "ü", "ç", "ñ"]:
		t = t.replace(k, {"á": "a", "à": "a", "â": "a", "ã": "a", "é": "e", "ê": "e", "í": "i", "ó": "o", "ô": "o", "õ": "o", "ú": "u", "ü": "u", "ç": "c", "ñ": "n"}[k])
	t = t.replace("¿", "").replace("¡", "")
	return t
