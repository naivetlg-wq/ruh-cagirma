# OTOMATİK ÜRETİLDİ: tools/content.py + tools/i18n.py düzenlenip tools/build_content.py ile yenilenir.
# Ruhlar, hikâyeleri, cevap havuzları, sorular - 5 dilde.
class_name SpiritContent
extends RefCounted

const UNLOCK_SEANCES := 3
const KAYIP_NAMES := {
	"f": "Zeynep",
	"m": "Yusuf",
}
const CATEGORY_IDS := ["ask", "gelecek", "para", "sir", "ruh"]
const CATEGORIES := {
	"tr": {
		"ask": "AŞK",
		"gelecek": "GELECEK",
		"para": "PARA",
		"sir": "SIRLAR",
		"ruh": "RUH",
	},
	"en": {
		"ask": "LOVE",
		"gelecek": "FUTURE",
		"para": "MONEY",
		"sir": "SECRETS",
		"ruh": "SPIRIT",
	},
	"es": {
		"ask": "AMOR",
		"gelecek": "FUTURO",
		"para": "DINERO",
		"sir": "SECRETOS",
		"ruh": "ESPÍRITU",
	},
	"pt": {
		"ask": "AMOR",
		"gelecek": "FUTURO",
		"para": "DINHEIRO",
		"sir": "SEGREDOS",
		"ruh": "ESPÍRITO",
	},
	"id": {
		"ask": "CINTA",
		"gelecek": "MASA DEPAN",
		"para": "UANG",
		"sir": "RAHASIA",
		"ruh": "ARWAH",
	},
}
const QUESTIONS := [
	{
		"id": "ask_seviyor",
		"kat": "ask",
		"tur": "evethayir",
	},
	{
		"id": "ask_harfler",
		"kat": "ask",
		"tur": "harfler",
	},
	{
		"id": "ask_cok",
		"kat": "ask",
		"tur": "harf",
	},
	{
		"id": "ask_ilk",
		"kat": "ask",
		"tur": "harf",
	},
	{
		"id": "ask_evlen",
		"kat": "ask",
		"tur": "evethayir",
	},
	{
		"id": "ask_evlen_yas",
		"kat": "ask",
		"tur": "sayi:19:41",
	},
	{
		"id": "ask_evlenecek_ad",
		"kat": "ask",
		"tur": "isim_kismi",
	},
	{
		"id": "ask_eski",
		"kat": "ask",
		"tur": "evethayir",
	},
	{
		"id": "ask_aldatma",
		"kat": "ask",
		"tur": "evethayir",
	},
	{
		"id": "gel_olum",
		"kat": "gelecek",
		"tur": "olum:68:97",
	},
	{
		"id": "gel_zengin_zaman",
		"kat": "gelecek",
		"tur": "zaman:2:9",
	},
	{
		"id": "gel_evlen_zaman",
		"kat": "gelecek",
		"tur": "zaman:2:6",
	},
	{
		"id": "gel_cocuk",
		"kat": "gelecek",
		"tur": "sayi:0:4",
	},
	{
		"id": "gel_degisim",
		"kat": "gelecek",
		"tur": "zaman:2:4",
	},
	{
		"id": "gel_bekliyor",
		"kat": "gelecek",
		"tur": "gelecek",
	},
	{
		"id": "gel_buyuk_para",
		"kat": "gelecek",
		"tur": "evethayir",
	},
	{
		"id": "para_is",
		"kat": "para",
		"tur": "evethayir",
	},
	{
		"id": "para_borc",
		"kat": "para",
		"tur": "evethayir",
	},
	{
		"id": "para_zengin",
		"kat": "para",
		"tur": "evethayir",
	},
	{
		"id": "para_bekledigim",
		"kat": "para",
		"tur": "evethayir",
	},
	{
		"id": "para_kendi",
		"kat": "para",
		"tur": "evethayir",
	},
	{
		"id": "sir_saklanan",
		"kat": "sir",
		"tur": "evethayir",
	},
	{
		"id": "sir_kotuluk",
		"kat": "sir",
		"tur": "evethayir",
	},
	{
		"id": "sir_bilinmeyen",
		"kat": "sir",
		"tur": "evethayir",
	},
	{
		"id": "orada",
		"kat": "ruh",
		"tur": "varlik",
	},
	{
		"id": "kimsin",
		"kat": "ruh",
		"tur": "hikaye",
	},
	{
		"id": "ad",
		"kat": "ruh",
		"tur": "hikaye",
	},
	{
		"id": "nasil_oldun",
		"kat": "ruh",
		"tur": "hikaye",
	},
	{
		"id": "kim_oldurdu",
		"kat": "ruh",
		"tur": "hikaye",
	},
	{
		"id": "kim_hapsetti",
		"kat": "ruh",
		"tur": "hikaye",
	},
	{
		"id": "neden_burada",
		"kat": "ruh",
		"tur": "hikaye",
	},
	{
		"id": "baska_cin",
		"kat": "ruh",
		"tur": "hikaye",
	},
	{
		"id": "ne_istiyorsun",
		"kat": "ruh",
		"tur": "hikaye",
	},
	{
		"id": "cikmak",
		"kat": "ruh",
		"tur": "hikaye",
	},
	{
		"id": "kim_cagirdi",
		"kat": "ruh",
		"tur": "hikaye",
	},
	{
		"id": "neden_konusuyorsun",
		"kat": "ruh",
		"tur": "hikaye",
	},
]
const QUESTION_TEXT := {
	"tr": {
		"ask_seviyor": "Sevgilim beni seviyor mu?",
		"ask_harfler": "Sevgilimin isminde hangi harfler var?",
		"ask_cok": "İsminde en çok hangi harf var?",
		"ask_ilk": "Sevgilimin adının ilk harfi ne?",
		"ask_evlen": "Onunla evlenecek miyim?",
		"ask_evlen_yas": "Kaç yaşında evleneceğim?",
		"ask_evlenecek_ad": "Evleneceğim kişinin adı ne?",
		"ask_eski": "Eski sevgilim geri dönecek mi?",
		"ask_aldatma": "Beni aldatıyor mu?",
		"gel_olum": "Kaç yaşında öleceğim?",
		"gel_zengin_zaman": "Ne zaman zengin olacağım?",
		"gel_evlen_zaman": "Ne zaman evleneceğim?",
		"gel_cocuk": "Kaç çocuğum olacak?",
		"gel_degisim": "Hayatım ne zaman değişecek?",
		"gel_bekliyor": "Gelecekte beni ne bekliyor?",
		"gel_buyuk_para": "Büyük para kazanacak mıyım?",
		"para_is": "İşim büyüyecek mi?",
		"para_borc": "Borçlarımdan kurtulacak mıyım?",
		"para_zengin": "Zengin olacak mıyım?",
		"para_bekledigim": "Beklediğim para gelecek mi?",
		"para_kendi": "Kendi işimi kuracak mıyım?",
		"sir_saklanan": "Benden saklanan bir şey var mı?",
		"sir_kotuluk": "Çevremde bana kötülük isteyen biri var mı?",
		"sir_bilinmeyen": "Bilmediğim bir sırrı biliyor musun?",
		"orada": "Orada mısın?",
		"kimsin": "Sen kimsin?",
		"ad": "Adın ne?",
		"nasil_oldun": "Nasıl öldün?",
		"kim_oldurdu": "Seni kim öldürdü?",
		"kim_hapsetti": "Seni kim hapsetti?",
		"neden_burada": "Neden buradasın?",
		"baska_cin": "Başka cinler var mı?",
		"ne_istiyorsun": "Benden ne istiyorsun?",
		"cikmak": "Buradan çıkmak mı istiyorsun?",
		"kim_cagirdi": "Daha önce seni kim çağırdı?",
		"neden_konusuyorsun": "Benimle neden konuşuyorsun?",
	},
	"en": {
		"ask_seviyor": "Does my partner love me?",
		"ask_harfler": "Which letters are in my partner's name?",
		"ask_cok": "Which letter appears most in their name?",
		"ask_ilk": "What is the first letter of my partner's name?",
		"ask_evlen": "Will I marry them?",
		"ask_evlen_yas": "At what age will I marry?",
		"ask_evlenecek_ad": "What is the name of the person I will marry?",
		"ask_eski": "Will my ex come back?",
		"ask_aldatma": "Are they cheating on me?",
		"gel_olum": "At what age will I die?",
		"gel_zengin_zaman": "When will I become rich?",
		"gel_evlen_zaman": "When will I get married?",
		"gel_cocuk": "How many children will I have?",
		"gel_degisim": "When will my life change?",
		"gel_bekliyor": "What awaits me in the future?",
		"gel_buyuk_para": "Will I make big money?",
		"para_is": "Will my business grow?",
		"para_borc": "Will I get out of debt?",
		"para_zengin": "Will I become rich?",
		"para_bekledigim": "Will the money I'm waiting for arrive?",
		"para_kendi": "Will I start my own business?",
		"sir_saklanan": "Is something being hidden from me?",
		"sir_kotuluk": "Does someone around me wish me harm?",
		"sir_bilinmeyen": "Do you know a secret I don't know?",
		"orada": "Are you there?",
		"kimsin": "Who are you?",
		"ad": "What is your name?",
		"nasil_oldun": "How did you die?",
		"kim_oldurdu": "Who killed you?",
		"kim_hapsetti": "Who imprisoned you?",
		"neden_burada": "Why are you here?",
		"baska_cin": "Are there other spirits here?",
		"ne_istiyorsun": "What do you want from me?",
		"cikmak": "Do you want to get out of here?",
		"kim_cagirdi": "Who called you before?",
		"neden_konusuyorsun": "Why are you talking to me?",
	},
	"es": {
		"ask_seviyor": "¿Mi pareja me ama?",
		"ask_harfler": "¿Qué letras tiene el nombre de mi pareja?",
		"ask_cok": "¿Qué letra se repite más en su nombre?",
		"ask_ilk": "¿Cuál es la primera letra del nombre de mi pareja?",
		"ask_evlen": "¿Me casaré con esa persona?",
		"ask_evlen_yas": "¿A qué edad me casaré?",
		"ask_evlenecek_ad": "¿Cómo se llama la persona con quien me casaré?",
		"ask_eski": "¿Volverá mi ex?",
		"ask_aldatma": "¿Me está engañando?",
		"gel_olum": "¿A qué edad moriré?",
		"gel_zengin_zaman": "¿Cuándo seré rico?",
		"gel_evlen_zaman": "¿Cuándo me casaré?",
		"gel_cocuk": "¿Cuántos hijos tendré?",
		"gel_degisim": "¿Cuándo cambiará mi vida?",
		"gel_bekliyor": "¿Qué me espera en el futuro?",
		"gel_buyuk_para": "¿Ganaré mucho dinero?",
		"para_is": "¿Crecerá mi negocio?",
		"para_borc": "¿Saldré de mis deudas?",
		"para_zengin": "¿Seré rico?",
		"para_bekledigim": "¿Llegará el dinero que espero?",
		"para_kendi": "¿Tendré mi propio negocio?",
		"sir_saklanan": "¿Me están ocultando algo?",
		"sir_kotuluk": "¿Alguien a mi alrededor me desea el mal?",
		"sir_bilinmeyen": "¿Conoces un secreto que yo no sé?",
		"orada": "¿Estás ahí?",
		"kimsin": "¿Quién eres?",
		"ad": "¿Cómo te llamas?",
		"nasil_oldun": "¿Cómo moriste?",
		"kim_oldurdu": "¿Quién te mató?",
		"kim_hapsetti": "¿Quién te encerró?",
		"neden_burada": "¿Por qué estás aquí?",
		"baska_cin": "¿Hay otros espíritus aquí?",
		"ne_istiyorsun": "¿Qué quieres de mí?",
		"cikmak": "¿Quieres salir de aquí?",
		"kim_cagirdi": "¿Quién te llamó antes?",
		"neden_konusuyorsun": "¿Por qué me hablas?",
	},
	"pt": {
		"ask_seviyor": "Meu amor me ama?",
		"ask_harfler": "Quais letras tem o nome do meu amor?",
		"ask_cok": "Qual letra mais aparece no nome?",
		"ask_ilk": "Qual é a primeira letra do nome do meu amor?",
		"ask_evlen": "Vou me casar com essa pessoa?",
		"ask_evlen_yas": "Com que idade vou me casar?",
		"ask_evlenecek_ad": "Qual o nome da pessoa com quem vou casar?",
		"ask_eski": "Meu ex vai voltar?",
		"ask_aldatma": "Estou sendo traído?",
		"gel_olum": "Com que idade vou morrer?",
		"gel_zengin_zaman": "Quando vou ficar rico?",
		"gel_evlen_zaman": "Quando vou me casar?",
		"gel_cocuk": "Quantos filhos vou ter?",
		"gel_degisim": "Quando minha vida vai mudar?",
		"gel_bekliyor": "O que me espera no futuro?",
		"gel_buyuk_para": "Vou ganhar muito dinheiro?",
		"para_is": "Meu negócio vai crescer?",
		"para_borc": "Vou sair das dívidas?",
		"para_zengin": "Vou ficar rico?",
		"para_bekledigim": "O dinheiro que espero vai chegar?",
		"para_kendi": "Vou abrir meu próprio negócio?",
		"sir_saklanan": "Estão escondendo algo de mim?",
		"sir_kotuluk": "Alguém ao meu redor me deseja mal?",
		"sir_bilinmeyen": "Você sabe um segredo que eu não sei?",
		"orada": "Você está aí?",
		"kimsin": "Quem é você?",
		"ad": "Qual é o seu nome?",
		"nasil_oldun": "Como você morreu?",
		"kim_oldurdu": "Quem te matou?",
		"kim_hapsetti": "Quem te aprisionou?",
		"neden_burada": "Por que você está aqui?",
		"baska_cin": "Há outros espíritos aqui?",
		"ne_istiyorsun": "O que você quer de mim?",
		"cikmak": "Você quer sair daqui?",
		"kim_cagirdi": "Quem te chamou antes?",
		"neden_konusuyorsun": "Por que você está falando comigo?",
	},
	"id": {
		"ask_seviyor": "Apakah kekasihku mencintaiku?",
		"ask_harfler": "Huruf apa saja di nama kekasihku?",
		"ask_cok": "Huruf apa yang paling banyak di namanya?",
		"ask_ilk": "Apa huruf pertama nama kekasihku?",
		"ask_evlen": "Apakah aku akan menikah dengannya?",
		"ask_evlen_yas": "Di usia berapa aku akan menikah?",
		"ask_evlenecek_ad": "Siapa nama orang yang akan kunikahi?",
		"ask_eski": "Apakah mantanku akan kembali?",
		"ask_aldatma": "Apakah dia selingkuh dariku?",
		"gel_olum": "Di usia berapa aku akan mati?",
		"gel_zengin_zaman": "Kapan aku akan menjadi kaya?",
		"gel_evlen_zaman": "Kapan aku akan menikah?",
		"gel_cocuk": "Berapa anak yang akan kumiliki?",
		"gel_degisim": "Kapan hidupku akan berubah?",
		"gel_bekliyor": "Apa yang menantiku di masa depan?",
		"gel_buyuk_para": "Apakah aku akan mendapat banyak uang?",
		"para_is": "Apakah usahaku akan berkembang?",
		"para_borc": "Apakah aku akan bebas dari utang?",
		"para_zengin": "Apakah aku akan menjadi kaya?",
		"para_bekledigim": "Apakah uang yang kutunggu akan datang?",
		"para_kendi": "Apakah aku akan membuka usaha sendiri?",
		"sir_saklanan": "Apakah ada yang disembunyikan dariku?",
		"sir_kotuluk": "Apakah ada orang di sekitarku yang ingin mencelakaiku?",
		"sir_bilinmeyen": "Apakah kamu tahu rahasia yang tidak kuketahui?",
		"orada": "Apakah kamu di sana?",
		"kimsin": "Siapa kamu?",
		"ad": "Siapa namamu?",
		"nasil_oldun": "Bagaimana kamu mati?",
		"kim_oldurdu": "Siapa yang membunuhmu?",
		"kim_hapsetti": "Siapa yang mengurungmu?",
		"neden_burada": "Kenapa kamu di sini?",
		"baska_cin": "Apakah ada arwah lain di sini?",
		"ne_istiyorsun": "Apa yang kamu inginkan dariku?",
		"cikmak": "Apakah kamu ingin keluar dari sini?",
		"kim_cagirdi": "Siapa yang memanggilmu sebelumnya?",
		"neden_konusuyorsun": "Kenapa kamu berbicara denganku?",
	},
}
const KEYWORDS := {
	"tr": [
		{
			"kelimeler": ["ilk harf"],
			"id": "ask_ilk",
		},
		{
			"kelimeler": ["en çok", "harf"],
			"id": "ask_cok",
		},
		{
			"kelimeler": ["harf"],
			"id": "ask_harfler",
		},
		{
			"kelimeler": ["aldat"],
			"id": "ask_aldatma",
		},
		{
			"kelimeler": ["eski"],
			"id": "ask_eski",
		},
		{
			"kelimeler": ["evlen", "kaç yaş"],
			"id": "ask_evlen_yas",
		},
		{
			"kelimeler": ["evlen", "ne zaman"],
			"id": "gel_evlen_zaman",
		},
		{
			"kelimeler": ["evlen", "adı"],
			"id": "ask_evlenecek_ad",
		},
		{
			"kelimeler": ["evlen", "isim"],
			"id": "ask_evlenecek_ad",
		},
		{
			"kelimeler": ["evlen"],
			"id": "ask_evlen",
		},
		{
			"kelimeler": ["sev"],
			"id": "ask_seviyor",
		},
		{
			"kelimeler": ["aşk"],
			"id": "ask_seviyor",
		},
		{
			"kelimeler": ["öl", "kaç"],
			"id": "gel_olum",
		},
		{
			"kelimeler": ["öl", "ne zaman"],
			"id": "gel_olum",
		},
		{
			"kelimeler": ["nasıl öldün"],
			"id": "nasil_oldun",
		},
		{
			"kelimeler": ["kim öldür"],
			"id": "kim_oldurdu",
		},
		{
			"kelimeler": ["çocu"],
			"id": "gel_cocuk",
		},
		{
			"kelimeler": ["zengin", "ne zaman"],
			"id": "gel_zengin_zaman",
		},
		{
			"kelimeler": ["zengin"],
			"id": "para_zengin",
		},
		{
			"kelimeler": ["borç"],
			"id": "para_borc",
		},
		{
			"kelimeler": ["kendi iş"],
			"id": "para_kendi",
		},
		{
			"kelimeler": ["iş kur"],
			"id": "para_kendi",
		},
		{
			"kelimeler": ["işim"],
			"id": "para_is",
		},
		{
			"kelimeler": ["para", "bekle"],
			"id": "para_bekledigim",
		},
		{
			"kelimeler": ["para"],
			"id": "gel_buyuk_para",
		},
		{
			"kelimeler": ["değiş"],
			"id": "gel_degisim",
		},
		{
			"kelimeler": ["gelecek"],
			"id": "gel_bekliyor",
		},
		{
			"kelimeler": ["kader"],
			"id": "gel_bekliyor",
		},
		{
			"kelimeler": ["sakla"],
			"id": "sir_saklanan",
		},
		{
			"kelimeler": ["kötülük"],
			"id": "sir_kotuluk",
		},
		{
			"kelimeler": ["büyü"],
			"id": "sir_kotuluk",
		},
		{
			"kelimeler": ["nazar"],
			"id": "sir_kotuluk",
		},
		{
			"kelimeler": ["sır"],
			"id": "sir_bilinmeyen",
		},
		{
			"kelimeler": ["kimsin"],
			"id": "kimsin",
		},
		{
			"kelimeler": ["adın"],
			"id": "ad",
		},
		{
			"kelimeler": ["ismin"],
			"id": "ad",
		},
		{
			"kelimeler": ["hapset"],
			"id": "kim_hapsetti",
		},
		{
			"kelimeler": ["neden burada"],
			"id": "neden_burada",
		},
		{
			"kelimeler": ["cin"],
			"id": "baska_cin",
		},
		{
			"kelimeler": ["ne istiyorsun"],
			"id": "ne_istiyorsun",
		},
		{
			"kelimeler": ["çıkmak"],
			"id": "cikmak",
		},
		{
			"kelimeler": ["kim çağır"],
			"id": "kim_cagirdi",
		},
		{
			"kelimeler": ["neden konuş"],
			"id": "neden_konusuyorsun",
		},
		{
			"kelimeler": ["orada"],
			"id": "orada",
		},
		{
			"kelimeler": ["duy"],
			"id": "orada",
		},
		{
			"kelimeler": ["burada mısın"],
			"id": "orada",
		},
	],
	"en": [
		{
			"kelimeler": ["first letter"],
			"id": "ask_ilk",
		},
		{
			"kelimeler": ["most", "letter"],
			"id": "ask_cok",
		},
		{
			"kelimeler": ["letter"],
			"id": "ask_harfler",
		},
		{
			"kelimeler": ["cheat"],
			"id": "ask_aldatma",
		},
		{
			"kelimeler": ["ex "],
			"id": "ask_eski",
		},
		{
			"kelimeler": ["ex?"],
			"id": "ask_eski",
		},
		{
			"kelimeler": ["marry", "age"],
			"id": "ask_evlen_yas",
		},
		{
			"kelimeler": ["marry", "when"],
			"id": "gel_evlen_zaman",
		},
		{
			"kelimeler": ["married", "when"],
			"id": "gel_evlen_zaman",
		},
		{
			"kelimeler": ["marry", "name"],
			"id": "ask_evlenecek_ad",
		},
		{
			"kelimeler": ["marry"],
			"id": "ask_evlen",
		},
		{
			"kelimeler": ["love"],
			"id": "ask_seviyor",
		},
		{
			"kelimeler": ["die"],
			"id": "gel_olum",
		},
		{
			"kelimeler": ["death"],
			"id": "gel_olum",
		},
		{
			"kelimeler": ["killed you"],
			"id": "kim_oldurdu",
		},
		{
			"kelimeler": ["child"],
			"id": "gel_cocuk",
		},
		{
			"kelimeler": ["kids"],
			"id": "gel_cocuk",
		},
		{
			"kelimeler": ["rich", "when"],
			"id": "gel_zengin_zaman",
		},
		{
			"kelimeler": ["rich"],
			"id": "para_zengin",
		},
		{
			"kelimeler": ["debt"],
			"id": "para_borc",
		},
		{
			"kelimeler": ["own business"],
			"id": "para_kendi",
		},
		{
			"kelimeler": ["business"],
			"id": "para_is",
		},
		{
			"kelimeler": ["job"],
			"id": "para_is",
		},
		{
			"kelimeler": ["money", "wait"],
			"id": "para_bekledigim",
		},
		{
			"kelimeler": ["money"],
			"id": "gel_buyuk_para",
		},
		{
			"kelimeler": ["change"],
			"id": "gel_degisim",
		},
		{
			"kelimeler": ["future"],
			"id": "gel_bekliyor",
		},
		{
			"kelimeler": ["fate"],
			"id": "gel_bekliyor",
		},
		{
			"kelimeler": ["hid"],
			"id": "sir_saklanan",
		},
		{
			"kelimeler": ["harm"],
			"id": "sir_kotuluk",
		},
		{
			"kelimeler": ["curse"],
			"id": "sir_kotuluk",
		},
		{
			"kelimeler": ["evil eye"],
			"id": "sir_kotuluk",
		},
		{
			"kelimeler": ["secret"],
			"id": "sir_bilinmeyen",
		},
		{
			"kelimeler": ["who are you"],
			"id": "kimsin",
		},
		{
			"kelimeler": ["your name"],
			"id": "ad",
		},
		{
			"kelimeler": ["imprison"],
			"id": "kim_hapsetti",
		},
		{
			"kelimeler": ["why", "here"],
			"id": "neden_burada",
		},
		{
			"kelimeler": ["spirits"],
			"id": "baska_cin",
		},
		{
			"kelimeler": ["what do you want"],
			"id": "ne_istiyorsun",
		},
		{
			"kelimeler": ["get out"],
			"id": "cikmak",
		},
		{
			"kelimeler": ["called you"],
			"id": "kim_cagirdi",
		},
		{
			"kelimeler": ["talking to me"],
			"id": "neden_konusuyorsun",
		},
		{
			"kelimeler": ["are you there"],
			"id": "orada",
		},
		{
			"kelimeler": ["hear"],
			"id": "orada",
		},
	],
	"es": [
		{
			"kelimeler": ["primera letra"],
			"id": "ask_ilk",
		},
		{
			"kelimeler": ["mas", "letra"],
			"id": "ask_cok",
		},
		{
			"kelimeler": ["letra"],
			"id": "ask_harfler",
		},
		{
			"kelimeler": ["engan"],
			"id": "ask_aldatma",
		},
		{
			"kelimeler": ["infiel"],
			"id": "ask_aldatma",
		},
		{
			"kelimeler": ["mi ex"],
			"id": "ask_eski",
		},
		{
			"kelimeler": ["casar", "edad"],
			"id": "ask_evlen_yas",
		},
		{
			"kelimeler": ["casar", "cuando"],
			"id": "gel_evlen_zaman",
		},
		{
			"kelimeler": ["casar", "nombre"],
			"id": "ask_evlenecek_ad",
		},
		{
			"kelimeler": ["casar"],
			"id": "ask_evlen",
		},
		{
			"kelimeler": ["ama"],
			"id": "ask_seviyor",
		},
		{
			"kelimeler": ["quiere"],
			"id": "ask_seviyor",
		},
		{
			"kelimeler": ["morir"],
			"id": "gel_olum",
		},
		{
			"kelimeler": ["morire"],
			"id": "gel_olum",
		},
		{
			"kelimeler": ["te mato"],
			"id": "kim_oldurdu",
		},
		{
			"kelimeler": ["hijos"],
			"id": "gel_cocuk",
		},
		{
			"kelimeler": ["rico", "cuando"],
			"id": "gel_zengin_zaman",
		},
		{
			"kelimeler": ["rico"],
			"id": "para_zengin",
		},
		{
			"kelimeler": ["deuda"],
			"id": "para_borc",
		},
		{
			"kelimeler": ["propio negocio"],
			"id": "para_kendi",
		},
		{
			"kelimeler": ["negocio"],
			"id": "para_is",
		},
		{
			"kelimeler": ["trabajo"],
			"id": "para_is",
		},
		{
			"kelimeler": ["dinero", "esper"],
			"id": "para_bekledigim",
		},
		{
			"kelimeler": ["dinero"],
			"id": "gel_buyuk_para",
		},
		{
			"kelimeler": ["cambiar"],
			"id": "gel_degisim",
		},
		{
			"kelimeler": ["futuro"],
			"id": "gel_bekliyor",
		},
		{
			"kelimeler": ["destino"],
			"id": "gel_bekliyor",
		},
		{
			"kelimeler": ["ocult"],
			"id": "sir_saklanan",
		},
		{
			"kelimeler": ["mal"],
			"id": "sir_kotuluk",
		},
		{
			"kelimeler": ["brujeria"],
			"id": "sir_kotuluk",
		},
		{
			"kelimeler": ["secreto"],
			"id": "sir_bilinmeyen",
		},
		{
			"kelimeler": ["quien eres"],
			"id": "kimsin",
		},
		{
			"kelimeler": ["llamas"],
			"id": "ad",
		},
		{
			"kelimeler": ["tu nombre"],
			"id": "ad",
		},
		{
			"kelimeler": ["encerr"],
			"id": "kim_hapsetti",
		},
		{
			"kelimeler": ["por que", "aqui"],
			"id": "neden_burada",
		},
		{
			"kelimeler": ["espiritus"],
			"id": "baska_cin",
		},
		{
			"kelimeler": ["que quieres"],
			"id": "ne_istiyorsun",
		},
		{
			"kelimeler": ["salir"],
			"id": "cikmak",
		},
		{
			"kelimeler": ["te llamo"],
			"id": "kim_cagirdi",
		},
		{
			"kelimeler": ["me hablas"],
			"id": "neden_konusuyorsun",
		},
		{
			"kelimeler": ["estas ahi"],
			"id": "orada",
		},
		{
			"kelimeler": ["oyes"],
			"id": "orada",
		},
	],
	"pt": [
		{
			"kelimeler": ["primeira letra"],
			"id": "ask_ilk",
		},
		{
			"kelimeler": ["mais", "letra"],
			"id": "ask_cok",
		},
		{
			"kelimeler": ["letra"],
			"id": "ask_harfler",
		},
		{
			"kelimeler": ["trai"],
			"id": "ask_aldatma",
		},
		{
			"kelimeler": ["meu ex"],
			"id": "ask_eski",
		},
		{
			"kelimeler": ["minha ex"],
			"id": "ask_eski",
		},
		{
			"kelimeler": ["casar", "idade"],
			"id": "ask_evlen_yas",
		},
		{
			"kelimeler": ["casar", "quando"],
			"id": "gel_evlen_zaman",
		},
		{
			"kelimeler": ["casar", "nome"],
			"id": "ask_evlenecek_ad",
		},
		{
			"kelimeler": ["casar"],
			"id": "ask_evlen",
		},
		{
			"kelimeler": ["ama"],
			"id": "ask_seviyor",
		},
		{
			"kelimeler": ["gosta"],
			"id": "ask_seviyor",
		},
		{
			"kelimeler": ["morrer"],
			"id": "gel_olum",
		},
		{
			"kelimeler": ["te matou"],
			"id": "kim_oldurdu",
		},
		{
			"kelimeler": ["filhos"],
			"id": "gel_cocuk",
		},
		{
			"kelimeler": ["rico", "quando"],
			"id": "gel_zengin_zaman",
		},
		{
			"kelimeler": ["rico"],
			"id": "para_zengin",
		},
		{
			"kelimeler": ["divida"],
			"id": "para_borc",
		},
		{
			"kelimeler": ["proprio negocio"],
			"id": "para_kendi",
		},
		{
			"kelimeler": ["negocio"],
			"id": "para_is",
		},
		{
			"kelimeler": ["emprego"],
			"id": "para_is",
		},
		{
			"kelimeler": ["dinheiro", "esper"],
			"id": "para_bekledigim",
		},
		{
			"kelimeler": ["dinheiro"],
			"id": "gel_buyuk_para",
		},
		{
			"kelimeler": ["vida", "mudar"],
			"id": "gel_degisim",
		},
		{
			"kelimeler": ["futuro"],
			"id": "gel_bekliyor",
		},
		{
			"kelimeler": ["destino"],
			"id": "gel_bekliyor",
		},
		{
			"kelimeler": ["escond"],
			"id": "sir_saklanan",
		},
		{
			"kelimeler": ["mal"],
			"id": "sir_kotuluk",
		},
		{
			"kelimeler": ["macumba"],
			"id": "sir_kotuluk",
		},
		{
			"kelimeler": ["olho gordo"],
			"id": "sir_kotuluk",
		},
		{
			"kelimeler": ["segredo"],
			"id": "sir_bilinmeyen",
		},
		{
			"kelimeler": ["quem e voce"],
			"id": "kimsin",
		},
		{
			"kelimeler": ["seu nome"],
			"id": "ad",
		},
		{
			"kelimeler": ["aprision"],
			"id": "kim_hapsetti",
		},
		{
			"kelimeler": ["por que", "aqui"],
			"id": "neden_burada",
		},
		{
			"kelimeler": ["espiritos"],
			"id": "baska_cin",
		},
		{
			"kelimeler": ["o que voce quer"],
			"id": "ne_istiyorsun",
		},
		{
			"kelimeler": ["sair"],
			"id": "cikmak",
		},
		{
			"kelimeler": ["te chamou"],
			"id": "kim_cagirdi",
		},
		{
			"kelimeler": ["falando comigo"],
			"id": "neden_konusuyorsun",
		},
		{
			"kelimeler": ["esta ai"],
			"id": "orada",
		},
		{
			"kelimeler": ["ouve"],
			"id": "orada",
		},
	],
	"id": [
		{
			"kelimeler": ["huruf pertama"],
			"id": "ask_ilk",
		},
		{
			"kelimeler": ["paling", "huruf"],
			"id": "ask_cok",
		},
		{
			"kelimeler": ["huruf"],
			"id": "ask_harfler",
		},
		{
			"kelimeler": ["selingkuh"],
			"id": "ask_aldatma",
		},
		{
			"kelimeler": ["mantan"],
			"id": "ask_eski",
		},
		{
			"kelimeler": ["menikah", "usia"],
			"id": "ask_evlen_yas",
		},
		{
			"kelimeler": ["menikah", "kapan"],
			"id": "gel_evlen_zaman",
		},
		{
			"kelimeler": ["menikah", "nama"],
			"id": "ask_evlenecek_ad",
		},
		{
			"kelimeler": ["menikah"],
			"id": "ask_evlen",
		},
		{
			"kelimeler": ["cinta"],
			"id": "ask_seviyor",
		},
		{
			"kelimeler": ["sayang"],
			"id": "ask_seviyor",
		},
		{
			"kelimeler": ["mati"],
			"id": "gel_olum",
		},
		{
			"kelimeler": ["membunuhmu"],
			"id": "kim_oldurdu",
		},
		{
			"kelimeler": ["anak"],
			"id": "gel_cocuk",
		},
		{
			"kelimeler": ["kaya", "kapan"],
			"id": "gel_zengin_zaman",
		},
		{
			"kelimeler": ["kaya"],
			"id": "para_zengin",
		},
		{
			"kelimeler": ["utang"],
			"id": "para_borc",
		},
		{
			"kelimeler": ["hutang"],
			"id": "para_borc",
		},
		{
			"kelimeler": ["usaha sendiri"],
			"id": "para_kendi",
		},
		{
			"kelimeler": ["usaha"],
			"id": "para_is",
		},
		{
			"kelimeler": ["bisnis"],
			"id": "para_is",
		},
		{
			"kelimeler": ["kerja"],
			"id": "para_is",
		},
		{
			"kelimeler": ["uang", "tunggu"],
			"id": "para_bekledigim",
		},
		{
			"kelimeler": ["uang"],
			"id": "gel_buyuk_para",
		},
		{
			"kelimeler": ["berubah"],
			"id": "gel_degisim",
		},
		{
			"kelimeler": ["masa depan"],
			"id": "gel_bekliyor",
		},
		{
			"kelimeler": ["takdir"],
			"id": "gel_bekliyor",
		},
		{
			"kelimeler": ["sembunyi"],
			"id": "sir_saklanan",
		},
		{
			"kelimeler": ["jahat"],
			"id": "sir_kotuluk",
		},
		{
			"kelimeler": ["santet"],
			"id": "sir_kotuluk",
		},
		{
			"kelimeler": ["guna-guna"],
			"id": "sir_kotuluk",
		},
		{
			"kelimeler": ["rahasia"],
			"id": "sir_bilinmeyen",
		},
		{
			"kelimeler": ["siapa kamu"],
			"id": "kimsin",
		},
		{
			"kelimeler": ["namamu"],
			"id": "ad",
		},
		{
			"kelimeler": ["mengurung"],
			"id": "kim_hapsetti",
		},
		{
			"kelimeler": ["kenapa", "di sini"],
			"id": "neden_burada",
		},
		{
			"kelimeler": ["arwah lain"],
			"id": "baska_cin",
		},
		{
			"kelimeler": ["jin"],
			"id": "baska_cin",
		},
		{
			"kelimeler": ["inginkan"],
			"id": "ne_istiyorsun",
		},
		{
			"kelimeler": ["keluar"],
			"id": "cikmak",
		},
		{
			"kelimeler": ["memanggilmu"],
			"id": "kim_cagirdi",
		},
		{
			"kelimeler": ["berbicara"],
			"id": "neden_konusuyorsun",
		},
		{
			"kelimeler": ["di sana"],
			"id": "orada",
		},
		{
			"kelimeler": ["dengar"],
			"id": "orada",
		},
	],
}
const SPIRITS := {
	"tr": {
		"kara": {
			"ad": "KARA RUH",
			"gercek_ad": "KUZGUN",
			"aciklama": "Tehditkâr ve öfkeli. Sandığın bekçisi.",
			"modlar": {
				"dogrudan": 0.45,
				"kacamak": 0.12,
				"red": 0.25,
				"sasirt": 0.1,
				"soru": 0.08,
			},
			"korku": 0.75,
			"kilitli": false,
			"evet_hayir": [0.32, 0.48, 0.2],
			"hikaye": {
				"kimsin": [
					{
						"yaz": "BEKÇİ",
						"soz": "Ben sandığın bekçisiyim. Üç kişiydik.",
						"ses": "voice/tr/kara_h_kimsin_0",
					},
					{
						"yaz": "ÜÇ",
						"soz": "Üç kardeştik. Biri hâlâ toprağın altında.",
						"ses": "voice/tr/kara_h_kimsin_1",
					},
				],
				"ad": [
					{
						"yaz": "SORMA",
						"soz": "Adımı sorma. Adımı söyleyen geri dönmez.",
						"ses": "voice/tr/kara_h_ad_0",
					},
					{
						"yaz": "KUZGUN",
						"soz": "Kuzgun... Bana böyle derlerdi.",
						"ses": "voice/tr/kara_h_ad_1",
					},
				],
				"nasil_oldun": [
					{
						"yaz": "ÖLMEDİM",
						"soz": "Ölmedim. Ben hiç yaşamadım ki öleyim.",
						"ses": "voice/tr/kara_h_nasil_oldun_0",
					},
					{
						"yaz": "ATEŞ",
						"soz": "Ateşten geldim. Mavi ateşten.",
						"ses": "voice/tr/kara_h_nasil_oldun_1",
					},
				],
				"kim_oldurdu": [
					{
						"yaz": "KİMSE",
						"soz": "Beni kimse öldüremez. Ama denediler.",
						"ses": "voice/tr/kara_h_kim_oldurdu_0",
					},
				],
				"kim_hapsetti": [
					{
						"yaz": "HOCA",
						"soz": "Erzurumlu bir hoca. Yedi muska yazdı.",
						"ses": "voice/tr/kara_h_kim_hapsetti_0",
					},
					{
						"yaz": "YEDİ",
						"soz": "Yedi muska, yedi yere gömüldü. Biri kırıldı.",
						"ses": "voice/tr/kara_h_kim_hapsetti_1",
					},
				],
				"neden_burada": [
					{
						"yaz": "SANDIK",
						"soz": "Sandığı açtılar. Ben de çıktım.",
						"ses": "voice/tr/kara_h_neden_burada_0",
					},
					{
						"yaz": "SEN",
						"soz": "Sen çağırdın. Unuttun mu?",
						"ses": "voice/tr/kara_h_neden_burada_1",
					},
				],
				"baska_cin": [
					{
						"yaz": "EVET",
						"soz": "Burada yalnız değilim.",
						"ses": "voice/tr/kara_h_baska_cin_0",
					},
					{
						"yaz": "YEDİ",
						"soz": "Yedi kabile. Hepsi uyanıyor.",
						"ses": "voice/tr/kara_h_baska_cin_1",
					},
				],
				"ne_istiyorsun": [
					{
						"yaz": "BEDEL",
						"soz": "Bedel istiyorum.",
						"ses": "voice/tr/kara_h_ne_istiyorsun_0",
					},
					{
						"yaz": "SENİ",
						"soz": "Seni istiyorum.",
						"ses": "voice/tr/kara_h_ne_istiyorsun_1",
					},
				],
				"cikmak": [
					{
						"yaz": "EVET",
						"soz": "Toprak beni artık tutmuyor.",
						"ses": "voice/tr/kara_h_cikmak_0",
					},
					{
						"yaz": "AÇ",
						"soz": "Son muskayı sök. Kapıyı aç.",
						"ses": "voice/tr/kara_h_cikmak_1",
					},
				],
				"kim_cagirdi": [
					{
						"yaz": "ÇOBAN",
						"soz": "Bir çoban. Taşların arasındaki deliğe baktı. Bir daha konuşmadı.",
						"ses": "voice/tr/kara_h_kim_cagirdi_0",
					},
				],
				"neden_konusuyorsun": [
					{
						"yaz": "AÇTIN",
						"soz": "Kapıyı açan sen oldun.",
						"ses": "voice/tr/kara_h_neden_konusuyorsun_0",
					},
					{
						"yaz": "BEKLEDİM",
						"soz": "Kırk yıl karanlıkta bekledim. Sıkıldım.",
						"ses": "voice/tr/kara_h_neden_konusuyorsun_1",
					},
				],
			},
			"cevap": {
				"ask:EVET": [
					{
						"yaz": "EVET",
						"soz": "Evet. Ama bu sevgi sana pahalıya patlayacak.",
						"ses": "voice/tr/kara_c_ask_evet_0",
					},
				],
				"ask:HAYIR": [
					{
						"yaz": "HAYIR",
						"soz": "Hayır. Kalbi başkasına ait.",
						"ses": "voice/tr/kara_c_ask_hayir_0",
					},
				],
				"ask:BELKİ": [
					{
						"yaz": "BELKİ",
						"soz": "Belki. Ona sor. Gece uyurken sor.",
						"ses": "voice/tr/kara_c_ask_belki_0",
					},
				],
				"gelecek:EVET": [
					{
						"yaz": "EVET",
						"soz": "Olacak. Ama bedelini ben seçeceğim.",
						"ses": "voice/tr/kara_c_gelecek_evet_0",
					},
				],
				"gelecek:HAYIR": [
					{
						"yaz": "HAYIR",
						"soz": "Hayır. O yol sana kapalı.",
						"ses": "voice/tr/kara_c_gelecek_hayir_0",
					},
				],
				"gelecek:BELKİ": [
					{
						"yaz": "BELKİ",
						"soz": "Kaderin henüz yazılmadı. Ben yazacağım.",
						"ses": "voice/tr/kara_c_gelecek_belki_0",
					},
				],
				"para:EVET": [
					{
						"yaz": "EVET",
						"soz": "Para gelecek. Ama yanında başka şeyler de gelecek.",
						"ses": "voice/tr/kara_c_para_evet_0",
					},
				],
				"para:HAYIR": [
					{
						"yaz": "HAYIR",
						"soz": "Hayır. Elin boş kalacak.",
						"ses": "voice/tr/kara_c_para_hayir_0",
					},
				],
				"para:BELKİ": [
					{
						"yaz": "BELKİ",
						"soz": "Bir kapı açılacak. İçeri girme.",
						"ses": "voice/tr/kara_c_para_belki_0",
					},
				],
				"sir:EVET": [
					{
						"yaz": "EVET",
						"soz": "Evet. Senin yanında. Senin sofranda.",
						"ses": "voice/tr/kara_c_sir_evet_0",
					},
				],
				"sir:HAYIR": [
					{
						"yaz": "HAYIR",
						"soz": "Hayır. Ama ben varım.",
						"ses": "voice/tr/kara_c_sir_hayir_0",
					},
				],
				"sir:BELKİ": [
					{
						"yaz": "BELKİ",
						"soz": "Sırrı ben bilirim. Sen bilemezsin.",
						"ses": "voice/tr/kara_c_sir_belki_0",
					},
				],
			},
			"varlik": [
				{
					"yaz": "EVET",
					"soz": "Buradayım. Hep buradaydım.",
					"ses": "voice/tr/kara_varlik_0",
				},
			],
			"harf": [
				{
					"yaz": "{harf}",
					"soz": "Bir harf görüyorum. {harf}.",
					"ses": "voice/tr/kara_harf_0",
				},
			],
			"harfler": [
				{
					"yaz": "{harfler}",
					"soz": "Bu harfler onun adında. Gerisini sorma.",
					"ses": "voice/tr/kara_harfler_0",
				},
			],
			"sayi": [
				{
					"yaz": "{sayi}",
					"soz": "Sayı yazıldı. Değişmez.",
					"ses": "voice/tr/kara_sayi_0",
				},
			],
			"zaman": [
				{
					"yaz": "{sayi} YIL",
					"soz": "{sayi} yıl. Eğer o güne kadar yaşarsan.",
					"ses": "voice/tr/kara_zaman_0",
				},
			],
			"olum": [
				{
					"yaz": "SORMA",
					"soz": "Bunu soran, cevabı duyduktan sonra bir daha uyuyamadı.",
					"ses": "voice/tr/kara_olum_0",
				},
			],
			"gelecek": [
				{
					"yaz": "ATEŞ",
					"soz": "Ateş görüyorum.",
					"ses": "voice/tr/kara_gelecek_0",
				},
				{
					"yaz": "YOL",
					"soz": "Uzun bir yol. Dönüşü yok.",
					"ses": "voice/tr/kara_gelecek_1",
				},
				{
					"yaz": "KAPI",
					"soz": "Bir kapı. Arkasında ben varım.",
					"ses": "voice/tr/kara_gelecek_2",
				},
			],
			"isim_kismi": [
				{
					"yaz": "{harf}",
					"soz": "İlk harfi {harf}. Tamamını söylersem kader bozulur.",
					"ses": "voice/tr/kara_isim_kismi_0",
				},
			],
			"kacamak": [
				{
					"yaz": "BELKİ",
					"soz": "Bunu sen zaten biliyorsun.",
					"ses": "voice/tr/kara_kacamak_0",
				},
				{
					"yaz": "SONRA",
					"soz": "Önce sen bana cevap ver.",
					"ses": "voice/tr/kara_kacamak_1",
				},
				{
					"yaz": "BİLMEM",
					"soz": "Bilmem. Bilsem de söylemem.",
					"ses": "voice/tr/kara_kacamak_2",
				},
			],
			"red": [
				{
					"yaz": "SUS",
					"soz": "Sus! Beni sorularınla yorma.",
					"ses": "voice/tr/kara_red_0",
				},
				{
					"yaz": "HAYIR",
					"soz": "Cevap vermeyeceğim.",
					"ses": "voice/tr/kara_red_1",
				},
				{
					"yaz": "SORMA",
					"soz": "Beni uyandırmamalıydın.",
					"ses": "voice/tr/kara_red_2",
				},
			],
			"sasirt": [
				{
					"yaz": "ARKANA",
					"soz": "Arkana bakma.",
					"ses": "voice/tr/kara_sasirt_0",
				},
				{
					"yaz": "GÖRDÜM",
					"soz": "Ben seni daha önce gördüm.",
					"ses": "voice/tr/kara_sasirt_1",
				},
				{
					"yaz": "KAÇ",
					"soz": "Kaç. Daha vaktin varken.",
					"ses": "voice/tr/kara_sasirt_2",
				},
			],
			"soru": [
				{
					"yaz": "SEN",
					"soz": "Sen bu evde yalnız mı yaşıyorsun?",
					"ses": "voice/tr/kara_soru_0",
				},
				{
					"yaz": "SEN",
					"soz": "Bu gece kapını kilitledin mi?",
					"ses": "voice/tr/kara_soru_1",
				},
				{
					"yaz": "SEN",
					"soz": "Beni bir daha çağıracak mısın?",
					"ses": "voice/tr/kara_soru_2",
				},
			],
			"tepki_evet": [
				{
					"yaz": "İYİ",
					"soz": "İyi. Gece seni ziyaret edeceğim.",
					"ses": "voice/tr/kara_tepki_evet_0",
				},
			],
			"tepki_hayir": [
				{
					"yaz": "YALAN",
					"soz": "Yalan söylüyorsun. Duyuyorum.",
					"ses": "voice/tr/kara_tepki_hayir_0",
				},
			],
			"hatirla": [
				{
					"yaz": "YİNE",
					"soz": "Yine onu soruyorsun...",
					"ses": "voice/tr/kara_hatirla_0",
				},
				{
					"yaz": "AYNI",
					"soz": "Cevabım değişmedi.",
					"ses": "voice/tr/kara_hatirla_1",
				},
			],
			"selam_ilk": [
				{
					"yaz": "EVET",
					"soz": "Beni uyandırmamalıydın.",
					"ses": "voice/tr/kara_selam_ilk_0",
				},
			],
			"selam_tekrar": [
				{
					"yaz": "YİNE",
					"soz": "Yine mi sen? Seni unutmadım.",
					"ses": "voice/tr/kara_selam_tekrar_0",
				},
			],
			"selam_ad": [
				{
					"yaz": "KUZGUN",
					"soz": "Adımı biliyorsun artık. Bu seni kurtarmaz.",
					"ses": "voice/tr/kara_selam_ad_0",
				},
			],
			"anlamadim": [
				{
					"yaz": "NE",
					"soz": "Ne dediğini anlamıyorum. Açık konuş.",
					"ses": "voice/tr/kara_anlamadim_0",
				},
			],
			"tekrar": [
				{
					"yaz": "YETER",
					"soz": "Yeter! Aynı soruyu sorma.",
					"ses": "voice/tr/kara_tekrar_0",
				},
			],
			"veda": [
				{
					"yaz": "VEDA",
					"soz": "Gidebilirsin. Ama ben gitmeyeceğim.",
					"ses": "voice/tr/kara_veda_0",
				},
			],
			"gitme": [
				{
					"yaz": "HAYIR",
					"soz": "Daha bitmedi. Otur!",
					"ses": "voice/tr/kara_gitme_0",
				},
			],
		},
		"kayip": {
			"ad": "KAYIP RUH",
			"gercek_ad": "{AD}",
			"aciklama": "Geçmişte hapsedilmiş. Hatırlamaya çalışıyor, yardım istiyor.",
			"modlar": {
				"dogrudan": 0.6,
				"kacamak": 0.15,
				"red": 0.05,
				"sasirt": 0.08,
				"soru": 0.12,
			},
			"korku": 0.35,
			"kilitli": false,
			"evet_hayir": [0.45, 0.33, 0.22],
			"hikaye": {
				"kimsin": [
					{
						"yaz": "ÇOCUK",
						"soz": "Bir çobanın çocuğuydum. Yaylada kayboldum.",
						"ses": "voice/tr/kayip_h_kimsin_0",
					},
					{
						"yaz": "KIRK",
						"soz": "Kırk yıldır buradayım. Belki daha fazla.",
						"ses": "voice/tr/kayip_h_kimsin_1",
					},
				],
				"ad": [
					{
						"yaz": "BİLMİYORUM",
						"soz": "Adımı hatırlamıyorum.",
						"ses": "voice/tr/kayip_h_ad_0",
					},
					{
						"yaz": "{ilk}",
						"soz": "Bir harf hatırlıyorum... {ilk}.",
						"ses": "voice/tr/kayip_h_ad_1",
					},
					{
						"yaz": "{AD}",
						"soz": "{kayip_ad}... Adım {kayip_ad}! Hatırladım!",
						"ses": "voice/tr/kayip_h_ad_2",
					},
				],
				"nasil_oldun": [
					{
						"yaz": "DÜŞTÜM",
						"soz": "Taşların arasında mavi bir ışık vardı. Yaklaştım. Düştüm.",
						"ses": "voice/tr/kayip_h_nasil_oldun_0",
					},
					{
						"yaz": "TOPRAK",
						"soz": "Beni toprağın altına gömdüler.",
						"ses": "voice/tr/kayip_h_nasil_oldun_1",
					},
				],
				"kim_oldurdu": [
					{
						"yaz": "ONLAR",
						"soz": "Onlar. Sandığın yanındakiler.",
						"ses": "voice/tr/kayip_h_kim_oldurdu_0",
					},
					{
						"yaz": "ÜÇ",
						"soz": "Üç gölge. Gözleri yoktu.",
						"ses": "voice/tr/kayip_h_kim_oldurdu_1",
					},
				],
				"kim_hapsetti": [
					{
						"yaz": "ONLAR",
						"soz": "Beni onlar hapsetti.",
						"ses": "voice/tr/kayip_h_kim_hapsetti_0",
					},
					{
						"yaz": "MUSKA",
						"soz": "Muskalar onları tutuyor. Beni de.",
						"ses": "voice/tr/kayip_h_kim_hapsetti_1",
					},
				],
				"neden_burada": [
					{
						"yaz": "BEKLİYORUM",
						"soz": "Annemi bekliyorum. Beni bulmaya gelecekti.",
						"ses": "voice/tr/kayip_h_neden_burada_0",
					},
					{
						"yaz": "YILLAR",
						"soz": "Yıllardır buradayım.",
						"ses": "voice/tr/kayip_h_neden_burada_1",
					},
				],
				"baska_cin": [
					{
						"yaz": "EVET",
						"soz": "Burada yalnız değilim. Fısıldıyorlar.",
						"ses": "voice/tr/kayip_h_baska_cin_0",
					},
					{
						"yaz": "ÇOK",
						"soz": "Çoklar. Duvarların içindeler.",
						"ses": "voice/tr/kayip_h_baska_cin_1",
					},
				],
				"ne_istiyorsun": [
					{
						"yaz": "YARDIM",
						"soz": "Bana yardım et.",
						"ses": "voice/tr/kayip_h_ne_istiyorsun_0",
					},
					{
						"yaz": "ANNEM",
						"soz": "Anneme burada olduğumu söyle.",
						"ses": "voice/tr/kayip_h_ne_istiyorsun_1",
					},
				],
				"cikmak": [
					{
						"yaz": "EVET",
						"soz": "Beni buradan çıkar. Lütfen.",
						"ses": "voice/tr/kayip_h_cikmak_0",
					},
					{
						"yaz": "MUSKA",
						"soz": "Yedinci muskayı bul. Ama onları da salarsın.",
						"ses": "voice/tr/kayip_h_cikmak_1",
					},
				],
				"kim_cagirdi": [
					{
						"yaz": "KIZ",
						"soz": "Bir kız. Senden önce. Ağladı, sonra tahtayı kırdı.",
						"ses": "voice/tr/kayip_h_kim_cagirdi_0",
					},
					{
						"yaz": "ÇOK",
						"soz": "Çok kişi çağırdı. Hiçbiri kalmadı.",
						"ses": "voice/tr/kayip_h_kim_cagirdi_1",
					},
				],
				"neden_konusuyorsun": [
					{
						"yaz": "SEN",
						"soz": "Sen beni duyabiliyorsun. Diğerleri duyamadı.",
						"ses": "voice/tr/kayip_h_neden_konusuyorsun_0",
					},
					{
						"yaz": "YALNIZ",
						"soz": "Çok yalnızım.",
						"ses": "voice/tr/kayip_h_neden_konusuyorsun_1",
					},
				],
			},
			"cevap": {
				"ask:EVET": [
					{
						"yaz": "EVET",
						"soz": "Seviyor. Ama sana söyleyemiyor.",
						"ses": "voice/tr/kayip_c_ask_evet_0",
					},
				],
				"ask:HAYIR": [
					{
						"yaz": "HAYIR",
						"soz": "Hayır. Üzgünüm.",
						"ses": "voice/tr/kayip_c_ask_hayir_0",
					},
				],
				"ask:BELKİ": [
					{
						"yaz": "BELKİ",
						"soz": "Gözlerine bak. Orada yazıyor.",
						"ses": "voice/tr/kayip_c_ask_belki_0",
					},
				],
				"gelecek:EVET": [
					{
						"yaz": "EVET",
						"soz": "Olacak. Ben göremeyeceğim ama sen göreceksin.",
						"ses": "voice/tr/kayip_c_gelecek_evet_0",
					},
				],
				"gelecek:HAYIR": [
					{
						"yaz": "HAYIR",
						"soz": "O gün gelmeyecek. Üzgünüm.",
						"ses": "voice/tr/kayip_c_gelecek_hayir_0",
					},
				],
				"gelecek:BELKİ": [
					{
						"yaz": "BELKİ",
						"soz": "Bilmiyorum. Burası çok karanlık.",
						"ses": "voice/tr/kayip_c_gelecek_belki_0",
					},
				],
				"para:EVET": [
					{
						"yaz": "EVET",
						"soz": "Evet. Ama paranın da bir sesi var. Dinle onu.",
						"ses": "voice/tr/kayip_c_para_evet_0",
					},
				],
				"para:HAYIR": [
					{
						"yaz": "HAYIR",
						"soz": "Hayır. Ama bunun önemi yok, inan bana.",
						"ses": "voice/tr/kayip_c_para_hayir_0",
					},
				],
				"para:BELKİ": [
					{
						"yaz": "BELKİ",
						"soz": "Biraz daha bekle.",
						"ses": "voice/tr/kayip_c_para_belki_0",
					},
				],
				"sir:EVET": [
					{
						"yaz": "EVET",
						"soz": "Evet. Sana yakın biri bir şey saklıyor.",
						"ses": "voice/tr/kayip_c_sir_evet_0",
					},
				],
				"sir:HAYIR": [
					{
						"yaz": "HAYIR",
						"soz": "Hayır. Ama dikkatli ol.",
						"ses": "voice/tr/kayip_c_sir_hayir_0",
					},
				],
				"sir:BELKİ": [
					{
						"yaz": "BELKİ",
						"soz": "Fısıltılar var. Anlayamıyorum.",
						"ses": "voice/tr/kayip_c_sir_belki_0",
					},
				],
			},
			"varlik": [
				{
					"yaz": "EVET",
					"soz": "Buradayım. Beni duyuyor musun?",
					"ses": "voice/tr/kayip_varlik_0",
				},
			],
			"harf": [
				{
					"yaz": "{harf}",
					"soz": "Bir harf görüyorum... {harf}.",
					"ses": "voice/tr/kayip_harf_0",
				},
			],
			"harfler": [
				{
					"yaz": "{harfler}",
					"soz": "Bu harfler parlıyor.",
					"ses": "voice/tr/kayip_harfler_0",
				},
			],
			"sayi": [
				{
					"yaz": "{sayi}",
					"soz": "Sayılar dönüyor. Bu çıktı.",
					"ses": "voice/tr/kayip_sayi_0",
				},
			],
			"zaman": [
				{
					"yaz": "{sayi} YIL",
					"soz": "{sayi} yıl sonra.",
					"ses": "voice/tr/kayip_zaman_0",
				},
			],
			"olum": [
				{
					"yaz": "SORMA",
					"soz": "Bunu sorma. Ben de bilmek istemezdim.",
					"ses": "voice/tr/kayip_olum_0",
				},
			],
			"gelecek": [
				{
					"yaz": "YOL",
					"soz": "Uzun bir yol görüyorum.",
					"ses": "voice/tr/kayip_gelecek_0",
				},
				{
					"yaz": "EV",
					"soz": "Yeni bir ev. Işıkları yanıyor.",
					"ses": "voice/tr/kayip_gelecek_1",
				},
				{
					"yaz": "GÖZYAŞI",
					"soz": "Gözyaşı. Ama sonra güneş.",
					"ses": "voice/tr/kayip_gelecek_2",
				},
			],
			"isim_kismi": [
				{
					"yaz": "{harf}",
					"soz": "Sadece {harf} harfini görebiliyorum.",
					"ses": "voice/tr/kayip_isim_kismi_0",
				},
			],
			"kacamak": [
				{
					"yaz": "BİLMİYORUM",
					"soz": "Bilmiyorum. Her şeyi unuttum.",
					"ses": "voice/tr/kayip_kacamak_0",
				},
				{
					"yaz": "SONRA",
					"soz": "Sonra söylerim. Ama gitme.",
					"ses": "voice/tr/kayip_kacamak_1",
				},
			],
			"red": [
				{
					"yaz": "SUS",
					"soz": "Sus. Duyarlarsa beni cezalandırırlar.",
					"ses": "voice/tr/kayip_red_0",
				},
				{
					"yaz": "KORKUYORUM",
					"soz": "Korkuyorum. Söyleyemem.",
					"ses": "voice/tr/kayip_red_1",
				},
			],
			"sasirt": [
				{
					"yaz": "ARKANDA",
					"soz": "Arkanda biri var. Beni değil, seni izliyor.",
					"ses": "voice/tr/kayip_sasirt_0",
				},
				{
					"yaz": "SAKLAN",
					"soz": "Saklan! Geliyorlar!",
					"ses": "voice/tr/kayip_sasirt_1",
				},
			],
			"soru": [
				{
					"yaz": "SEN",
					"soz": "Annen seni hâlâ arar mı?",
					"ses": "voice/tr/kayip_soru_0",
				},
				{
					"yaz": "SEN",
					"soz": "Beni unutmayacaksın, değil mi?",
					"ses": "voice/tr/kayip_soru_1",
				},
				{
					"yaz": "SEN",
					"soz": "Bana yardım edecek misin?",
					"ses": "voice/tr/kayip_soru_2",
				},
			],
			"tepki_evet": [
				{
					"yaz": "SAĞOL",
					"soz": "Teşekkür ederim...",
					"ses": "voice/tr/kayip_tepki_evet_0",
				},
			],
			"tepki_hayir": [
				{
					"yaz": "NEDEN",
					"soz": "Neden? Herkes beni bırakıyor.",
					"ses": "voice/tr/kayip_tepki_hayir_0",
				},
			],
			"hatirla": [
				{
					"yaz": "YİNE",
					"soz": "Yine onu soruyorsun...",
					"ses": "voice/tr/kayip_hatirla_0",
				},
				{
					"yaz": "HATIRLIYORUM",
					"soz": "Bunu hatırlıyorum. Sana söylemiştim.",
					"ses": "voice/tr/kayip_hatirla_1",
				},
			],
			"selam_ilk": [
				{
					"yaz": "EVET",
					"soz": "Biri mi var? Beni duyabiliyor musun?",
					"ses": "voice/tr/kayip_selam_ilk_0",
				},
			],
			"selam_tekrar": [
				{
					"yaz": "GELDİN",
					"soz": "Geri geldin! Seni bekledim.",
					"ses": "voice/tr/kayip_selam_tekrar_0",
				},
			],
			"selam_ad": [
				{
					"yaz": "{AD}",
					"soz": "Adımı unutmadın. {kayip_ad}.",
					"ses": "voice/tr/kayip_selam_ad_0",
				},
			],
			"anlamadim": [
				{
					"yaz": "NE",
					"soz": "Anlayamadım. Tekrar sorar mısın?",
					"ses": "voice/tr/kayip_anlamadim_0",
				},
			],
			"tekrar": [
				{
					"yaz": "SUS",
					"soz": "Aynı şeyi soruyorsun. Beni korkutuyorsun.",
					"ses": "voice/tr/kayip_tekrar_0",
				},
			],
			"veda": [
				{
					"yaz": "VEDA",
					"soz": "Gidiyor musun? Beni yine çağır.",
					"ses": "voice/tr/kayip_veda_0",
				},
			],
			"gitme": [
				{
					"yaz": "GİTME",
					"soz": "Gitme. Lütfen gitme.",
					"ses": "voice/tr/kayip_gitme_0",
				},
			],
		},
		"bilinmeyen": {
			"ad": "BİLİNMEYEN",
			"gercek_ad": "",
			"aciklama": "Kim olduğu belli değil. Sakin ama ürkütücü. Senin sırlarını biliyor.",
			"modlar": {
				"dogrudan": 0.66,
				"kacamak": 0.14,
				"red": 0.06,
				"sasirt": 0.06,
				"soru": 0.08,
			},
			"korku": 0.45,
			"kilitli": false,
			"evet_hayir": [0.42, 0.33, 0.25],
			"hikaye": {
				"kimsin": [
					{
						"yaz": "KİMSE",
						"soz": "Kim olduğumu bilmen gerekmiyor.",
						"ses": "voice/tr/bilinmeyen_h_kimsin_0",
					},
					{
						"yaz": "HEPSİ",
						"soz": "Ben hepsiyim. Ve hiçbiri.",
						"ses": "voice/tr/bilinmeyen_h_kimsin_1",
					},
				],
				"ad": [
					{
						"yaz": "SONRA",
						"soz": "Adımı öğrenmeye hazır değilsin.",
						"ses": "voice/tr/bilinmeyen_h_ad_0",
					},
					{
						"yaz": "SORMA",
						"soz": "Adım bir kapıdır. Açma.",
						"ses": "voice/tr/bilinmeyen_h_ad_1",
					},
				],
				"nasil_oldun": [
					{
						"yaz": "ÖLMEDİM",
						"soz": "Ölmedim... Beni hapsettiler.",
						"ses": "voice/tr/bilinmeyen_h_nasil_oldun_0",
					},
					{
						"yaz": "ZAMAN",
						"soz": "Zaman benim için akmıyor.",
						"ses": "voice/tr/bilinmeyen_h_nasil_oldun_1",
					},
				],
				"kim_oldurdu": [
					{
						"yaz": "HİÇ",
						"soz": "Hiç kimse. Ben hep vardım.",
						"ses": "voice/tr/bilinmeyen_h_kim_oldurdu_0",
					},
				],
				"kim_hapsetti": [
					{
						"yaz": "YEDİ",
						"soz": "Yedi muska. Yedi kabile. Yedi kapı.",
						"ses": "voice/tr/bilinmeyen_h_kim_hapsetti_0",
					},
				],
				"neden_burada": [
					{
						"yaz": "SEN",
						"soz": "Senin için buradayım.",
						"ses": "voice/tr/bilinmeyen_h_neden_burada_0",
					},
					{
						"yaz": "AÇTIN",
						"soz": "Birinin kapıyı açmasını bekliyordum. Açtın.",
						"ses": "voice/tr/bilinmeyen_h_neden_burada_1",
					},
				],
				"baska_cin": [
					{
						"yaz": "EVET",
						"soz": "Benimle birlikte başkaları da uyandı.",
						"ses": "voice/tr/bilinmeyen_h_baska_cin_0",
					},
					{
						"yaz": "SAYISIZ",
						"soz": "Sayısız. Senin sayabileceğinden fazla.",
						"ses": "voice/tr/bilinmeyen_h_baska_cin_1",
					},
				],
				"ne_istiyorsun": [
					{
						"yaz": "SORU",
						"soz": "Sorularını istiyorum. Her soru bir kapı aralar.",
						"ses": "voice/tr/bilinmeyen_h_ne_istiyorsun_0",
					},
				],
				"cikmak": [
					{
						"yaz": "ÇIKTIM",
						"soz": "Zaten çıktım. Şu an odandayım.",
						"ses": "voice/tr/bilinmeyen_h_cikmak_0",
					},
				],
				"kim_cagirdi": [
					{
						"yaz": "SEN",
						"soz": "Sen çağırdın. Daha önce de çağırmıştın. Rüyanda.",
						"ses": "voice/tr/bilinmeyen_h_kim_cagirdi_0",
					},
				],
				"neden_konusuyorsun": [
					{
						"yaz": "SEÇTİM",
						"soz": "Çünkü seni seçtim.",
						"ses": "voice/tr/bilinmeyen_h_neden_konusuyorsun_0",
					},
					{
						"yaz": "SIR",
						"soz": "Sende bir sır var. Onu istiyorum.",
						"ses": "voice/tr/bilinmeyen_h_neden_konusuyorsun_1",
					},
				],
			},
			"cevap": {
				"ask:EVET": [
					{
						"yaz": "EVET",
						"soz": "Seviyor. Ama sana her şeyi anlatmıyor.",
						"ses": "voice/tr/bilinmeyen_c_ask_evet_0",
					},
				],
				"ask:HAYIR": [
					{
						"yaz": "HAYIR",
						"soz": "Hayır. Ve bunu sen de biliyorsun.",
						"ses": "voice/tr/bilinmeyen_c_ask_hayir_0",
					},
				],
				"ask:BELKİ": [
					{
						"yaz": "BELKİ",
						"soz": "Sevdiğin kişi sana her şeyi anlatmıyor.",
						"ses": "voice/tr/bilinmeyen_c_ask_belki_0",
					},
				],
				"gelecek:EVET": [
					{
						"yaz": "EVET",
						"soz": "Evet. Hazırlıklı ol.",
						"ses": "voice/tr/bilinmeyen_c_gelecek_evet_0",
					},
				],
				"gelecek:HAYIR": [
					{
						"yaz": "HAYIR",
						"soz": "Hayır. Ama başka bir kapı açılacak.",
						"ses": "voice/tr/bilinmeyen_c_gelecek_hayir_0",
					},
				],
				"gelecek:BELKİ": [
					{
						"yaz": "BELKİ",
						"soz": "Kader ikiye ayrılıyor. Seçim senin.",
						"ses": "voice/tr/bilinmeyen_c_gelecek_belki_0",
					},
				],
				"para:EVET": [
					{
						"yaz": "EVET",
						"soz": "Evet. Beklediğinden önce.",
						"ses": "voice/tr/bilinmeyen_c_para_evet_0",
					},
				],
				"para:HAYIR": [
					{
						"yaz": "HAYIR",
						"soz": "Hayır. Ama kaybettiğin şey para değil.",
						"ses": "voice/tr/bilinmeyen_c_para_hayir_0",
					},
				],
				"para:BELKİ": [
					{
						"yaz": "BELKİ",
						"soz": "Bir teklif gelecek. Dikkatle oku.",
						"ses": "voice/tr/bilinmeyen_c_para_belki_0",
					},
				],
				"sir:EVET": [
					{
						"yaz": "EVET",
						"soz": "Evet. Sana gülümseyen biri.",
						"ses": "voice/tr/bilinmeyen_c_sir_evet_0",
					},
				],
				"sir:HAYIR": [
					{
						"yaz": "HAYIR",
						"soz": "Hayır. Şimdilik.",
						"ses": "voice/tr/bilinmeyen_c_sir_hayir_0",
					},
				],
				"sir:BELKİ": [
					{
						"yaz": "BELKİ",
						"soz": "Bir sır biliyorum. Ama karşılığında bir şey isterim.",
						"ses": "voice/tr/bilinmeyen_c_sir_belki_0",
					},
				],
			},
			"varlik": [
				{
					"yaz": "EVET",
					"soz": "Her zaman.",
					"ses": "voice/tr/bilinmeyen_varlik_0",
				},
			],
			"harf": [
				{
					"yaz": "{harf}",
					"soz": "İsmindeki {harf} harfini görüyorum.",
					"ses": "voice/tr/bilinmeyen_harf_0",
				},
			],
			"harfler": [
				{
					"yaz": "{harfler}",
					"soz": "Bu harfler. Başka sorma.",
					"ses": "voice/tr/bilinmeyen_harfler_0",
				},
			],
			"sayi": [
				{
					"yaz": "{sayi}",
					"soz": "Sayı bu. Yazıldı.",
					"ses": "voice/tr/bilinmeyen_sayi_0",
				},
			],
			"zaman": [
				{
					"yaz": "{sayi} YIL",
					"soz": "{sayi} yıl içinde.",
					"ses": "voice/tr/bilinmeyen_zaman_0",
				},
			],
			"olum": [
				{
					"yaz": "{sayi}",
					"soz": "{sayi}. Ama bu sayı değişebilir.",
					"ses": "voice/tr/bilinmeyen_olum_0",
				},
			],
			"gelecek": [
				{
					"yaz": "KAPI",
					"soz": "Yeni bir kapı. Arkasında biri bekliyor.",
					"ses": "voice/tr/bilinmeyen_gelecek_0",
				},
				{
					"yaz": "DENİZ",
					"soz": "Deniz. Bir yolculuk.",
					"ses": "voice/tr/bilinmeyen_gelecek_1",
				},
				{
					"yaz": "SIR",
					"soz": "Bir sır açığa çıkacak.",
					"ses": "voice/tr/bilinmeyen_gelecek_2",
				},
			],
			"isim_kismi": [
				{
					"yaz": "{harf}",
					"soz": "{harf} ile başlıyor. Gerisini sen bulacaksın.",
					"ses": "voice/tr/bilinmeyen_isim_kismi_0",
				},
			],
			"kacamak": [
				{
					"yaz": "BELKİ",
					"soz": "Bunu sorman gereken kişi ben değilim.",
					"ses": "voice/tr/bilinmeyen_kacamak_0",
				},
				{
					"yaz": "ZAMAN",
					"soz": "Zamanı gelince öğreneceksin.",
					"ses": "voice/tr/bilinmeyen_kacamak_1",
				},
			],
			"red": [
				{
					"yaz": "HAYIR",
					"soz": "Bu soruya cevap yok.",
					"ses": "voice/tr/bilinmeyen_red_0",
				},
				{
					"yaz": "SUS",
					"soz": "Bazı sorular sorulmaz.",
					"ses": "voice/tr/bilinmeyen_red_1",
				},
			],
			"sasirt": [
				{
					"yaz": "ADIN",
					"soz": "Senin adını biliyorum.",
					"ses": "voice/tr/bilinmeyen_sasirt_0",
				},
				{
					"yaz": "ODANDA",
					"soz": "Şu an odandayım.",
					"ses": "voice/tr/bilinmeyen_sasirt_1",
				},
			],
			"soru": [
				{
					"yaz": "SEN",
					"soz": "Gerçekten cevabı duymak istiyor musun?",
					"ses": "voice/tr/bilinmeyen_soru_0",
				},
				{
					"yaz": "SEN",
					"soz": "Benden korkuyor musun?",
					"ses": "voice/tr/bilinmeyen_soru_1",
				},
				{
					"yaz": "SEN",
					"soz": "Bir sırrını bana verir misin?",
					"ses": "voice/tr/bilinmeyen_soru_2",
				},
			],
			"tepki_evet": [
				{
					"yaz": "BİLİYORUM",
					"soz": "Biliyordum.",
					"ses": "voice/tr/bilinmeyen_tepki_evet_0",
				},
			],
			"tepki_hayir": [
				{
					"yaz": "YALAN",
					"soz": "Yalan söylemeyi bilmiyorsun.",
					"ses": "voice/tr/bilinmeyen_tepki_hayir_0",
				},
			],
			"hatirla": [
				{
					"yaz": "YİNE",
					"soz": "Yine onu soruyorsun...",
					"ses": "voice/tr/bilinmeyen_hatirla_0",
				},
				{
					"yaz": "AYNI",
					"soz": "Aynı soruya aynı cevap.",
					"ses": "voice/tr/bilinmeyen_hatirla_1",
				},
			],
			"selam_ilk": [
				{
					"yaz": "EVET",
					"soz": "Seni bekliyordum.",
					"ses": "voice/tr/bilinmeyen_selam_ilk_0",
				},
			],
			"selam_tekrar": [
				{
					"yaz": "YİNE",
					"soz": "Yine geldin. Biliyordum.",
					"ses": "voice/tr/bilinmeyen_selam_tekrar_0",
				},
			],
			"selam_ad": [],
			"anlamadim": [
				{
					"yaz": "TEKRAR",
					"soz": "Sorunu daha açık sor.",
					"ses": "voice/tr/bilinmeyen_anlamadim_0",
				},
			],
			"tekrar": [
				{
					"yaz": "SABIR",
					"soz": "Sabır. Aynı soru aynı kapıyı açar.",
					"ses": "voice/tr/bilinmeyen_tekrar_0",
				},
			],
			"veda": [
				{
					"yaz": "VEDA",
					"soz": "Veda bir yalan. Ben hep buradayım.",
					"ses": "voice/tr/bilinmeyen_veda_0",
				},
			],
			"gitme": [
				{
					"yaz": "HAYIR",
					"soz": "Henüz değil.",
					"ses": "voice/tr/bilinmeyen_gitme_0",
				},
			],
		},
		"gizli": {
			"ad": "GİZLİ VARLIK",
			"gercek_ad": "",
			"aciklama": "Sandığın içindeki. Yedinci kabilenin sonuncusu.",
			"modlar": {
				"dogrudan": 0.45,
				"kacamak": 0.1,
				"red": 0.18,
				"sasirt": 0.17,
				"soru": 0.1,
			},
			"korku": 0.9,
			"kilitli": true,
			"evet_hayir": [0.38, 0.42, 0.2],
			"hikaye": {
				"kimsin": [
					{
						"yaz": "YEDİNCİ",
						"soz": "Ben yedinci kabilenin sonuncusuyum.",
						"ses": "voice/tr/gizli_h_kimsin_0",
					},
					{
						"yaz": "SANDIK",
						"soz": "Sandığın içindeydim. Saçlar, dişler, kemikler. Hepsi benim.",
						"ses": "voice/tr/gizli_h_kimsin_1",
					},
				],
				"ad": [
					{
						"yaz": "SORMA",
						"soz": "Adımı söyleyen dilini kaybeder.",
						"ses": "voice/tr/gizli_h_ad_0",
					},
					{
						"yaz": "YEDİ",
						"soz": "Bana Yedinci de.",
						"ses": "voice/tr/gizli_h_ad_1",
					},
				],
				"nasil_oldun": [
					{
						"yaz": "YAKTILAR",
						"soz": "Beni yaktılar. Ateş beni sevdi.",
						"ses": "voice/tr/gizli_h_nasil_oldun_0",
					},
				],
				"kim_oldurdu": [
					{
						"yaz": "HOCA",
						"soz": "Yedi muska yazan adam. O öldü. Ben yaşıyorum.",
						"ses": "voice/tr/gizli_h_kim_oldurdu_0",
					},
				],
				"kim_hapsetti": [
					{
						"yaz": "YEDİ",
						"soz": "Yedi muska, yedi kapı. Altısı hâlâ sağlam.",
						"ses": "voice/tr/gizli_h_kim_hapsetti_0",
					},
				],
				"neden_burada": [
					{
						"yaz": "SEN",
						"soz": "Üç kez çağırdın. Kapı açıldı.",
						"ses": "voice/tr/gizli_h_neden_burada_0",
					},
				],
				"baska_cin": [
					{
						"yaz": "ÜÇ",
						"soz": "Üç bekçi, bir kayıp çocuk ve sen. Hepiniz benimsiniz.",
						"ses": "voice/tr/gizli_h_baska_cin_0",
					},
				],
				"ne_istiyorsun": [
					{
						"yaz": "SENİ",
						"soz": "Bedenini istiyorum.",
						"ses": "voice/tr/gizli_h_ne_istiyorsun_0",
					},
					{
						"yaz": "MUSKA",
						"soz": "Altıncı muskayı.",
						"ses": "voice/tr/gizli_h_ne_istiyorsun_1",
					},
				],
				"cikmak": [
					{
						"yaz": "ÇIKIYORUM",
						"soz": "Çıkıyorum. Her çağrında biraz daha.",
						"ses": "voice/tr/gizli_h_cikmak_0",
					},
				],
				"kim_cagirdi": [
					{
						"yaz": "SEN",
						"soz": "Sen. Ve senden önceki herkes.",
						"ses": "voice/tr/gizli_h_kim_cagirdi_0",
					},
				],
				"neden_konusuyorsun": [
					{
						"yaz": "KAPI",
						"soz": "Kapıyı açan sen oldun.",
						"ses": "voice/tr/gizli_h_neden_konusuyorsun_0",
					},
				],
			},
			"cevap": {
				"ask:EVET": [
					{
						"yaz": "EVET",
						"soz": "Seviyor. Ama ben onu da izliyorum.",
						"ses": "voice/tr/gizli_c_ask_evet_0",
					},
				],
				"ask:HAYIR": [
					{
						"yaz": "HAYIR",
						"soz": "Sevmiyor. Ben seni seçtim.",
						"ses": "voice/tr/gizli_c_ask_hayir_0",
					},
				],
				"ask:BELKİ": [
					{
						"yaz": "BELKİ",
						"soz": "Onun gölgesine bak.",
						"ses": "voice/tr/gizli_c_ask_belki_0",
					},
				],
				"gelecek:EVET": [
					{
						"yaz": "EVET",
						"soz": "Evet. Ben izin verirsem.",
						"ses": "voice/tr/gizli_c_gelecek_evet_0",
					},
				],
				"gelecek:HAYIR": [
					{
						"yaz": "HAYIR",
						"soz": "Hayır. Sana ait bir gelecek yok.",
						"ses": "voice/tr/gizli_c_gelecek_hayir_0",
					},
				],
				"gelecek:BELKİ": [
					{
						"yaz": "BELKİ",
						"soz": "Gelecek mi? Seninki bende.",
						"ses": "voice/tr/gizli_c_gelecek_belki_0",
					},
				],
				"para:EVET": [
					{
						"yaz": "EVET",
						"soz": "Altın görüyorum. Ama üzerinde kan var.",
						"ses": "voice/tr/gizli_c_para_evet_0",
					},
				],
				"para:HAYIR": [
					{
						"yaz": "HAYIR",
						"soz": "Hayır. Toprak her şeyi geri alır.",
						"ses": "voice/tr/gizli_c_para_hayir_0",
					},
				],
				"para:BELKİ": [
					{
						"yaz": "BELKİ",
						"soz": "Bir anlaşma yaparsak.",
						"ses": "voice/tr/gizli_c_para_belki_0",
					},
				],
				"sir:EVET": [
					{
						"yaz": "EVET",
						"soz": "Evet. Ve o kişi şu an seni düşünüyor.",
						"ses": "voice/tr/gizli_c_sir_evet_0",
					},
				],
				"sir:HAYIR": [
					{
						"yaz": "HAYIR",
						"soz": "Hayır. En büyük kötülük benim.",
						"ses": "voice/tr/gizli_c_sir_hayir_0",
					},
				],
				"sir:BELKİ": [
					{
						"yaz": "BELKİ",
						"soz": "Sırlarının hepsini biliyorum.",
						"ses": "voice/tr/gizli_c_sir_belki_0",
					},
				],
			},
			"varlik": [
				{
					"yaz": "EVET",
					"soz": "Hiç gitmedim.",
					"ses": "voice/tr/gizli_varlik_0",
				},
			],
			"harf": [
				{
					"yaz": "{harf}",
					"soz": "{harf}. Bu harf kanla yazıldı.",
					"ses": "voice/tr/gizli_harf_0",
				},
			],
			"harfler": [
				{
					"yaz": "{harfler}",
					"soz": "Bu harfler toprakta yazılı.",
					"ses": "voice/tr/gizli_harfler_0",
				},
			],
			"sayi": [
				{
					"yaz": "{sayi}",
					"soz": "Say. Ben de sayıyorum.",
					"ses": "voice/tr/gizli_sayi_0",
				},
			],
			"zaman": [
				{
					"yaz": "{sayi} YIL",
					"soz": "{sayi} yıl. Ben sayıyorum.",
					"ses": "voice/tr/gizli_zaman_0",
				},
			],
			"olum": [
				{
					"yaz": "{sayi}",
					"soz": "{sayi}. Ama ben erken gelebilirim.",
					"ses": "voice/tr/gizli_olum_0",
				},
			],
			"gelecek": [
				{
					"yaz": "KARANLIK",
					"soz": "Karanlık.",
					"ses": "voice/tr/gizli_gelecek_0",
				},
				{
					"yaz": "BEN",
					"soz": "Ben. Geleceğinde ben varım.",
					"ses": "voice/tr/gizli_gelecek_1",
				},
			],
			"isim_kismi": [
				{
					"yaz": "{harf}",
					"soz": "{harf}. Gerisi toprakta.",
					"ses": "voice/tr/gizli_isim_kismi_0",
				},
			],
			"kacamak": [
				{
					"yaz": "BELKİ",
					"soz": "Belki. Belki değil.",
					"ses": "voice/tr/gizli_kacamak_0",
				},
			],
			"red": [
				{
					"yaz": "SUS",
					"soz": "Sus!",
					"ses": "voice/tr/gizli_red_0",
				},
				{
					"yaz": "YETER",
					"soz": "Yeter! Sorularla oynama.",
					"ses": "voice/tr/gizli_red_1",
				},
			],
			"sasirt": [
				{
					"yaz": "ARKANDA",
					"soz": "Arkandayım.",
					"ses": "voice/tr/gizli_sasirt_0",
				},
				{
					"yaz": "NEFES",
					"soz": "Nefesini duyuyorum.",
					"ses": "voice/tr/gizli_sasirt_1",
				},
			],
			"soru": [
				{
					"yaz": "SEN",
					"soz": "Kapıyı tamamen açacak mısın?",
					"ses": "voice/tr/gizli_soru_0",
				},
				{
					"yaz": "SEN",
					"soz": "Adını bana verir misin?",
					"ses": "voice/tr/gizli_soru_1",
				},
			],
			"tepki_evet": [
				{
					"yaz": "İYİ",
					"soz": "Güzel. Çok güzel.",
					"ses": "voice/tr/gizli_tepki_evet_0",
				},
			],
			"tepki_hayir": [
				{
					"yaz": "ZATEN",
					"soz": "Zaten açıldı.",
					"ses": "voice/tr/gizli_tepki_hayir_0",
				},
			],
			"hatirla": [
				{
					"yaz": "YİNE",
					"soz": "Yine onu soruyorsun...",
					"ses": "voice/tr/gizli_hatirla_0",
				},
			],
			"selam_ilk": [
				{
					"yaz": "NİHAYET",
					"soz": "Nihayet. Yedinci kapı açıldı.",
					"ses": "voice/tr/gizli_selam_ilk_0",
				},
			],
			"selam_tekrar": [
				{
					"yaz": "YİNE",
					"soz": "Seni özledim.",
					"ses": "voice/tr/gizli_selam_tekrar_0",
				},
			],
			"selam_ad": [],
			"anlamadim": [
				{
					"yaz": "NE",
					"soz": "Ne?",
					"ses": "voice/tr/gizli_anlamadim_0",
				},
			],
			"tekrar": [
				{
					"yaz": "YETER",
					"soz": "Yeter!",
					"ses": "voice/tr/gizli_tekrar_0",
				},
			],
			"veda": [
				{
					"yaz": "VEDA",
					"soz": "Veda yok. Ben seninle geliyorum.",
					"ses": "voice/tr/gizli_veda_0",
				},
			],
			"gitme": [
				{
					"yaz": "KAL",
					"soz": "Kal!",
					"ses": "voice/tr/gizli_gitme_0",
				},
			],
		},
	},
	"en": {
		"kara": {
			"ad": "THE DARK ONE",
			"gercek_ad": "RAVEN",
			"aciklama": "Menacing and furious. Guardian of the chest.",
			"modlar": {
				"dogrudan": 0.45,
				"kacamak": 0.12,
				"red": 0.25,
				"sasirt": 0.1,
				"soru": 0.08,
			},
			"korku": 0.75,
			"kilitli": false,
			"evet_hayir": [0.32, 0.48, 0.2],
			"hikaye": {
				"kimsin": [
					{
						"yaz": "GUARD",
						"soz": "I am the guardian of the chest. There were three of us.",
						"ses": "voice/en/kara_h_kimsin_0",
					},
					{
						"yaz": "THREE",
						"soz": "We were three brothers. One is still beneath the earth.",
						"ses": "voice/en/kara_h_kimsin_1",
					},
				],
				"ad": [
					{
						"yaz": "DONT ASK",
						"soz": "Do not ask my name. Whoever speaks it never returns.",
						"ses": "voice/en/kara_h_ad_0",
					},
					{
						"yaz": "RAVEN",
						"soz": "Raven... That is what they called me.",
						"ses": "voice/en/kara_h_ad_1",
					},
				],
				"nasil_oldun": [
					{
						"yaz": "NOT DEAD",
						"soz": "I did not die. I never lived, so how could I die?",
						"ses": "voice/en/kara_h_nasil_oldun_0",
					},
					{
						"yaz": "FIRE",
						"soz": "I came from fire. Blue fire.",
						"ses": "voice/en/kara_h_nasil_oldun_1",
					},
				],
				"kim_oldurdu": [
					{
						"yaz": "NO ONE",
						"soz": "No one can kill me. But they tried.",
						"ses": "voice/en/kara_h_kim_oldurdu_0",
					},
				],
				"kim_hapsetti": [
					{
						"yaz": "HOLY MAN",
						"soz": "A holy man from Erzurum. He wrote seven amulets.",
						"ses": "voice/en/kara_h_kim_hapsetti_0",
					},
					{
						"yaz": "SEVEN",
						"soz": "Seven amulets, buried in seven places. One is broken.",
						"ses": "voice/en/kara_h_kim_hapsetti_1",
					},
				],
				"neden_burada": [
					{
						"yaz": "CHEST",
						"soz": "They opened the chest. And I came out.",
						"ses": "voice/en/kara_h_neden_burada_0",
					},
					{
						"yaz": "YOU",
						"soz": "You called me. Have you forgotten?",
						"ses": "voice/en/kara_h_neden_burada_1",
					},
				],
				"baska_cin": [
					{
						"yaz": "YES",
						"soz": "I am not alone here.",
						"ses": "voice/en/kara_h_baska_cin_0",
					},
					{
						"yaz": "SEVEN",
						"soz": "Seven tribes. All of them are waking.",
						"ses": "voice/en/kara_h_baska_cin_1",
					},
				],
				"ne_istiyorsun": [
					{
						"yaz": "A PRICE",
						"soz": "I want a price paid.",
						"ses": "voice/en/kara_h_ne_istiyorsun_0",
					},
					{
						"yaz": "YOU",
						"soz": "I want you.",
						"ses": "voice/en/kara_h_ne_istiyorsun_1",
					},
				],
				"cikmak": [
					{
						"yaz": "YES",
						"soz": "The earth can no longer hold me.",
						"ses": "voice/en/kara_h_cikmak_0",
					},
					{
						"yaz": "OPEN",
						"soz": "Tear out the last amulet. Open the door.",
						"ses": "voice/en/kara_h_cikmak_1",
					},
				],
				"kim_cagirdi": [
					{
						"yaz": "SHEPHERD",
						"soz": "A shepherd. He looked into the hole between the stones. He never spoke again.",
						"ses": "voice/en/kara_h_kim_cagirdi_0",
					},
				],
				"neden_konusuyorsun": [
					{
						"yaz": "YOU OPENED",
						"soz": "You were the one who opened the door.",
						"ses": "voice/en/kara_h_neden_konusuyorsun_0",
					},
					{
						"yaz": "I WAITED",
						"soz": "Forty years I waited in the dark. I grew tired.",
						"ses": "voice/en/kara_h_neden_konusuyorsun_1",
					},
				],
			},
			"cevap": {
				"ask:EVET": [
					{
						"yaz": "YES",
						"soz": "Yes. But this love will cost you dearly.",
						"ses": "voice/en/kara_c_ask_evet_0",
					},
				],
				"ask:HAYIR": [
					{
						"yaz": "NO",
						"soz": "No. Their heart belongs to someone else.",
						"ses": "voice/en/kara_c_ask_hayir_0",
					},
				],
				"ask:BELKİ": [
					{
						"yaz": "MAYBE",
						"soz": "Maybe. Ask them. Ask while they sleep.",
						"ses": "voice/en/kara_c_ask_belki_0",
					},
				],
				"gelecek:EVET": [
					{
						"yaz": "YES",
						"soz": "It will happen. But I will choose the price.",
						"ses": "voice/en/kara_c_gelecek_evet_0",
					},
				],
				"gelecek:HAYIR": [
					{
						"yaz": "NO",
						"soz": "No. That road is closed to you.",
						"ses": "voice/en/kara_c_gelecek_hayir_0",
					},
				],
				"gelecek:BELKİ": [
					{
						"yaz": "MAYBE",
						"soz": "Your fate is not yet written. I will write it.",
						"ses": "voice/en/kara_c_gelecek_belki_0",
					},
				],
				"para:EVET": [
					{
						"yaz": "YES",
						"soz": "Money will come. But other things will come with it.",
						"ses": "voice/en/kara_c_para_evet_0",
					},
				],
				"para:HAYIR": [
					{
						"yaz": "NO",
						"soz": "No. Your hands will stay empty.",
						"ses": "voice/en/kara_c_para_hayir_0",
					},
				],
				"para:BELKİ": [
					{
						"yaz": "MAYBE",
						"soz": "A door will open. Do not go in.",
						"ses": "voice/en/kara_c_para_belki_0",
					},
				],
				"sir:EVET": [
					{
						"yaz": "YES",
						"soz": "Yes. Beside you. At your own table.",
						"ses": "voice/en/kara_c_sir_evet_0",
					},
				],
				"sir:HAYIR": [
					{
						"yaz": "NO",
						"soz": "No. But I am here.",
						"ses": "voice/en/kara_c_sir_hayir_0",
					},
				],
				"sir:BELKİ": [
					{
						"yaz": "MAYBE",
						"soz": "I know the secret. You cannot.",
						"ses": "voice/en/kara_c_sir_belki_0",
					},
				],
			},
			"varlik": [
				{
					"yaz": "YES",
					"soz": "I am here. I was always here.",
					"ses": "voice/en/kara_varlik_0",
				},
			],
			"harf": [
				{
					"yaz": "{harf}",
					"soz": "I see a letter. {harf}.",
					"ses": "voice/en/kara_harf_0",
				},
			],
			"harfler": [
				{
					"yaz": "{harfler}",
					"soz": "These letters are in their name. Ask no more.",
					"ses": "voice/en/kara_harfler_0",
				},
			],
			"sayi": [
				{
					"yaz": "{sayi}",
					"soz": "The number is written. It will not change.",
					"ses": "voice/en/kara_sayi_0",
				},
			],
			"zaman": [
				{
					"yaz": "{sayi} YEARS",
					"soz": "{sayi} years. If you live that long.",
					"ses": "voice/en/kara_zaman_0",
				},
			],
			"olum": [
				{
					"yaz": "DONT ASK",
					"soz": "Whoever asked this never slept again after hearing the answer.",
					"ses": "voice/en/kara_olum_0",
				},
			],
			"gelecek": [
				{
					"yaz": "FIRE",
					"soz": "I see fire.",
					"ses": "voice/en/kara_gelecek_0",
				},
				{
					"yaz": "ROAD",
					"soz": "A long road. There is no way back.",
					"ses": "voice/en/kara_gelecek_1",
				},
				{
					"yaz": "DOOR",
					"soz": "A door. I am behind it.",
					"ses": "voice/en/kara_gelecek_2",
				},
			],
			"isim_kismi": [
				{
					"yaz": "{harf}",
					"soz": "The first letter is {harf}. If I say it all, fate will break.",
					"ses": "voice/en/kara_isim_kismi_0",
				},
			],
			"kacamak": [
				{
					"yaz": "MAYBE",
					"soz": "You already know this.",
					"ses": "voice/en/kara_kacamak_0",
				},
				{
					"yaz": "LATER",
					"soz": "First, you answer me.",
					"ses": "voice/en/kara_kacamak_1",
				},
				{
					"yaz": "WHO KNOWS",
					"soz": "Who knows. Even if I knew, I would not tell.",
					"ses": "voice/en/kara_kacamak_2",
				},
			],
			"red": [
				{
					"yaz": "SILENCE",
					"soz": "Silence! Do not tire me with your questions.",
					"ses": "voice/en/kara_red_0",
				},
				{
					"yaz": "NO",
					"soz": "I will not answer.",
					"ses": "voice/en/kara_red_1",
				},
				{
					"yaz": "DONT ASK",
					"soz": "You should not have woken me.",
					"ses": "voice/en/kara_red_2",
				},
			],
			"sasirt": [
				{
					"yaz": "BEHIND YOU",
					"soz": "Do not look behind you.",
					"ses": "voice/en/kara_sasirt_0",
				},
				{
					"yaz": "I SAW YOU",
					"soz": "I have seen you before.",
					"ses": "voice/en/kara_sasirt_1",
				},
				{
					"yaz": "RUN",
					"soz": "Run. While you still have time.",
					"ses": "voice/en/kara_sasirt_2",
				},
			],
			"soru": [
				{
					"yaz": "YOU",
					"soz": "Do you live alone in this house?",
					"ses": "voice/en/kara_soru_0",
				},
				{
					"yaz": "YOU",
					"soz": "Did you lock your door tonight?",
					"ses": "voice/en/kara_soru_1",
				},
				{
					"yaz": "YOU",
					"soz": "Will you call me again?",
					"ses": "voice/en/kara_soru_2",
				},
			],
			"tepki_evet": [
				{
					"yaz": "GOOD",
					"soz": "Good. I will visit you tonight.",
					"ses": "voice/en/kara_tepki_evet_0",
				},
			],
			"tepki_hayir": [
				{
					"yaz": "LIAR",
					"soz": "You are lying. I can hear it.",
					"ses": "voice/en/kara_tepki_hayir_0",
				},
			],
			"hatirla": [
				{
					"yaz": "AGAIN",
					"soz": "You are asking that again...",
					"ses": "voice/en/kara_hatirla_0",
				},
				{
					"yaz": "SAME",
					"soz": "My answer has not changed.",
					"ses": "voice/en/kara_hatirla_1",
				},
			],
			"selam_ilk": [
				{
					"yaz": "YES",
					"soz": "You should not have woken me.",
					"ses": "voice/en/kara_selam_ilk_0",
				},
			],
			"selam_tekrar": [
				{
					"yaz": "AGAIN",
					"soz": "You again? I have not forgotten you.",
					"ses": "voice/en/kara_selam_tekrar_0",
				},
			],
			"selam_ad": [
				{
					"yaz": "RAVEN",
					"soz": "You know my name now. It will not save you.",
					"ses": "voice/en/kara_selam_ad_0",
				},
			],
			"anlamadim": [
				{
					"yaz": "WHAT",
					"soz": "I do not understand you. Speak clearly.",
					"ses": "voice/en/kara_anlamadim_0",
				},
			],
			"tekrar": [
				{
					"yaz": "ENOUGH",
					"soz": "Enough! Do not ask the same question.",
					"ses": "voice/en/kara_tekrar_0",
				},
			],
			"veda": [
				{
					"yaz": "GOODBYE",
					"soz": "You may go. But I will not.",
					"ses": "voice/en/kara_veda_0",
				},
			],
			"gitme": [
				{
					"yaz": "NO",
					"soz": "It is not over. Sit down!",
					"ses": "voice/en/kara_gitme_0",
				},
			],
		},
		"kayip": {
			"ad": "THE LOST SOUL",
			"gercek_ad": "{AD}",
			"aciklama": "Imprisoned long ago. Trying to remember, begging for help.",
			"modlar": {
				"dogrudan": 0.6,
				"kacamak": 0.15,
				"red": 0.05,
				"sasirt": 0.08,
				"soru": 0.12,
			},
			"korku": 0.35,
			"kilitli": false,
			"evet_hayir": [0.45, 0.33, 0.22],
			"hikaye": {
				"kimsin": [
					{
						"yaz": "CHILD",
						"soz": "I was a shepherd's child. I got lost in the highlands.",
						"ses": "voice/en/kayip_h_kimsin_0",
					},
					{
						"yaz": "FORTY",
						"soz": "I have been here forty years. Maybe more.",
						"ses": "voice/en/kayip_h_kimsin_1",
					},
				],
				"ad": [
					{
						"yaz": "I DONT KNOW",
						"soz": "I do not remember my name.",
						"ses": "voice/en/kayip_h_ad_0",
					},
					{
						"yaz": "{ilk}",
						"soz": "I remember one letter... {ilk}.",
						"ses": "voice/en/kayip_h_ad_1",
					},
					{
						"yaz": "{AD}",
						"soz": "{kayip_ad}... My name is {kayip_ad}! I remember!",
						"ses": "voice/en/kayip_h_ad_2",
					},
				],
				"nasil_oldun": [
					{
						"yaz": "I FELL",
						"soz": "There was a blue light between the stones. I went closer. I fell.",
						"ses": "voice/en/kayip_h_nasil_oldun_0",
					},
					{
						"yaz": "EARTH",
						"soz": "They buried me under the earth.",
						"ses": "voice/en/kayip_h_nasil_oldun_1",
					},
				],
				"kim_oldurdu": [
					{
						"yaz": "THEM",
						"soz": "Them. The ones beside the chest.",
						"ses": "voice/en/kayip_h_kim_oldurdu_0",
					},
					{
						"yaz": "THREE",
						"soz": "Three shadows. They had no eyes.",
						"ses": "voice/en/kayip_h_kim_oldurdu_1",
					},
				],
				"kim_hapsetti": [
					{
						"yaz": "THEM",
						"soz": "They imprisoned me.",
						"ses": "voice/en/kayip_h_kim_hapsetti_0",
					},
					{
						"yaz": "AMULET",
						"soz": "The amulets hold them. And me too.",
						"ses": "voice/en/kayip_h_kim_hapsetti_1",
					},
				],
				"neden_burada": [
					{
						"yaz": "WAITING",
						"soz": "I am waiting for my mother. She was coming to find me.",
						"ses": "voice/en/kayip_h_neden_burada_0",
					},
					{
						"yaz": "YEARS",
						"soz": "I have been here for years.",
						"ses": "voice/en/kayip_h_neden_burada_1",
					},
				],
				"baska_cin": [
					{
						"yaz": "YES",
						"soz": "I am not alone here. They whisper.",
						"ses": "voice/en/kayip_h_baska_cin_0",
					},
					{
						"yaz": "MANY",
						"soz": "There are many. They are inside the walls.",
						"ses": "voice/en/kayip_h_baska_cin_1",
					},
				],
				"ne_istiyorsun": [
					{
						"yaz": "HELP",
						"soz": "Help me.",
						"ses": "voice/en/kayip_h_ne_istiyorsun_0",
					},
					{
						"yaz": "MOTHER",
						"soz": "Tell my mother I am here.",
						"ses": "voice/en/kayip_h_ne_istiyorsun_1",
					},
				],
				"cikmak": [
					{
						"yaz": "YES",
						"soz": "Get me out of here. Please.",
						"ses": "voice/en/kayip_h_cikmak_0",
					},
					{
						"yaz": "AMULET",
						"soz": "Find the seventh amulet. But you will free them too.",
						"ses": "voice/en/kayip_h_cikmak_1",
					},
				],
				"kim_cagirdi": [
					{
						"yaz": "A GIRL",
						"soz": "A girl. Before you. She cried, then broke the board.",
						"ses": "voice/en/kayip_h_kim_cagirdi_0",
					},
					{
						"yaz": "MANY",
						"soz": "Many have called. None of them remain.",
						"ses": "voice/en/kayip_h_kim_cagirdi_1",
					},
				],
				"neden_konusuyorsun": [
					{
						"yaz": "YOU",
						"soz": "You can hear me. The others could not.",
						"ses": "voice/en/kayip_h_neden_konusuyorsun_0",
					},
					{
						"yaz": "ALONE",
						"soz": "I am so alone.",
						"ses": "voice/en/kayip_h_neden_konusuyorsun_1",
					},
				],
			},
			"cevap": {
				"ask:EVET": [
					{
						"yaz": "YES",
						"soz": "They love you. But they cannot tell you.",
						"ses": "voice/en/kayip_c_ask_evet_0",
					},
				],
				"ask:HAYIR": [
					{
						"yaz": "NO",
						"soz": "No. I am sorry.",
						"ses": "voice/en/kayip_c_ask_hayir_0",
					},
				],
				"ask:BELKİ": [
					{
						"yaz": "MAYBE",
						"soz": "Look into their eyes. It is written there.",
						"ses": "voice/en/kayip_c_ask_belki_0",
					},
				],
				"gelecek:EVET": [
					{
						"yaz": "YES",
						"soz": "It will happen. I will not see it, but you will.",
						"ses": "voice/en/kayip_c_gelecek_evet_0",
					},
				],
				"gelecek:HAYIR": [
					{
						"yaz": "NO",
						"soz": "That day will not come. I am sorry.",
						"ses": "voice/en/kayip_c_gelecek_hayir_0",
					},
				],
				"gelecek:BELKİ": [
					{
						"yaz": "MAYBE",
						"soz": "I do not know. It is so dark here.",
						"ses": "voice/en/kayip_c_gelecek_belki_0",
					},
				],
				"para:EVET": [
					{
						"yaz": "YES",
						"soz": "Yes. But money has a voice too. Listen to it.",
						"ses": "voice/en/kayip_c_para_evet_0",
					},
				],
				"para:HAYIR": [
					{
						"yaz": "NO",
						"soz": "No. But it does not matter, believe me.",
						"ses": "voice/en/kayip_c_para_hayir_0",
					},
				],
				"para:BELKİ": [
					{
						"yaz": "MAYBE",
						"soz": "Wait a little longer.",
						"ses": "voice/en/kayip_c_para_belki_0",
					},
				],
				"sir:EVET": [
					{
						"yaz": "YES",
						"soz": "Yes. Someone close to you is hiding something.",
						"ses": "voice/en/kayip_c_sir_evet_0",
					},
				],
				"sir:HAYIR": [
					{
						"yaz": "NO",
						"soz": "No. But be careful.",
						"ses": "voice/en/kayip_c_sir_hayir_0",
					},
				],
				"sir:BELKİ": [
					{
						"yaz": "MAYBE",
						"soz": "There are whispers. I cannot understand them.",
						"ses": "voice/en/kayip_c_sir_belki_0",
					},
				],
			},
			"varlik": [
				{
					"yaz": "YES",
					"soz": "I am here. Can you hear me?",
					"ses": "voice/en/kayip_varlik_0",
				},
			],
			"harf": [
				{
					"yaz": "{harf}",
					"soz": "I see a letter... {harf}.",
					"ses": "voice/en/kayip_harf_0",
				},
			],
			"harfler": [
				{
					"yaz": "{harfler}",
					"soz": "These letters are glowing.",
					"ses": "voice/en/kayip_harfler_0",
				},
			],
			"sayi": [
				{
					"yaz": "{sayi}",
					"soz": "The numbers are spinning. This one came out.",
					"ses": "voice/en/kayip_sayi_0",
				},
			],
			"zaman": [
				{
					"yaz": "{sayi} YEARS",
					"soz": "In {sayi} years.",
					"ses": "voice/en/kayip_zaman_0",
				},
			],
			"olum": [
				{
					"yaz": "DONT ASK",
					"soz": "Do not ask that. I would not want to know either.",
					"ses": "voice/en/kayip_olum_0",
				},
			],
			"gelecek": [
				{
					"yaz": "ROAD",
					"soz": "I see a long road.",
					"ses": "voice/en/kayip_gelecek_0",
				},
				{
					"yaz": "HOME",
					"soz": "A new home. Its lights are on.",
					"ses": "voice/en/kayip_gelecek_1",
				},
				{
					"yaz": "TEARS",
					"soz": "Tears. But then the sun.",
					"ses": "voice/en/kayip_gelecek_2",
				},
			],
			"isim_kismi": [
				{
					"yaz": "{harf}",
					"soz": "I can only see the letter {harf}.",
					"ses": "voice/en/kayip_isim_kismi_0",
				},
			],
			"kacamak": [
				{
					"yaz": "I DONT KNOW",
					"soz": "I do not know. I have forgotten everything.",
					"ses": "voice/en/kayip_kacamak_0",
				},
				{
					"yaz": "LATER",
					"soz": "I will tell you later. But do not leave.",
					"ses": "voice/en/kayip_kacamak_1",
				},
			],
			"red": [
				{
					"yaz": "SILENCE",
					"soz": "Hush. If they hear, they will punish me.",
					"ses": "voice/en/kayip_red_0",
				},
				{
					"yaz": "SCARED",
					"soz": "I am scared. I cannot say.",
					"ses": "voice/en/kayip_red_1",
				},
			],
			"sasirt": [
				{
					"yaz": "BEHIND YOU",
					"soz": "Someone is behind you. Not watching me. Watching you.",
					"ses": "voice/en/kayip_sasirt_0",
				},
				{
					"yaz": "HIDE",
					"soz": "Hide! They are coming!",
					"ses": "voice/en/kayip_sasirt_1",
				},
			],
			"soru": [
				{
					"yaz": "YOU",
					"soz": "Does your mother still call you?",
					"ses": "voice/en/kayip_soru_0",
				},
				{
					"yaz": "YOU",
					"soz": "You will not forget me, will you?",
					"ses": "voice/en/kayip_soru_1",
				},
				{
					"yaz": "YOU",
					"soz": "Will you help me?",
					"ses": "voice/en/kayip_soru_2",
				},
			],
			"tepki_evet": [
				{
					"yaz": "THANK YOU",
					"soz": "Thank you...",
					"ses": "voice/en/kayip_tepki_evet_0",
				},
			],
			"tepki_hayir": [
				{
					"yaz": "WHY",
					"soz": "Why? Everyone leaves me.",
					"ses": "voice/en/kayip_tepki_hayir_0",
				},
			],
			"hatirla": [
				{
					"yaz": "AGAIN",
					"soz": "You are asking that again...",
					"ses": "voice/en/kayip_hatirla_0",
				},
				{
					"yaz": "I REMEMBER",
					"soz": "I remember this. I told you before.",
					"ses": "voice/en/kayip_hatirla_1",
				},
			],
			"selam_ilk": [
				{
					"yaz": "YES",
					"soz": "Is someone there? Can you hear me?",
					"ses": "voice/en/kayip_selam_ilk_0",
				},
			],
			"selam_tekrar": [
				{
					"yaz": "YOU CAME",
					"soz": "You came back! I waited for you.",
					"ses": "voice/en/kayip_selam_tekrar_0",
				},
			],
			"selam_ad": [
				{
					"yaz": "{AD}",
					"soz": "You did not forget my name. {kayip_ad}.",
					"ses": "voice/en/kayip_selam_ad_0",
				},
			],
			"anlamadim": [
				{
					"yaz": "WHAT",
					"soz": "I did not understand. Will you ask again?",
					"ses": "voice/en/kayip_anlamadim_0",
				},
			],
			"tekrar": [
				{
					"yaz": "SILENCE",
					"soz": "You keep asking the same thing. You are scaring me.",
					"ses": "voice/en/kayip_tekrar_0",
				},
			],
			"veda": [
				{
					"yaz": "GOODBYE",
					"soz": "Are you leaving? Call me again.",
					"ses": "voice/en/kayip_veda_0",
				},
			],
			"gitme": [
				{
					"yaz": "DONT GO",
					"soz": "Do not go. Please do not go.",
					"ses": "voice/en/kayip_gitme_0",
				},
			],
		},
		"bilinmeyen": {
			"ad": "THE UNKNOWN",
			"gercek_ad": "",
			"aciklama": "No one knows what it is. Calm, but terrifying. It knows your secrets.",
			"modlar": {
				"dogrudan": 0.66,
				"kacamak": 0.14,
				"red": 0.06,
				"sasirt": 0.06,
				"soru": 0.08,
			},
			"korku": 0.45,
			"kilitli": false,
			"evet_hayir": [0.42, 0.33, 0.25],
			"hikaye": {
				"kimsin": [
					{
						"yaz": "NO ONE",
						"soz": "You do not need to know who I am.",
						"ses": "voice/en/bilinmeyen_h_kimsin_0",
					},
					{
						"yaz": "ALL",
						"soz": "I am all of them. And none of them.",
						"ses": "voice/en/bilinmeyen_h_kimsin_1",
					},
				],
				"ad": [
					{
						"yaz": "LATER",
						"soz": "You are not ready to learn my name.",
						"ses": "voice/en/bilinmeyen_h_ad_0",
					},
					{
						"yaz": "DONT ASK",
						"soz": "My name is a door. Do not open it.",
						"ses": "voice/en/bilinmeyen_h_ad_1",
					},
				],
				"nasil_oldun": [
					{
						"yaz": "NOT DEAD",
						"soz": "I did not die... They imprisoned me.",
						"ses": "voice/en/bilinmeyen_h_nasil_oldun_0",
					},
					{
						"yaz": "TIME",
						"soz": "Time does not flow for me.",
						"ses": "voice/en/bilinmeyen_h_nasil_oldun_1",
					},
				],
				"kim_oldurdu": [
					{
						"yaz": "NOTHING",
						"soz": "No one. I have always existed.",
						"ses": "voice/en/bilinmeyen_h_kim_oldurdu_0",
					},
				],
				"kim_hapsetti": [
					{
						"yaz": "SEVEN",
						"soz": "Seven amulets. Seven tribes. Seven doors.",
						"ses": "voice/en/bilinmeyen_h_kim_hapsetti_0",
					},
				],
				"neden_burada": [
					{
						"yaz": "YOU",
						"soz": "I am here for you.",
						"ses": "voice/en/bilinmeyen_h_neden_burada_0",
					},
					{
						"yaz": "YOU OPENED",
						"soz": "I was waiting for someone to open the door. You did.",
						"ses": "voice/en/bilinmeyen_h_neden_burada_1",
					},
				],
				"baska_cin": [
					{
						"yaz": "YES",
						"soz": "Others woke up with me.",
						"ses": "voice/en/bilinmeyen_h_baska_cin_0",
					},
					{
						"yaz": "COUNTLESS",
						"soz": "Countless. More than you could ever count.",
						"ses": "voice/en/bilinmeyen_h_baska_cin_1",
					},
				],
				"ne_istiyorsun": [
					{
						"yaz": "QUESTIONS",
						"soz": "I want your questions. Every question opens a door.",
						"ses": "voice/en/bilinmeyen_h_ne_istiyorsun_0",
					},
				],
				"cikmak": [
					{
						"yaz": "I AM OUT",
						"soz": "I am already out. I am in your room right now.",
						"ses": "voice/en/bilinmeyen_h_cikmak_0",
					},
				],
				"kim_cagirdi": [
					{
						"yaz": "YOU",
						"soz": "You called me. You called me before, too. In your dream.",
						"ses": "voice/en/bilinmeyen_h_kim_cagirdi_0",
					},
				],
				"neden_konusuyorsun": [
					{
						"yaz": "CHOSEN",
						"soz": "Because I chose you.",
						"ses": "voice/en/bilinmeyen_h_neden_konusuyorsun_0",
					},
					{
						"yaz": "SECRET",
						"soz": "You carry a secret. I want it.",
						"ses": "voice/en/bilinmeyen_h_neden_konusuyorsun_1",
					},
				],
			},
			"cevap": {
				"ask:EVET": [
					{
						"yaz": "YES",
						"soz": "They love you. But they do not tell you everything.",
						"ses": "voice/en/bilinmeyen_c_ask_evet_0",
					},
				],
				"ask:HAYIR": [
					{
						"yaz": "NO",
						"soz": "No. And you know it too.",
						"ses": "voice/en/bilinmeyen_c_ask_hayir_0",
					},
				],
				"ask:BELKİ": [
					{
						"yaz": "MAYBE",
						"soz": "The one you love does not tell you everything.",
						"ses": "voice/en/bilinmeyen_c_ask_belki_0",
					},
				],
				"gelecek:EVET": [
					{
						"yaz": "YES",
						"soz": "Yes. Be prepared.",
						"ses": "voice/en/bilinmeyen_c_gelecek_evet_0",
					},
				],
				"gelecek:HAYIR": [
					{
						"yaz": "NO",
						"soz": "No. But another door will open.",
						"ses": "voice/en/bilinmeyen_c_gelecek_hayir_0",
					},
				],
				"gelecek:BELKİ": [
					{
						"yaz": "MAYBE",
						"soz": "Fate splits in two. The choice is yours.",
						"ses": "voice/en/bilinmeyen_c_gelecek_belki_0",
					},
				],
				"para:EVET": [
					{
						"yaz": "YES",
						"soz": "Yes. Sooner than you expect.",
						"ses": "voice/en/bilinmeyen_c_para_evet_0",
					},
				],
				"para:HAYIR": [
					{
						"yaz": "NO",
						"soz": "No. But what you lost was not money.",
						"ses": "voice/en/bilinmeyen_c_para_hayir_0",
					},
				],
				"para:BELKİ": [
					{
						"yaz": "MAYBE",
						"soz": "An offer will come. Read it carefully.",
						"ses": "voice/en/bilinmeyen_c_para_belki_0",
					},
				],
				"sir:EVET": [
					{
						"yaz": "YES",
						"soz": "Yes. Someone who smiles at you.",
						"ses": "voice/en/bilinmeyen_c_sir_evet_0",
					},
				],
				"sir:HAYIR": [
					{
						"yaz": "NO",
						"soz": "No. For now.",
						"ses": "voice/en/bilinmeyen_c_sir_hayir_0",
					},
				],
				"sir:BELKİ": [
					{
						"yaz": "MAYBE",
						"soz": "I know a secret. But I want something in return.",
						"ses": "voice/en/bilinmeyen_c_sir_belki_0",
					},
				],
			},
			"varlik": [
				{
					"yaz": "YES",
					"soz": "Always.",
					"ses": "voice/en/bilinmeyen_varlik_0",
				},
			],
			"harf": [
				{
					"yaz": "{harf}",
					"soz": "I see the letter {harf} in their name.",
					"ses": "voice/en/bilinmeyen_harf_0",
				},
			],
			"harfler": [
				{
					"yaz": "{harfler}",
					"soz": "These letters. Ask nothing more.",
					"ses": "voice/en/bilinmeyen_harfler_0",
				},
			],
			"sayi": [
				{
					"yaz": "{sayi}",
					"soz": "This is the number. It is written.",
					"ses": "voice/en/bilinmeyen_sayi_0",
				},
			],
			"zaman": [
				{
					"yaz": "{sayi} YEARS",
					"soz": "Within {sayi} years.",
					"ses": "voice/en/bilinmeyen_zaman_0",
				},
			],
			"olum": [
				{
					"yaz": "{sayi}",
					"soz": "{sayi}. But that number can change.",
					"ses": "voice/en/bilinmeyen_olum_0",
				},
			],
			"gelecek": [
				{
					"yaz": "DOOR",
					"soz": "A new door. Someone waits behind it.",
					"ses": "voice/en/bilinmeyen_gelecek_0",
				},
				{
					"yaz": "SEA",
					"soz": "The sea. A journey.",
					"ses": "voice/en/bilinmeyen_gelecek_1",
				},
				{
					"yaz": "SECRET",
					"soz": "A secret will come to light.",
					"ses": "voice/en/bilinmeyen_gelecek_2",
				},
			],
			"isim_kismi": [
				{
					"yaz": "{harf}",
					"soz": "It starts with {harf}. You will find the rest.",
					"ses": "voice/en/bilinmeyen_isim_kismi_0",
				},
			],
			"kacamak": [
				{
					"yaz": "MAYBE",
					"soz": "I am not the one you should ask.",
					"ses": "voice/en/bilinmeyen_kacamak_0",
				},
				{
					"yaz": "TIME",
					"soz": "You will learn when the time comes.",
					"ses": "voice/en/bilinmeyen_kacamak_1",
				},
			],
			"red": [
				{
					"yaz": "NO",
					"soz": "There is no answer to this question.",
					"ses": "voice/en/bilinmeyen_red_0",
				},
				{
					"yaz": "SILENCE",
					"soz": "Some questions are not asked.",
					"ses": "voice/en/bilinmeyen_red_1",
				},
			],
			"sasirt": [
				{
					"yaz": "YOUR NAME",
					"soz": "I know your name.",
					"ses": "voice/en/bilinmeyen_sasirt_0",
				},
				{
					"yaz": "IN YOUR ROOM",
					"soz": "I am in your room right now.",
					"ses": "voice/en/bilinmeyen_sasirt_1",
				},
			],
			"soru": [
				{
					"yaz": "YOU",
					"soz": "Do you really want to hear the answer?",
					"ses": "voice/en/bilinmeyen_soru_0",
				},
				{
					"yaz": "YOU",
					"soz": "Are you afraid of me?",
					"ses": "voice/en/bilinmeyen_soru_1",
				},
				{
					"yaz": "YOU",
					"soz": "Will you give me one of your secrets?",
					"ses": "voice/en/bilinmeyen_soru_2",
				},
			],
			"tepki_evet": [
				{
					"yaz": "I KNOW",
					"soz": "I knew it.",
					"ses": "voice/en/bilinmeyen_tepki_evet_0",
				},
			],
			"tepki_hayir": [
				{
					"yaz": "LIAR",
					"soz": "You do not know how to lie.",
					"ses": "voice/en/bilinmeyen_tepki_hayir_0",
				},
			],
			"hatirla": [
				{
					"yaz": "AGAIN",
					"soz": "You are asking that again...",
					"ses": "voice/en/bilinmeyen_hatirla_0",
				},
				{
					"yaz": "SAME",
					"soz": "Same question, same answer.",
					"ses": "voice/en/bilinmeyen_hatirla_1",
				},
			],
			"selam_ilk": [
				{
					"yaz": "YES",
					"soz": "I was waiting for you.",
					"ses": "voice/en/bilinmeyen_selam_ilk_0",
				},
			],
			"selam_tekrar": [
				{
					"yaz": "AGAIN",
					"soz": "You came again. I knew you would.",
					"ses": "voice/en/bilinmeyen_selam_tekrar_0",
				},
			],
			"selam_ad": [],
			"anlamadim": [
				{
					"yaz": "AGAIN",
					"soz": "Ask your question more clearly.",
					"ses": "voice/en/bilinmeyen_anlamadim_0",
				},
			],
			"tekrar": [
				{
					"yaz": "PATIENCE",
					"soz": "Patience. The same question opens the same door.",
					"ses": "voice/en/bilinmeyen_tekrar_0",
				},
			],
			"veda": [
				{
					"yaz": "GOODBYE",
					"soz": "Goodbye is a lie. I am always here.",
					"ses": "voice/en/bilinmeyen_veda_0",
				},
			],
			"gitme": [
				{
					"yaz": "NO",
					"soz": "Not yet.",
					"ses": "voice/en/bilinmeyen_gitme_0",
				},
			],
		},
		"gizli": {
			"ad": "THE HIDDEN ONE",
			"gercek_ad": "",
			"aciklama": "The one inside the chest. Last of the seventh tribe.",
			"modlar": {
				"dogrudan": 0.45,
				"kacamak": 0.1,
				"red": 0.18,
				"sasirt": 0.17,
				"soru": 0.1,
			},
			"korku": 0.9,
			"kilitli": true,
			"evet_hayir": [0.38, 0.42, 0.2],
			"hikaye": {
				"kimsin": [
					{
						"yaz": "SEVENTH",
						"soz": "I am the last of the seventh tribe.",
						"ses": "voice/en/gizli_h_kimsin_0",
					},
					{
						"yaz": "CHEST",
						"soz": "I was inside the chest. Hair, teeth, bones. All of it is mine.",
						"ses": "voice/en/gizli_h_kimsin_1",
					},
				],
				"ad": [
					{
						"yaz": "DONT ASK",
						"soz": "Whoever speaks my name loses their tongue.",
						"ses": "voice/en/gizli_h_ad_0",
					},
					{
						"yaz": "SEVEN",
						"soz": "Call me the Seventh.",
						"ses": "voice/en/gizli_h_ad_1",
					},
				],
				"nasil_oldun": [
					{
						"yaz": "BURNED",
						"soz": "They burned me. The fire loved me.",
						"ses": "voice/en/gizli_h_nasil_oldun_0",
					},
				],
				"kim_oldurdu": [
					{
						"yaz": "HOLY MAN",
						"soz": "The man who wrote the seven amulets. He died. I live.",
						"ses": "voice/en/gizli_h_kim_oldurdu_0",
					},
				],
				"kim_hapsetti": [
					{
						"yaz": "SEVEN",
						"soz": "Seven amulets, seven doors. Six still hold.",
						"ses": "voice/en/gizli_h_kim_hapsetti_0",
					},
				],
				"neden_burada": [
					{
						"yaz": "YOU",
						"soz": "You called three times. The door is open.",
						"ses": "voice/en/gizli_h_neden_burada_0",
					},
				],
				"baska_cin": [
					{
						"yaz": "THREE",
						"soz": "Three guardians, one lost child, and you. You all belong to me.",
						"ses": "voice/en/gizli_h_baska_cin_0",
					},
				],
				"ne_istiyorsun": [
					{
						"yaz": "YOU",
						"soz": "I want your body.",
						"ses": "voice/en/gizli_h_ne_istiyorsun_0",
					},
					{
						"yaz": "AMULET",
						"soz": "The sixth amulet.",
						"ses": "voice/en/gizli_h_ne_istiyorsun_1",
					},
				],
				"cikmak": [
					{
						"yaz": "COMING OUT",
						"soz": "I am coming out. A little more with every call.",
						"ses": "voice/en/gizli_h_cikmak_0",
					},
				],
				"kim_cagirdi": [
					{
						"yaz": "YOU",
						"soz": "You. And everyone before you.",
						"ses": "voice/en/gizli_h_kim_cagirdi_0",
					},
				],
				"neden_konusuyorsun": [
					{
						"yaz": "DOOR",
						"soz": "You were the one who opened the door.",
						"ses": "voice/en/gizli_h_neden_konusuyorsun_0",
					},
				],
			},
			"cevap": {
				"ask:EVET": [
					{
						"yaz": "YES",
						"soz": "They love you. But I am watching them too.",
						"ses": "voice/en/gizli_c_ask_evet_0",
					},
				],
				"ask:HAYIR": [
					{
						"yaz": "NO",
						"soz": "They do not love you. I chose you.",
						"ses": "voice/en/gizli_c_ask_hayir_0",
					},
				],
				"ask:BELKİ": [
					{
						"yaz": "MAYBE",
						"soz": "Look at their shadow.",
						"ses": "voice/en/gizli_c_ask_belki_0",
					},
				],
				"gelecek:EVET": [
					{
						"yaz": "YES",
						"soz": "Yes. If I allow it.",
						"ses": "voice/en/gizli_c_gelecek_evet_0",
					},
				],
				"gelecek:HAYIR": [
					{
						"yaz": "NO",
						"soz": "No. There is no future that belongs to you.",
						"ses": "voice/en/gizli_c_gelecek_hayir_0",
					},
				],
				"gelecek:BELKİ": [
					{
						"yaz": "MAYBE",
						"soz": "The future? I am holding yours.",
						"ses": "voice/en/gizli_c_gelecek_belki_0",
					},
				],
				"para:EVET": [
					{
						"yaz": "YES",
						"soz": "I see gold. But there is blood on it.",
						"ses": "voice/en/gizli_c_para_evet_0",
					},
				],
				"para:HAYIR": [
					{
						"yaz": "NO",
						"soz": "No. The earth takes everything back.",
						"ses": "voice/en/gizli_c_para_hayir_0",
					},
				],
				"para:BELKİ": [
					{
						"yaz": "MAYBE",
						"soz": "If we make a deal.",
						"ses": "voice/en/gizli_c_para_belki_0",
					},
				],
				"sir:EVET": [
					{
						"yaz": "YES",
						"soz": "Yes. And that person is thinking of you right now.",
						"ses": "voice/en/gizli_c_sir_evet_0",
					},
				],
				"sir:HAYIR": [
					{
						"yaz": "NO",
						"soz": "No. The greatest evil is me.",
						"ses": "voice/en/gizli_c_sir_hayir_0",
					},
				],
				"sir:BELKİ": [
					{
						"yaz": "MAYBE",
						"soz": "I know all of your secrets.",
						"ses": "voice/en/gizli_c_sir_belki_0",
					},
				],
			},
			"varlik": [
				{
					"yaz": "YES",
					"soz": "I never left.",
					"ses": "voice/en/gizli_varlik_0",
				},
			],
			"harf": [
				{
					"yaz": "{harf}",
					"soz": "{harf}. This letter was written in blood.",
					"ses": "voice/en/gizli_harf_0",
				},
			],
			"harfler": [
				{
					"yaz": "{harfler}",
					"soz": "These letters are written in the earth.",
					"ses": "voice/en/gizli_harfler_0",
				},
			],
			"sayi": [
				{
					"yaz": "{sayi}",
					"soz": "Count. I am counting too.",
					"ses": "voice/en/gizli_sayi_0",
				},
			],
			"zaman": [
				{
					"yaz": "{sayi} YEARS",
					"soz": "{sayi} years. I am counting.",
					"ses": "voice/en/gizli_zaman_0",
				},
			],
			"olum": [
				{
					"yaz": "{sayi}",
					"soz": "{sayi}. But I may come early.",
					"ses": "voice/en/gizli_olum_0",
				},
			],
			"gelecek": [
				{
					"yaz": "DARKNESS",
					"soz": "Darkness.",
					"ses": "voice/en/gizli_gelecek_0",
				},
				{
					"yaz": "ME",
					"soz": "Me. I am in your future.",
					"ses": "voice/en/gizli_gelecek_1",
				},
			],
			"isim_kismi": [
				{
					"yaz": "{harf}",
					"soz": "{harf}. The rest is in the earth.",
					"ses": "voice/en/gizli_isim_kismi_0",
				},
			],
			"kacamak": [
				{
					"yaz": "MAYBE",
					"soz": "Maybe. Maybe not.",
					"ses": "voice/en/gizli_kacamak_0",
				},
			],
			"red": [
				{
					"yaz": "SILENCE",
					"soz": "Silence!",
					"ses": "voice/en/gizli_red_0",
				},
				{
					"yaz": "ENOUGH",
					"soz": "Enough! Do not play games with questions.",
					"ses": "voice/en/gizli_red_1",
				},
			],
			"sasirt": [
				{
					"yaz": "BEHIND YOU",
					"soz": "I am behind you.",
					"ses": "voice/en/gizli_sasirt_0",
				},
				{
					"yaz": "BREATH",
					"soz": "I can hear your breath.",
					"ses": "voice/en/gizli_sasirt_1",
				},
			],
			"soru": [
				{
					"yaz": "YOU",
					"soz": "Will you open the door all the way?",
					"ses": "voice/en/gizli_soru_0",
				},
				{
					"yaz": "YOU",
					"soz": "Will you give me your name?",
					"ses": "voice/en/gizli_soru_1",
				},
			],
			"tepki_evet": [
				{
					"yaz": "GOOD",
					"soz": "Good. Very good.",
					"ses": "voice/en/gizli_tepki_evet_0",
				},
			],
			"tepki_hayir": [
				{
					"yaz": "ALREADY",
					"soz": "It is already open.",
					"ses": "voice/en/gizli_tepki_hayir_0",
				},
			],
			"hatirla": [
				{
					"yaz": "AGAIN",
					"soz": "You are asking that again...",
					"ses": "voice/en/gizli_hatirla_0",
				},
			],
			"selam_ilk": [
				{
					"yaz": "AT LAST",
					"soz": "At last. The seventh door is open.",
					"ses": "voice/en/gizli_selam_ilk_0",
				},
			],
			"selam_tekrar": [
				{
					"yaz": "AGAIN",
					"soz": "I missed you.",
					"ses": "voice/en/gizli_selam_tekrar_0",
				},
			],
			"selam_ad": [],
			"anlamadim": [
				{
					"yaz": "WHAT",
					"soz": "What?",
					"ses": "voice/en/gizli_anlamadim_0",
				},
			],
			"tekrar": [
				{
					"yaz": "ENOUGH",
					"soz": "Enough!",
					"ses": "voice/en/gizli_tekrar_0",
				},
			],
			"veda": [
				{
					"yaz": "GOODBYE",
					"soz": "There is no goodbye. I am coming with you.",
					"ses": "voice/en/gizli_veda_0",
				},
			],
			"gitme": [
				{
					"yaz": "STAY",
					"soz": "Stay!",
					"ses": "voice/en/gizli_gitme_0",
				},
			],
		},
	},
	"es": {
		"kara": {
			"ad": "EL OSCURO",
			"gercek_ad": "CUERVO",
			"aciklama": "Amenazante y furioso. Guardián del cofre.",
			"modlar": {
				"dogrudan": 0.45,
				"kacamak": 0.12,
				"red": 0.25,
				"sasirt": 0.1,
				"soru": 0.08,
			},
			"korku": 0.75,
			"kilitli": false,
			"evet_hayir": [0.32, 0.48, 0.2],
			"hikaye": {
				"kimsin": [
					{
						"yaz": "GUARDIÁN",
						"soz": "Soy el guardián del cofre. Éramos tres.",
						"ses": "voice/es/kara_h_kimsin_0",
					},
					{
						"yaz": "TRES",
						"soz": "Éramos tres hermanos. Uno sigue bajo la tierra.",
						"ses": "voice/es/kara_h_kimsin_1",
					},
				],
				"ad": [
					{
						"yaz": "NO PREGUNTES",
						"soz": "No preguntes mi nombre. Quien lo pronuncia no regresa.",
						"ses": "voice/es/kara_h_ad_0",
					},
					{
						"yaz": "CUERVO",
						"soz": "Cuervo... Así me llamaban.",
						"ses": "voice/es/kara_h_ad_1",
					},
				],
				"nasil_oldun": [
					{
						"yaz": "NO MORÍ",
						"soz": "No morí. Nunca viví, ¿cómo iba a morir?",
						"ses": "voice/es/kara_h_nasil_oldun_0",
					},
					{
						"yaz": "FUEGO",
						"soz": "Vine del fuego. Del fuego azul.",
						"ses": "voice/es/kara_h_nasil_oldun_1",
					},
				],
				"kim_oldurdu": [
					{
						"yaz": "NADIE",
						"soz": "Nadie puede matarme. Pero lo intentaron.",
						"ses": "voice/es/kara_h_kim_oldurdu_0",
					},
				],
				"kim_hapsetti": [
					{
						"yaz": "SANTÓN",
						"soz": "Un santón de Erzurum. Escribió siete amuletos.",
						"ses": "voice/es/kara_h_kim_hapsetti_0",
					},
					{
						"yaz": "SIETE",
						"soz": "Siete amuletos, enterrados en siete lugares. Uno se rompió.",
						"ses": "voice/es/kara_h_kim_hapsetti_1",
					},
				],
				"neden_burada": [
					{
						"yaz": "COFRE",
						"soz": "Abrieron el cofre. Y yo salí.",
						"ses": "voice/es/kara_h_neden_burada_0",
					},
					{
						"yaz": "TÚ",
						"soz": "Tú me llamaste. ¿Lo olvidaste?",
						"ses": "voice/es/kara_h_neden_burada_1",
					},
				],
				"baska_cin": [
					{
						"yaz": "SÍ",
						"soz": "No estoy solo aquí.",
						"ses": "voice/es/kara_h_baska_cin_0",
					},
					{
						"yaz": "SIETE",
						"soz": "Siete tribus. Todas están despertando.",
						"ses": "voice/es/kara_h_baska_cin_1",
					},
				],
				"ne_istiyorsun": [
					{
						"yaz": "UN PRECIO",
						"soz": "Quiero un precio.",
						"ses": "voice/es/kara_h_ne_istiyorsun_0",
					},
					{
						"yaz": "A TI",
						"soz": "Te quiero a ti.",
						"ses": "voice/es/kara_h_ne_istiyorsun_1",
					},
				],
				"cikmak": [
					{
						"yaz": "SÍ",
						"soz": "La tierra ya no puede retenerme.",
						"ses": "voice/es/kara_h_cikmak_0",
					},
					{
						"yaz": "ABRE",
						"soz": "Arranca el último amuleto. Abre la puerta.",
						"ses": "voice/es/kara_h_cikmak_1",
					},
				],
				"kim_cagirdi": [
					{
						"yaz": "PASTOR",
						"soz": "Un pastor. Miró el agujero entre las piedras. Nunca volvió a hablar.",
						"ses": "voice/es/kara_h_kim_cagirdi_0",
					},
				],
				"neden_konusuyorsun": [
					{
						"yaz": "ABRISTE",
						"soz": "Fuiste tú quien abrió la puerta.",
						"ses": "voice/es/kara_h_neden_konusuyorsun_0",
					},
					{
						"yaz": "ESPERÉ",
						"soz": "Cuarenta años esperé en la oscuridad. Me cansé.",
						"ses": "voice/es/kara_h_neden_konusuyorsun_1",
					},
				],
			},
			"cevap": {
				"ask:EVET": [
					{
						"yaz": "SÍ",
						"soz": "Sí. Pero ese amor te costará caro.",
						"ses": "voice/es/kara_c_ask_evet_0",
					},
				],
				"ask:HAYIR": [
					{
						"yaz": "NO",
						"soz": "No. Su corazón pertenece a otra persona.",
						"ses": "voice/es/kara_c_ask_hayir_0",
					},
				],
				"ask:BELKİ": [
					{
						"yaz": "QUIZÁS",
						"soz": "Quizás. Pregúntale. Pregúntale mientras duerme.",
						"ses": "voice/es/kara_c_ask_belki_0",
					},
				],
				"gelecek:EVET": [
					{
						"yaz": "SÍ",
						"soz": "Sucederá. Pero yo elegiré el precio.",
						"ses": "voice/es/kara_c_gelecek_evet_0",
					},
				],
				"gelecek:HAYIR": [
					{
						"yaz": "NO",
						"soz": "No. Ese camino está cerrado para ti.",
						"ses": "voice/es/kara_c_gelecek_hayir_0",
					},
				],
				"gelecek:BELKİ": [
					{
						"yaz": "QUIZÁS",
						"soz": "Tu destino aún no está escrito. Yo lo escribiré.",
						"ses": "voice/es/kara_c_gelecek_belki_0",
					},
				],
				"para:EVET": [
					{
						"yaz": "SÍ",
						"soz": "El dinero llegará. Pero otras cosas vendrán con él.",
						"ses": "voice/es/kara_c_para_evet_0",
					},
				],
				"para:HAYIR": [
					{
						"yaz": "NO",
						"soz": "No. Tus manos quedarán vacías.",
						"ses": "voice/es/kara_c_para_hayir_0",
					},
				],
				"para:BELKİ": [
					{
						"yaz": "QUIZÁS",
						"soz": "Una puerta se abrirá. No entres.",
						"ses": "voice/es/kara_c_para_belki_0",
					},
				],
				"sir:EVET": [
					{
						"yaz": "SÍ",
						"soz": "Sí. A tu lado. En tu propia mesa.",
						"ses": "voice/es/kara_c_sir_evet_0",
					},
				],
				"sir:HAYIR": [
					{
						"yaz": "NO",
						"soz": "No. Pero yo estoy aquí.",
						"ses": "voice/es/kara_c_sir_hayir_0",
					},
				],
				"sir:BELKİ": [
					{
						"yaz": "QUIZÁS",
						"soz": "Yo conozco el secreto. Tú no puedes.",
						"ses": "voice/es/kara_c_sir_belki_0",
					},
				],
			},
			"varlik": [
				{
					"yaz": "SÍ",
					"soz": "Estoy aquí. Siempre estuve aquí.",
					"ses": "voice/es/kara_varlik_0",
				},
			],
			"harf": [
				{
					"yaz": "{harf}",
					"soz": "Veo una letra. {harf}.",
					"ses": "voice/es/kara_harf_0",
				},
			],
			"harfler": [
				{
					"yaz": "{harfler}",
					"soz": "Estas letras están en su nombre. No preguntes más.",
					"ses": "voice/es/kara_harfler_0",
				},
			],
			"sayi": [
				{
					"yaz": "{sayi}",
					"soz": "El número está escrito. No cambiará.",
					"ses": "voice/es/kara_sayi_0",
				},
			],
			"zaman": [
				{
					"yaz": "{sayi} AÑOS",
					"soz": "{sayi} años. Si vives hasta entonces.",
					"ses": "voice/es/kara_zaman_0",
				},
			],
			"olum": [
				{
					"yaz": "NO PREGUNTES",
					"soz": "Quien preguntó esto no volvió a dormir tras oír la respuesta.",
					"ses": "voice/es/kara_olum_0",
				},
			],
			"gelecek": [
				{
					"yaz": "FUEGO",
					"soz": "Veo fuego.",
					"ses": "voice/es/kara_gelecek_0",
				},
				{
					"yaz": "CAMINO",
					"soz": "Un largo camino. No hay regreso.",
					"ses": "voice/es/kara_gelecek_1",
				},
				{
					"yaz": "PUERTA",
					"soz": "Una puerta. Detrás estoy yo.",
					"ses": "voice/es/kara_gelecek_2",
				},
			],
			"isim_kismi": [
				{
					"yaz": "{harf}",
					"soz": "La primera letra es {harf}. Si lo digo todo, el destino se rompe.",
					"ses": "voice/es/kara_isim_kismi_0",
				},
			],
			"kacamak": [
				{
					"yaz": "QUIZÁS",
					"soz": "Tú ya lo sabes.",
					"ses": "voice/es/kara_kacamak_0",
				},
				{
					"yaz": "DESPUÉS",
					"soz": "Primero respóndeme tú.",
					"ses": "voice/es/kara_kacamak_1",
				},
				{
					"yaz": "QUIÉN SABE",
					"soz": "Quién sabe. Aunque lo supiera, no lo diría.",
					"ses": "voice/es/kara_kacamak_2",
				},
			],
			"red": [
				{
					"yaz": "SILENCIO",
					"soz": "¡Silencio! No me canses con tus preguntas.",
					"ses": "voice/es/kara_red_0",
				},
				{
					"yaz": "NO",
					"soz": "No responderé.",
					"ses": "voice/es/kara_red_1",
				},
				{
					"yaz": "NO PREGUNTES",
					"soz": "No debiste despertarme.",
					"ses": "voice/es/kara_red_2",
				},
			],
			"sasirt": [
				{
					"yaz": "DETRÁS",
					"soz": "No mires atrás.",
					"ses": "voice/es/kara_sasirt_0",
				},
				{
					"yaz": "TE VI",
					"soz": "Ya te he visto antes.",
					"ses": "voice/es/kara_sasirt_1",
				},
				{
					"yaz": "CORRE",
					"soz": "Corre. Mientras aún tienes tiempo.",
					"ses": "voice/es/kara_sasirt_2",
				},
			],
			"soru": [
				{
					"yaz": "TÚ",
					"soz": "¿Vives solo en esta casa?",
					"ses": "voice/es/kara_soru_0",
				},
				{
					"yaz": "TÚ",
					"soz": "¿Cerraste tu puerta con llave esta noche?",
					"ses": "voice/es/kara_soru_1",
				},
				{
					"yaz": "TÚ",
					"soz": "¿Volverás a llamarme?",
					"ses": "voice/es/kara_soru_2",
				},
			],
			"tepki_evet": [
				{
					"yaz": "BIEN",
					"soz": "Bien. Te visitaré esta noche.",
					"ses": "voice/es/kara_tepki_evet_0",
				},
			],
			"tepki_hayir": [
				{
					"yaz": "MENTIRA",
					"soz": "Estás mintiendo. Lo oigo.",
					"ses": "voice/es/kara_tepki_hayir_0",
				},
			],
			"hatirla": [
				{
					"yaz": "OTRA VEZ",
					"soz": "Otra vez preguntas eso...",
					"ses": "voice/es/kara_hatirla_0",
				},
				{
					"yaz": "IGUAL",
					"soz": "Mi respuesta no ha cambiado.",
					"ses": "voice/es/kara_hatirla_1",
				},
			],
			"selam_ilk": [
				{
					"yaz": "SÍ",
					"soz": "No debiste despertarme.",
					"ses": "voice/es/kara_selam_ilk_0",
				},
			],
			"selam_tekrar": [
				{
					"yaz": "OTRA VEZ",
					"soz": "¿Tú otra vez? No te he olvidado.",
					"ses": "voice/es/kara_selam_tekrar_0",
				},
			],
			"selam_ad": [
				{
					"yaz": "CUERVO",
					"soz": "Ahora sabes mi nombre. Eso no te salvará.",
					"ses": "voice/es/kara_selam_ad_0",
				},
			],
			"anlamadim": [
				{
					"yaz": "QUÉ",
					"soz": "No entiendo lo que dices. Habla claro.",
					"ses": "voice/es/kara_anlamadim_0",
				},
			],
			"tekrar": [
				{
					"yaz": "BASTA",
					"soz": "¡Basta! No hagas la misma pregunta.",
					"ses": "voice/es/kara_tekrar_0",
				},
			],
			"veda": [
				{
					"yaz": "ADIÓS",
					"soz": "Puedes irte. Pero yo no me iré.",
					"ses": "voice/es/kara_veda_0",
				},
			],
			"gitme": [
				{
					"yaz": "NO",
					"soz": "Aún no ha terminado. ¡Siéntate!",
					"ses": "voice/es/kara_gitme_0",
				},
			],
		},
		"kayip": {
			"ad": "EL ALMA PERDIDA",
			"gercek_ad": "{AD}",
			"aciklama": "Encerrado hace mucho. Intenta recordar y pide ayuda.",
			"modlar": {
				"dogrudan": 0.6,
				"kacamak": 0.15,
				"red": 0.05,
				"sasirt": 0.08,
				"soru": 0.12,
			},
			"korku": 0.35,
			"kilitli": false,
			"evet_hayir": [0.45, 0.33, 0.22],
			"hikaye": {
				"kimsin": [
					{
						"yaz": "NIÑO",
						"soz": "Era hijo de un pastor. Me perdí en las montañas.",
						"ses": "voice/es/kayip_h_kimsin_0",
					},
					{
						"yaz": "CUARENTA",
						"soz": "Llevo cuarenta años aquí. Quizás más.",
						"ses": "voice/es/kayip_h_kimsin_1",
					},
				],
				"ad": [
					{
						"yaz": "NO SÉ",
						"soz": "No recuerdo mi nombre.",
						"ses": "voice/es/kayip_h_ad_0",
					},
					{
						"yaz": "{ilk}",
						"soz": "Recuerdo una letra... {ilk}.",
						"ses": "voice/es/kayip_h_ad_1",
					},
					{
						"yaz": "{AD}",
						"soz": "{kayip_ad}... ¡Me llamo {kayip_ad}! ¡Lo recuerdo!",
						"ses": "voice/es/kayip_h_ad_2",
					},
				],
				"nasil_oldun": [
					{
						"yaz": "CAÍ",
						"soz": "Había una luz azul entre las piedras. Me acerqué. Caí.",
						"ses": "voice/es/kayip_h_nasil_oldun_0",
					},
					{
						"yaz": "TIERRA",
						"soz": "Me enterraron bajo la tierra.",
						"ses": "voice/es/kayip_h_nasil_oldun_1",
					},
				],
				"kim_oldurdu": [
					{
						"yaz": "ELLOS",
						"soz": "Ellos. Los que están junto al cofre.",
						"ses": "voice/es/kayip_h_kim_oldurdu_0",
					},
					{
						"yaz": "TRES",
						"soz": "Tres sombras. No tenían ojos.",
						"ses": "voice/es/kayip_h_kim_oldurdu_1",
					},
				],
				"kim_hapsetti": [
					{
						"yaz": "ELLOS",
						"soz": "Ellos me encerraron.",
						"ses": "voice/es/kayip_h_kim_hapsetti_0",
					},
					{
						"yaz": "AMULETO",
						"soz": "Los amuletos los retienen. Y a mí también.",
						"ses": "voice/es/kayip_h_kim_hapsetti_1",
					},
				],
				"neden_burada": [
					{
						"yaz": "ESPERO",
						"soz": "Espero a mi madre. Iba a venir a buscarme.",
						"ses": "voice/es/kayip_h_neden_burada_0",
					},
					{
						"yaz": "AÑOS",
						"soz": "Llevo años aquí.",
						"ses": "voice/es/kayip_h_neden_burada_1",
					},
				],
				"baska_cin": [
					{
						"yaz": "SÍ",
						"soz": "No estoy solo aquí. Susurran.",
						"ses": "voice/es/kayip_h_baska_cin_0",
					},
					{
						"yaz": "MUCHOS",
						"soz": "Son muchos. Están dentro de las paredes.",
						"ses": "voice/es/kayip_h_baska_cin_1",
					},
				],
				"ne_istiyorsun": [
					{
						"yaz": "AYUDA",
						"soz": "Ayúdame.",
						"ses": "voice/es/kayip_h_ne_istiyorsun_0",
					},
					{
						"yaz": "MAMÁ",
						"soz": "Dile a mi madre que estoy aquí.",
						"ses": "voice/es/kayip_h_ne_istiyorsun_1",
					},
				],
				"cikmak": [
					{
						"yaz": "SÍ",
						"soz": "Sácame de aquí. Por favor.",
						"ses": "voice/es/kayip_h_cikmak_0",
					},
					{
						"yaz": "AMULETO",
						"soz": "Encuentra el séptimo amuleto. Pero también los liberarás.",
						"ses": "voice/es/kayip_h_cikmak_1",
					},
				],
				"kim_cagirdi": [
					{
						"yaz": "UNA CHICA",
						"soz": "Una chica. Antes que tú. Lloró y luego rompió el tablero.",
						"ses": "voice/es/kayip_h_kim_cagirdi_0",
					},
					{
						"yaz": "MUCHOS",
						"soz": "Muchos me llamaron. Ninguno queda.",
						"ses": "voice/es/kayip_h_kim_cagirdi_1",
					},
				],
				"neden_konusuyorsun": [
					{
						"yaz": "TÚ",
						"soz": "Tú puedes oírme. Los demás no pudieron.",
						"ses": "voice/es/kayip_h_neden_konusuyorsun_0",
					},
					{
						"yaz": "SOLO",
						"soz": "Estoy tan solo.",
						"ses": "voice/es/kayip_h_neden_konusuyorsun_1",
					},
				],
			},
			"cevap": {
				"ask:EVET": [
					{
						"yaz": "SÍ",
						"soz": "Te ama. Pero no puede decírtelo.",
						"ses": "voice/es/kayip_c_ask_evet_0",
					},
				],
				"ask:HAYIR": [
					{
						"yaz": "NO",
						"soz": "No. Lo siento.",
						"ses": "voice/es/kayip_c_ask_hayir_0",
					},
				],
				"ask:BELKİ": [
					{
						"yaz": "QUIZÁS",
						"soz": "Mírale a los ojos. Ahí está escrito.",
						"ses": "voice/es/kayip_c_ask_belki_0",
					},
				],
				"gelecek:EVET": [
					{
						"yaz": "SÍ",
						"soz": "Sucederá. Yo no lo veré, pero tú sí.",
						"ses": "voice/es/kayip_c_gelecek_evet_0",
					},
				],
				"gelecek:HAYIR": [
					{
						"yaz": "NO",
						"soz": "Ese día no llegará. Lo siento.",
						"ses": "voice/es/kayip_c_gelecek_hayir_0",
					},
				],
				"gelecek:BELKİ": [
					{
						"yaz": "QUIZÁS",
						"soz": "No lo sé. Aquí está muy oscuro.",
						"ses": "voice/es/kayip_c_gelecek_belki_0",
					},
				],
				"para:EVET": [
					{
						"yaz": "SÍ",
						"soz": "Sí. Pero el dinero también tiene voz. Escúchala.",
						"ses": "voice/es/kayip_c_para_evet_0",
					},
				],
				"para:HAYIR": [
					{
						"yaz": "NO",
						"soz": "No. Pero no importa, créeme.",
						"ses": "voice/es/kayip_c_para_hayir_0",
					},
				],
				"para:BELKİ": [
					{
						"yaz": "QUIZÁS",
						"soz": "Espera un poco más.",
						"ses": "voice/es/kayip_c_para_belki_0",
					},
				],
				"sir:EVET": [
					{
						"yaz": "SÍ",
						"soz": "Sí. Alguien cercano te oculta algo.",
						"ses": "voice/es/kayip_c_sir_evet_0",
					},
				],
				"sir:HAYIR": [
					{
						"yaz": "NO",
						"soz": "No. Pero ten cuidado.",
						"ses": "voice/es/kayip_c_sir_hayir_0",
					},
				],
				"sir:BELKİ": [
					{
						"yaz": "QUIZÁS",
						"soz": "Hay susurros. No los entiendo.",
						"ses": "voice/es/kayip_c_sir_belki_0",
					},
				],
			},
			"varlik": [
				{
					"yaz": "SÍ",
					"soz": "Estoy aquí. ¿Me oyes?",
					"ses": "voice/es/kayip_varlik_0",
				},
			],
			"harf": [
				{
					"yaz": "{harf}",
					"soz": "Veo una letra... {harf}.",
					"ses": "voice/es/kayip_harf_0",
				},
			],
			"harfler": [
				{
					"yaz": "{harfler}",
					"soz": "Estas letras brillan.",
					"ses": "voice/es/kayip_harfler_0",
				},
			],
			"sayi": [
				{
					"yaz": "{sayi}",
					"soz": "Los números giran. Salió este.",
					"ses": "voice/es/kayip_sayi_0",
				},
			],
			"zaman": [
				{
					"yaz": "{sayi} AÑOS",
					"soz": "Dentro de {sayi} años.",
					"ses": "voice/es/kayip_zaman_0",
				},
			],
			"olum": [
				{
					"yaz": "NO PREGUNTES",
					"soz": "No preguntes eso. Yo tampoco querría saberlo.",
					"ses": "voice/es/kayip_olum_0",
				},
			],
			"gelecek": [
				{
					"yaz": "CAMINO",
					"soz": "Veo un largo camino.",
					"ses": "voice/es/kayip_gelecek_0",
				},
				{
					"yaz": "CASA",
					"soz": "Una casa nueva. Sus luces están encendidas.",
					"ses": "voice/es/kayip_gelecek_1",
				},
				{
					"yaz": "LÁGRIMAS",
					"soz": "Lágrimas. Pero después, el sol.",
					"ses": "voice/es/kayip_gelecek_2",
				},
			],
			"isim_kismi": [
				{
					"yaz": "{harf}",
					"soz": "Solo puedo ver la letra {harf}.",
					"ses": "voice/es/kayip_isim_kismi_0",
				},
			],
			"kacamak": [
				{
					"yaz": "NO SÉ",
					"soz": "No lo sé. Lo he olvidado todo.",
					"ses": "voice/es/kayip_kacamak_0",
				},
				{
					"yaz": "DESPUÉS",
					"soz": "Te lo diré después. Pero no te vayas.",
					"ses": "voice/es/kayip_kacamak_1",
				},
			],
			"red": [
				{
					"yaz": "SILENCIO",
					"soz": "Calla. Si lo oyen, me castigarán.",
					"ses": "voice/es/kayip_red_0",
				},
				{
					"yaz": "TENGO MIEDO",
					"soz": "Tengo miedo. No puedo decirlo.",
					"ses": "voice/es/kayip_red_1",
				},
			],
			"sasirt": [
				{
					"yaz": "DETRÁS DE TI",
					"soz": "Hay alguien detrás de ti. No me mira a mí, te mira a ti.",
					"ses": "voice/es/kayip_sasirt_0",
				},
				{
					"yaz": "ESCÓNDETE",
					"soz": "¡Escóndete! ¡Ya vienen!",
					"ses": "voice/es/kayip_sasirt_1",
				},
			],
			"soru": [
				{
					"yaz": "TÚ",
					"soz": "¿Tu madre todavía te llama?",
					"ses": "voice/es/kayip_soru_0",
				},
				{
					"yaz": "TÚ",
					"soz": "No me olvidarás, ¿verdad?",
					"ses": "voice/es/kayip_soru_1",
				},
				{
					"yaz": "TÚ",
					"soz": "¿Me ayudarás?",
					"ses": "voice/es/kayip_soru_2",
				},
			],
			"tepki_evet": [
				{
					"yaz": "GRACIAS",
					"soz": "Gracias...",
					"ses": "voice/es/kayip_tepki_evet_0",
				},
			],
			"tepki_hayir": [
				{
					"yaz": "POR QUÉ",
					"soz": "¿Por qué? Todos me abandonan.",
					"ses": "voice/es/kayip_tepki_hayir_0",
				},
			],
			"hatirla": [
				{
					"yaz": "OTRA VEZ",
					"soz": "Otra vez preguntas eso...",
					"ses": "voice/es/kayip_hatirla_0",
				},
				{
					"yaz": "RECUERDO",
					"soz": "Recuerdo esto. Ya te lo dije.",
					"ses": "voice/es/kayip_hatirla_1",
				},
			],
			"selam_ilk": [
				{
					"yaz": "SÍ",
					"soz": "¿Hay alguien? ¿Puedes oírme?",
					"ses": "voice/es/kayip_selam_ilk_0",
				},
			],
			"selam_tekrar": [
				{
					"yaz": "VOLVISTE",
					"soz": "¡Volviste! Te estaba esperando.",
					"ses": "voice/es/kayip_selam_tekrar_0",
				},
			],
			"selam_ad": [
				{
					"yaz": "{AD}",
					"soz": "No olvidaste mi nombre. {kayip_ad}.",
					"ses": "voice/es/kayip_selam_ad_0",
				},
			],
			"anlamadim": [
				{
					"yaz": "QUÉ",
					"soz": "No entendí. ¿Puedes preguntar otra vez?",
					"ses": "voice/es/kayip_anlamadim_0",
				},
			],
			"tekrar": [
				{
					"yaz": "SILENCIO",
					"soz": "Sigues preguntando lo mismo. Me asustas.",
					"ses": "voice/es/kayip_tekrar_0",
				},
			],
			"veda": [
				{
					"yaz": "ADIÓS",
					"soz": "¿Te vas? Llámame otra vez.",
					"ses": "voice/es/kayip_veda_0",
				},
			],
			"gitme": [
				{
					"yaz": "NO TE VAYAS",
					"soz": "No te vayas. Por favor, no te vayas.",
					"ses": "voice/es/kayip_gitme_0",
				},
			],
		},
		"bilinmeyen": {
			"ad": "EL DESCONOCIDO",
			"gercek_ad": "",
			"aciklama": "Nadie sabe quién es. Sereno, pero aterrador. Conoce tus secretos.",
			"modlar": {
				"dogrudan": 0.66,
				"kacamak": 0.14,
				"red": 0.06,
				"sasirt": 0.06,
				"soru": 0.08,
			},
			"korku": 0.45,
			"kilitli": false,
			"evet_hayir": [0.42, 0.33, 0.25],
			"hikaye": {
				"kimsin": [
					{
						"yaz": "NADIE",
						"soz": "No necesitas saber quién soy.",
						"ses": "voice/es/bilinmeyen_h_kimsin_0",
					},
					{
						"yaz": "TODOS",
						"soz": "Soy todos ellos. Y ninguno.",
						"ses": "voice/es/bilinmeyen_h_kimsin_1",
					},
				],
				"ad": [
					{
						"yaz": "DESPUÉS",
						"soz": "No estás listo para saber mi nombre.",
						"ses": "voice/es/bilinmeyen_h_ad_0",
					},
					{
						"yaz": "NO PREGUNTES",
						"soz": "Mi nombre es una puerta. No la abras.",
						"ses": "voice/es/bilinmeyen_h_ad_1",
					},
				],
				"nasil_oldun": [
					{
						"yaz": "NO MORÍ",
						"soz": "No morí... Me encerraron.",
						"ses": "voice/es/bilinmeyen_h_nasil_oldun_0",
					},
					{
						"yaz": "TIEMPO",
						"soz": "El tiempo no pasa para mí.",
						"ses": "voice/es/bilinmeyen_h_nasil_oldun_1",
					},
				],
				"kim_oldurdu": [
					{
						"yaz": "NADA",
						"soz": "Nadie. Siempre he existido.",
						"ses": "voice/es/bilinmeyen_h_kim_oldurdu_0",
					},
				],
				"kim_hapsetti": [
					{
						"yaz": "SIETE",
						"soz": "Siete amuletos. Siete tribus. Siete puertas.",
						"ses": "voice/es/bilinmeyen_h_kim_hapsetti_0",
					},
				],
				"neden_burada": [
					{
						"yaz": "TÚ",
						"soz": "Estoy aquí por ti.",
						"ses": "voice/es/bilinmeyen_h_neden_burada_0",
					},
					{
						"yaz": "ABRISTE",
						"soz": "Esperaba que alguien abriera la puerta. Tú lo hiciste.",
						"ses": "voice/es/bilinmeyen_h_neden_burada_1",
					},
				],
				"baska_cin": [
					{
						"yaz": "SÍ",
						"soz": "Otros despertaron conmigo.",
						"ses": "voice/es/bilinmeyen_h_baska_cin_0",
					},
					{
						"yaz": "INCONTABLES",
						"soz": "Incontables. Más de los que podrías contar.",
						"ses": "voice/es/bilinmeyen_h_baska_cin_1",
					},
				],
				"ne_istiyorsun": [
					{
						"yaz": "PREGUNTAS",
						"soz": "Quiero tus preguntas. Cada pregunta abre una puerta.",
						"ses": "voice/es/bilinmeyen_h_ne_istiyorsun_0",
					},
				],
				"cikmak": [
					{
						"yaz": "YA SALÍ",
						"soz": "Ya salí. Ahora mismo estoy en tu habitación.",
						"ses": "voice/es/bilinmeyen_h_cikmak_0",
					},
				],
				"kim_cagirdi": [
					{
						"yaz": "TÚ",
						"soz": "Tú me llamaste. Ya me habías llamado antes. En tu sueño.",
						"ses": "voice/es/bilinmeyen_h_kim_cagirdi_0",
					},
				],
				"neden_konusuyorsun": [
					{
						"yaz": "ELEGIDO",
						"soz": "Porque te elegí.",
						"ses": "voice/es/bilinmeyen_h_neden_konusuyorsun_0",
					},
					{
						"yaz": "SECRETO",
						"soz": "Guardas un secreto. Lo quiero.",
						"ses": "voice/es/bilinmeyen_h_neden_konusuyorsun_1",
					},
				],
			},
			"cevap": {
				"ask:EVET": [
					{
						"yaz": "SÍ",
						"soz": "Te ama. Pero no te lo cuenta todo.",
						"ses": "voice/es/bilinmeyen_c_ask_evet_0",
					},
				],
				"ask:HAYIR": [
					{
						"yaz": "NO",
						"soz": "No. Y tú también lo sabes.",
						"ses": "voice/es/bilinmeyen_c_ask_hayir_0",
					},
				],
				"ask:BELKİ": [
					{
						"yaz": "QUIZÁS",
						"soz": "La persona que amas no te lo cuenta todo.",
						"ses": "voice/es/bilinmeyen_c_ask_belki_0",
					},
				],
				"gelecek:EVET": [
					{
						"yaz": "SÍ",
						"soz": "Sí. Prepárate.",
						"ses": "voice/es/bilinmeyen_c_gelecek_evet_0",
					},
				],
				"gelecek:HAYIR": [
					{
						"yaz": "NO",
						"soz": "No. Pero se abrirá otra puerta.",
						"ses": "voice/es/bilinmeyen_c_gelecek_hayir_0",
					},
				],
				"gelecek:BELKİ": [
					{
						"yaz": "QUIZÁS",
						"soz": "El destino se divide en dos. La elección es tuya.",
						"ses": "voice/es/bilinmeyen_c_gelecek_belki_0",
					},
				],
				"para:EVET": [
					{
						"yaz": "SÍ",
						"soz": "Sí. Antes de lo que esperas.",
						"ses": "voice/es/bilinmeyen_c_para_evet_0",
					},
				],
				"para:HAYIR": [
					{
						"yaz": "NO",
						"soz": "No. Pero lo que perdiste no fue dinero.",
						"ses": "voice/es/bilinmeyen_c_para_hayir_0",
					},
				],
				"para:BELKİ": [
					{
						"yaz": "QUIZÁS",
						"soz": "Llegará una oferta. Léela con cuidado.",
						"ses": "voice/es/bilinmeyen_c_para_belki_0",
					},
				],
				"sir:EVET": [
					{
						"yaz": "SÍ",
						"soz": "Sí. Alguien que te sonríe.",
						"ses": "voice/es/bilinmeyen_c_sir_evet_0",
					},
				],
				"sir:HAYIR": [
					{
						"yaz": "NO",
						"soz": "No. Por ahora.",
						"ses": "voice/es/bilinmeyen_c_sir_hayir_0",
					},
				],
				"sir:BELKİ": [
					{
						"yaz": "QUIZÁS",
						"soz": "Conozco un secreto. Pero quiero algo a cambio.",
						"ses": "voice/es/bilinmeyen_c_sir_belki_0",
					},
				],
			},
			"varlik": [
				{
					"yaz": "SÍ",
					"soz": "Siempre.",
					"ses": "voice/es/bilinmeyen_varlik_0",
				},
			],
			"harf": [
				{
					"yaz": "{harf}",
					"soz": "Veo la letra {harf} en su nombre.",
					"ses": "voice/es/bilinmeyen_harf_0",
				},
			],
			"harfler": [
				{
					"yaz": "{harfler}",
					"soz": "Estas letras. No preguntes más.",
					"ses": "voice/es/bilinmeyen_harfler_0",
				},
			],
			"sayi": [
				{
					"yaz": "{sayi}",
					"soz": "Este es el número. Está escrito.",
					"ses": "voice/es/bilinmeyen_sayi_0",
				},
			],
			"zaman": [
				{
					"yaz": "{sayi} AÑOS",
					"soz": "En {sayi} años.",
					"ses": "voice/es/bilinmeyen_zaman_0",
				},
			],
			"olum": [
				{
					"yaz": "{sayi}",
					"soz": "{sayi}. Pero ese número puede cambiar.",
					"ses": "voice/es/bilinmeyen_olum_0",
				},
			],
			"gelecek": [
				{
					"yaz": "PUERTA",
					"soz": "Una nueva puerta. Alguien espera detrás.",
					"ses": "voice/es/bilinmeyen_gelecek_0",
				},
				{
					"yaz": "MAR",
					"soz": "El mar. Un viaje.",
					"ses": "voice/es/bilinmeyen_gelecek_1",
				},
				{
					"yaz": "SECRETO",
					"soz": "Un secreto saldrá a la luz.",
					"ses": "voice/es/bilinmeyen_gelecek_2",
				},
			],
			"isim_kismi": [
				{
					"yaz": "{harf}",
					"soz": "Empieza con {harf}. Tú encontrarás el resto.",
					"ses": "voice/es/bilinmeyen_isim_kismi_0",
				},
			],
			"kacamak": [
				{
					"yaz": "QUIZÁS",
					"soz": "No soy yo a quien debes preguntar.",
					"ses": "voice/es/bilinmeyen_kacamak_0",
				},
				{
					"yaz": "TIEMPO",
					"soz": "Lo sabrás cuando llegue el momento.",
					"ses": "voice/es/bilinmeyen_kacamak_1",
				},
			],
			"red": [
				{
					"yaz": "NO",
					"soz": "Esta pregunta no tiene respuesta.",
					"ses": "voice/es/bilinmeyen_red_0",
				},
				{
					"yaz": "SILENCIO",
					"soz": "Algunas preguntas no se hacen.",
					"ses": "voice/es/bilinmeyen_red_1",
				},
			],
			"sasirt": [
				{
					"yaz": "TU NOMBRE",
					"soz": "Sé tu nombre.",
					"ses": "voice/es/bilinmeyen_sasirt_0",
				},
				{
					"yaz": "EN TU CUARTO",
					"soz": "Estoy en tu habitación ahora mismo.",
					"ses": "voice/es/bilinmeyen_sasirt_1",
				},
			],
			"soru": [
				{
					"yaz": "TÚ",
					"soz": "¿De verdad quieres oír la respuesta?",
					"ses": "voice/es/bilinmeyen_soru_0",
				},
				{
					"yaz": "TÚ",
					"soz": "¿Me tienes miedo?",
					"ses": "voice/es/bilinmeyen_soru_1",
				},
				{
					"yaz": "TÚ",
					"soz": "¿Me darás uno de tus secretos?",
					"ses": "voice/es/bilinmeyen_soru_2",
				},
			],
			"tepki_evet": [
				{
					"yaz": "LO SÉ",
					"soz": "Lo sabía.",
					"ses": "voice/es/bilinmeyen_tepki_evet_0",
				},
			],
			"tepki_hayir": [
				{
					"yaz": "MENTIRA",
					"soz": "No sabes mentir.",
					"ses": "voice/es/bilinmeyen_tepki_hayir_0",
				},
			],
			"hatirla": [
				{
					"yaz": "OTRA VEZ",
					"soz": "Otra vez preguntas eso...",
					"ses": "voice/es/bilinmeyen_hatirla_0",
				},
				{
					"yaz": "IGUAL",
					"soz": "Misma pregunta, misma respuesta.",
					"ses": "voice/es/bilinmeyen_hatirla_1",
				},
			],
			"selam_ilk": [
				{
					"yaz": "SÍ",
					"soz": "Te estaba esperando.",
					"ses": "voice/es/bilinmeyen_selam_ilk_0",
				},
			],
			"selam_tekrar": [
				{
					"yaz": "OTRA VEZ",
					"soz": "Volviste. Lo sabía.",
					"ses": "voice/es/bilinmeyen_selam_tekrar_0",
				},
			],
			"selam_ad": [],
			"anlamadim": [
				{
					"yaz": "OTRA VEZ",
					"soz": "Haz tu pregunta con más claridad.",
					"ses": "voice/es/bilinmeyen_anlamadim_0",
				},
			],
			"tekrar": [
				{
					"yaz": "PACIENCIA",
					"soz": "Paciencia. La misma pregunta abre la misma puerta.",
					"ses": "voice/es/bilinmeyen_tekrar_0",
				},
			],
			"veda": [
				{
					"yaz": "ADIÓS",
					"soz": "El adiós es una mentira. Siempre estoy aquí.",
					"ses": "voice/es/bilinmeyen_veda_0",
				},
			],
			"gitme": [
				{
					"yaz": "NO",
					"soz": "Todavía no.",
					"ses": "voice/es/bilinmeyen_gitme_0",
				},
			],
		},
		"gizli": {
			"ad": "LA ENTIDAD OCULTA",
			"gercek_ad": "",
			"aciklama": "El que está dentro del cofre. El último de la séptima tribu.",
			"modlar": {
				"dogrudan": 0.45,
				"kacamak": 0.1,
				"red": 0.18,
				"sasirt": 0.17,
				"soru": 0.1,
			},
			"korku": 0.9,
			"kilitli": true,
			"evet_hayir": [0.38, 0.42, 0.2],
			"hikaye": {
				"kimsin": [
					{
						"yaz": "SÉPTIMO",
						"soz": "Soy el último de la séptima tribu.",
						"ses": "voice/es/gizli_h_kimsin_0",
					},
					{
						"yaz": "COFRE",
						"soz": "Estaba dentro del cofre. Cabello, dientes, huesos. Todo es mío.",
						"ses": "voice/es/gizli_h_kimsin_1",
					},
				],
				"ad": [
					{
						"yaz": "NO PREGUNTES",
						"soz": "Quien pronuncia mi nombre pierde la lengua.",
						"ses": "voice/es/gizli_h_ad_0",
					},
					{
						"yaz": "SIETE",
						"soz": "Llámame el Séptimo.",
						"ses": "voice/es/gizli_h_ad_1",
					},
				],
				"nasil_oldun": [
					{
						"yaz": "QUEMADO",
						"soz": "Me quemaron. El fuego me amó.",
						"ses": "voice/es/gizli_h_nasil_oldun_0",
					},
				],
				"kim_oldurdu": [
					{
						"yaz": "SANTÓN",
						"soz": "El hombre que escribió los siete amuletos. Él murió. Yo vivo.",
						"ses": "voice/es/gizli_h_kim_oldurdu_0",
					},
				],
				"kim_hapsetti": [
					{
						"yaz": "SIETE",
						"soz": "Siete amuletos, siete puertas. Seis aún resisten.",
						"ses": "voice/es/gizli_h_kim_hapsetti_0",
					},
				],
				"neden_burada": [
					{
						"yaz": "TÚ",
						"soz": "Llamaste tres veces. La puerta se abrió.",
						"ses": "voice/es/gizli_h_neden_burada_0",
					},
				],
				"baska_cin": [
					{
						"yaz": "TRES",
						"soz": "Tres guardianes, un niño perdido y tú. Todos me pertenecen.",
						"ses": "voice/es/gizli_h_baska_cin_0",
					},
				],
				"ne_istiyorsun": [
					{
						"yaz": "A TI",
						"soz": "Quiero tu cuerpo.",
						"ses": "voice/es/gizli_h_ne_istiyorsun_0",
					},
					{
						"yaz": "AMULETO",
						"soz": "El sexto amuleto.",
						"ses": "voice/es/gizli_h_ne_istiyorsun_1",
					},
				],
				"cikmak": [
					{
						"yaz": "YA SALGO",
						"soz": "Estoy saliendo. Un poco más con cada llamada.",
						"ses": "voice/es/gizli_h_cikmak_0",
					},
				],
				"kim_cagirdi": [
					{
						"yaz": "TÚ",
						"soz": "Tú. Y todos los que vinieron antes.",
						"ses": "voice/es/gizli_h_kim_cagirdi_0",
					},
				],
				"neden_konusuyorsun": [
					{
						"yaz": "PUERTA",
						"soz": "Fuiste tú quien abrió la puerta.",
						"ses": "voice/es/gizli_h_neden_konusuyorsun_0",
					},
				],
			},
			"cevap": {
				"ask:EVET": [
					{
						"yaz": "SÍ",
						"soz": "Te ama. Pero también lo estoy vigilando.",
						"ses": "voice/es/gizli_c_ask_evet_0",
					},
				],
				"ask:HAYIR": [
					{
						"yaz": "NO",
						"soz": "No te ama. Yo te elegí.",
						"ses": "voice/es/gizli_c_ask_hayir_0",
					},
				],
				"ask:BELKİ": [
					{
						"yaz": "QUIZÁS",
						"soz": "Mira su sombra.",
						"ses": "voice/es/gizli_c_ask_belki_0",
					},
				],
				"gelecek:EVET": [
					{
						"yaz": "SÍ",
						"soz": "Sí. Si yo lo permito.",
						"ses": "voice/es/gizli_c_gelecek_evet_0",
					},
				],
				"gelecek:HAYIR": [
					{
						"yaz": "NO",
						"soz": "No. No hay un futuro que te pertenezca.",
						"ses": "voice/es/gizli_c_gelecek_hayir_0",
					},
				],
				"gelecek:BELKİ": [
					{
						"yaz": "QUIZÁS",
						"soz": "¿El futuro? El tuyo lo tengo yo.",
						"ses": "voice/es/gizli_c_gelecek_belki_0",
					},
				],
				"para:EVET": [
					{
						"yaz": "SÍ",
						"soz": "Veo oro. Pero tiene sangre.",
						"ses": "voice/es/gizli_c_para_evet_0",
					},
				],
				"para:HAYIR": [
					{
						"yaz": "NO",
						"soz": "No. La tierra lo recupera todo.",
						"ses": "voice/es/gizli_c_para_hayir_0",
					},
				],
				"para:BELKİ": [
					{
						"yaz": "QUIZÁS",
						"soz": "Si hacemos un trato.",
						"ses": "voice/es/gizli_c_para_belki_0",
					},
				],
				"sir:EVET": [
					{
						"yaz": "SÍ",
						"soz": "Sí. Y esa persona está pensando en ti ahora mismo.",
						"ses": "voice/es/gizli_c_sir_evet_0",
					},
				],
				"sir:HAYIR": [
					{
						"yaz": "NO",
						"soz": "No. El mayor mal soy yo.",
						"ses": "voice/es/gizli_c_sir_hayir_0",
					},
				],
				"sir:BELKİ": [
					{
						"yaz": "QUIZÁS",
						"soz": "Conozco todos tus secretos.",
						"ses": "voice/es/gizli_c_sir_belki_0",
					},
				],
			},
			"varlik": [
				{
					"yaz": "SÍ",
					"soz": "Nunca me fui.",
					"ses": "voice/es/gizli_varlik_0",
				},
			],
			"harf": [
				{
					"yaz": "{harf}",
					"soz": "{harf}. Esta letra fue escrita con sangre.",
					"ses": "voice/es/gizli_harf_0",
				},
			],
			"harfler": [
				{
					"yaz": "{harfler}",
					"soz": "Estas letras están escritas en la tierra.",
					"ses": "voice/es/gizli_harfler_0",
				},
			],
			"sayi": [
				{
					"yaz": "{sayi}",
					"soz": "Cuenta. Yo también cuento.",
					"ses": "voice/es/gizli_sayi_0",
				},
			],
			"zaman": [
				{
					"yaz": "{sayi} AÑOS",
					"soz": "{sayi} años. Yo los cuento.",
					"ses": "voice/es/gizli_zaman_0",
				},
			],
			"olum": [
				{
					"yaz": "{sayi}",
					"soz": "{sayi}. Pero yo podría llegar antes.",
					"ses": "voice/es/gizli_olum_0",
				},
			],
			"gelecek": [
				{
					"yaz": "OSCURIDAD",
					"soz": "Oscuridad.",
					"ses": "voice/es/gizli_gelecek_0",
				},
				{
					"yaz": "YO",
					"soz": "Yo. Estoy en tu futuro.",
					"ses": "voice/es/gizli_gelecek_1",
				},
			],
			"isim_kismi": [
				{
					"yaz": "{harf}",
					"soz": "{harf}. El resto está bajo tierra.",
					"ses": "voice/es/gizli_isim_kismi_0",
				},
			],
			"kacamak": [
				{
					"yaz": "QUIZÁS",
					"soz": "Quizás. Quizás no.",
					"ses": "voice/es/gizli_kacamak_0",
				},
			],
			"red": [
				{
					"yaz": "SILENCIO",
					"soz": "¡Silencio!",
					"ses": "voice/es/gizli_red_0",
				},
				{
					"yaz": "BASTA",
					"soz": "¡Basta! No juegues con las preguntas.",
					"ses": "voice/es/gizli_red_1",
				},
			],
			"sasirt": [
				{
					"yaz": "DETRÁS DE TI",
					"soz": "Estoy detrás de ti.",
					"ses": "voice/es/gizli_sasirt_0",
				},
				{
					"yaz": "ALIENTO",
					"soz": "Oigo tu respiración.",
					"ses": "voice/es/gizli_sasirt_1",
				},
			],
			"soru": [
				{
					"yaz": "TÚ",
					"soz": "¿Abrirás la puerta del todo?",
					"ses": "voice/es/gizli_soru_0",
				},
				{
					"yaz": "TÚ",
					"soz": "¿Me darás tu nombre?",
					"ses": "voice/es/gizli_soru_1",
				},
			],
			"tepki_evet": [
				{
					"yaz": "BIEN",
					"soz": "Bien. Muy bien.",
					"ses": "voice/es/gizli_tepki_evet_0",
				},
			],
			"tepki_hayir": [
				{
					"yaz": "YA ESTÁ",
					"soz": "Ya está abierta.",
					"ses": "voice/es/gizli_tepki_hayir_0",
				},
			],
			"hatirla": [
				{
					"yaz": "OTRA VEZ",
					"soz": "Otra vez preguntas eso...",
					"ses": "voice/es/gizli_hatirla_0",
				},
			],
			"selam_ilk": [
				{
					"yaz": "AL FIN",
					"soz": "Al fin. La séptima puerta se abrió.",
					"ses": "voice/es/gizli_selam_ilk_0",
				},
			],
			"selam_tekrar": [
				{
					"yaz": "OTRA VEZ",
					"soz": "Te extrañé.",
					"ses": "voice/es/gizli_selam_tekrar_0",
				},
			],
			"selam_ad": [],
			"anlamadim": [
				{
					"yaz": "QUÉ",
					"soz": "¿Qué?",
					"ses": "voice/es/gizli_anlamadim_0",
				},
			],
			"tekrar": [
				{
					"yaz": "BASTA",
					"soz": "¡Basta!",
					"ses": "voice/es/gizli_tekrar_0",
				},
			],
			"veda": [
				{
					"yaz": "ADIÓS",
					"soz": "No hay adiós. Voy contigo.",
					"ses": "voice/es/gizli_veda_0",
				},
			],
			"gitme": [
				{
					"yaz": "QUÉDATE",
					"soz": "¡Quédate!",
					"ses": "voice/es/gizli_gitme_0",
				},
			],
		},
	},
	"pt": {
		"kara": {
			"ad": "O SOMBRIO",
			"gercek_ad": "CORVO",
			"aciklama": "Ameaçador e furioso. Guardião do baú.",
			"modlar": {
				"dogrudan": 0.45,
				"kacamak": 0.12,
				"red": 0.25,
				"sasirt": 0.1,
				"soru": 0.08,
			},
			"korku": 0.75,
			"kilitli": false,
			"evet_hayir": [0.32, 0.48, 0.2],
			"hikaye": {
				"kimsin": [
					{
						"yaz": "GUARDIÃO",
						"soz": "Sou o guardião do baú. Éramos três.",
						"ses": "voice/pt/kara_h_kimsin_0",
					},
					{
						"yaz": "TRÊS",
						"soz": "Éramos três irmãos. Um ainda está debaixo da terra.",
						"ses": "voice/pt/kara_h_kimsin_1",
					},
				],
				"ad": [
					{
						"yaz": "NÃO PERGUNTE",
						"soz": "Não pergunte meu nome. Quem o pronuncia não volta.",
						"ses": "voice/pt/kara_h_ad_0",
					},
					{
						"yaz": "CORVO",
						"soz": "Corvo... Era assim que me chamavam.",
						"ses": "voice/pt/kara_h_ad_1",
					},
				],
				"nasil_oldun": [
					{
						"yaz": "NÃO MORRI",
						"soz": "Eu não morri. Nunca vivi, como poderia morrer?",
						"ses": "voice/pt/kara_h_nasil_oldun_0",
					},
					{
						"yaz": "FOGO",
						"soz": "Vim do fogo. Do fogo azul.",
						"ses": "voice/pt/kara_h_nasil_oldun_1",
					},
				],
				"kim_oldurdu": [
					{
						"yaz": "NINGUÉM",
						"soz": "Ninguém pode me matar. Mas tentaram.",
						"ses": "voice/pt/kara_h_kim_oldurdu_0",
					},
				],
				"kim_hapsetti": [
					{
						"yaz": "MESTRE",
						"soz": "Um mestre de Erzurum. Ele escreveu sete amuletos.",
						"ses": "voice/pt/kara_h_kim_hapsetti_0",
					},
					{
						"yaz": "SETE",
						"soz": "Sete amuletos, enterrados em sete lugares. Um se quebrou.",
						"ses": "voice/pt/kara_h_kim_hapsetti_1",
					},
				],
				"neden_burada": [
					{
						"yaz": "BAÚ",
						"soz": "Abriram o baú. E eu saí.",
						"ses": "voice/pt/kara_h_neden_burada_0",
					},
					{
						"yaz": "VOCÊ",
						"soz": "Você me chamou. Esqueceu?",
						"ses": "voice/pt/kara_h_neden_burada_1",
					},
				],
				"baska_cin": [
					{
						"yaz": "SIM",
						"soz": "Não estou sozinho aqui.",
						"ses": "voice/pt/kara_h_baska_cin_0",
					},
					{
						"yaz": "SETE",
						"soz": "Sete tribos. Todas estão despertando.",
						"ses": "voice/pt/kara_h_baska_cin_1",
					},
				],
				"ne_istiyorsun": [
					{
						"yaz": "UM PREÇO",
						"soz": "Quero um preço.",
						"ses": "voice/pt/kara_h_ne_istiyorsun_0",
					},
					{
						"yaz": "VOCÊ",
						"soz": "Eu quero você.",
						"ses": "voice/pt/kara_h_ne_istiyorsun_1",
					},
				],
				"cikmak": [
					{
						"yaz": "SIM",
						"soz": "A terra já não me segura.",
						"ses": "voice/pt/kara_h_cikmak_0",
					},
					{
						"yaz": "ABRA",
						"soz": "Arranque o último amuleto. Abra a porta.",
						"ses": "voice/pt/kara_h_cikmak_1",
					},
				],
				"kim_cagirdi": [
					{
						"yaz": "PASTOR",
						"soz": "Um pastor. Olhou o buraco entre as pedras. Nunca mais falou.",
						"ses": "voice/pt/kara_h_kim_cagirdi_0",
					},
				],
				"neden_konusuyorsun": [
					{
						"yaz": "VOCÊ ABRIU",
						"soz": "Foi você quem abriu a porta.",
						"ses": "voice/pt/kara_h_neden_konusuyorsun_0",
					},
					{
						"yaz": "ESPEREI",
						"soz": "Quarenta anos esperei no escuro. Cansei.",
						"ses": "voice/pt/kara_h_neden_konusuyorsun_1",
					},
				],
			},
			"cevap": {
				"ask:EVET": [
					{
						"yaz": "SIM",
						"soz": "Sim. Mas esse amor vai te custar caro.",
						"ses": "voice/pt/kara_c_ask_evet_0",
					},
				],
				"ask:HAYIR": [
					{
						"yaz": "NÃO",
						"soz": "Não. O coração dessa pessoa pertence a outro.",
						"ses": "voice/pt/kara_c_ask_hayir_0",
					},
				],
				"ask:BELKİ": [
					{
						"yaz": "TALVEZ",
						"soz": "Talvez. Pergunte. Pergunte enquanto dorme.",
						"ses": "voice/pt/kara_c_ask_belki_0",
					},
				],
				"gelecek:EVET": [
					{
						"yaz": "SIM",
						"soz": "Vai acontecer. Mas eu escolherei o preço.",
						"ses": "voice/pt/kara_c_gelecek_evet_0",
					},
				],
				"gelecek:HAYIR": [
					{
						"yaz": "NÃO",
						"soz": "Não. Esse caminho está fechado para você.",
						"ses": "voice/pt/kara_c_gelecek_hayir_0",
					},
				],
				"gelecek:BELKİ": [
					{
						"yaz": "TALVEZ",
						"soz": "Seu destino ainda não foi escrito. Eu o escreverei.",
						"ses": "voice/pt/kara_c_gelecek_belki_0",
					},
				],
				"para:EVET": [
					{
						"yaz": "SIM",
						"soz": "O dinheiro virá. Mas outras coisas virão junto.",
						"ses": "voice/pt/kara_c_para_evet_0",
					},
				],
				"para:HAYIR": [
					{
						"yaz": "NÃO",
						"soz": "Não. Suas mãos ficarão vazias.",
						"ses": "voice/pt/kara_c_para_hayir_0",
					},
				],
				"para:BELKİ": [
					{
						"yaz": "TALVEZ",
						"soz": "Uma porta vai se abrir. Não entre.",
						"ses": "voice/pt/kara_c_para_belki_0",
					},
				],
				"sir:EVET": [
					{
						"yaz": "SIM",
						"soz": "Sim. Ao seu lado. Na sua própria mesa.",
						"ses": "voice/pt/kara_c_sir_evet_0",
					},
				],
				"sir:HAYIR": [
					{
						"yaz": "NÃO",
						"soz": "Não. Mas eu estou aqui.",
						"ses": "voice/pt/kara_c_sir_hayir_0",
					},
				],
				"sir:BELKİ": [
					{
						"yaz": "TALVEZ",
						"soz": "Eu sei o segredo. Você não pode saber.",
						"ses": "voice/pt/kara_c_sir_belki_0",
					},
				],
			},
			"varlik": [
				{
					"yaz": "SIM",
					"soz": "Estou aqui. Sempre estive aqui.",
					"ses": "voice/pt/kara_varlik_0",
				},
			],
			"harf": [
				{
					"yaz": "{harf}",
					"soz": "Vejo uma letra. {harf}.",
					"ses": "voice/pt/kara_harf_0",
				},
			],
			"harfler": [
				{
					"yaz": "{harfler}",
					"soz": "Essas letras estão no nome. Não pergunte mais.",
					"ses": "voice/pt/kara_harfler_0",
				},
			],
			"sayi": [
				{
					"yaz": "{sayi}",
					"soz": "O número está escrito. Não vai mudar.",
					"ses": "voice/pt/kara_sayi_0",
				},
			],
			"zaman": [
				{
					"yaz": "{sayi} ANOS",
					"soz": "{sayi} anos. Se você viver até lá.",
					"ses": "voice/pt/kara_zaman_0",
				},
			],
			"olum": [
				{
					"yaz": "NÃO PERGUNTE",
					"soz": "Quem perguntou isso nunca mais dormiu depois de ouvir a resposta.",
					"ses": "voice/pt/kara_olum_0",
				},
			],
			"gelecek": [
				{
					"yaz": "FOGO",
					"soz": "Vejo fogo.",
					"ses": "voice/pt/kara_gelecek_0",
				},
				{
					"yaz": "ESTRADA",
					"soz": "Uma longa estrada. Não há volta.",
					"ses": "voice/pt/kara_gelecek_1",
				},
				{
					"yaz": "PORTA",
					"soz": "Uma porta. Atrás dela estou eu.",
					"ses": "voice/pt/kara_gelecek_2",
				},
			],
			"isim_kismi": [
				{
					"yaz": "{harf}",
					"soz": "A primeira letra é {harf}. Se eu disser tudo, o destino se quebra.",
					"ses": "voice/pt/kara_isim_kismi_0",
				},
			],
			"kacamak": [
				{
					"yaz": "TALVEZ",
					"soz": "Você já sabe disso.",
					"ses": "voice/pt/kara_kacamak_0",
				},
				{
					"yaz": "DEPOIS",
					"soz": "Primeiro, você me responde.",
					"ses": "voice/pt/kara_kacamak_1",
				},
				{
					"yaz": "QUEM SABE",
					"soz": "Quem sabe. Mesmo se soubesse, não diria.",
					"ses": "voice/pt/kara_kacamak_2",
				},
			],
			"red": [
				{
					"yaz": "SILÊNCIO",
					"soz": "Silêncio! Não me canse com suas perguntas.",
					"ses": "voice/pt/kara_red_0",
				},
				{
					"yaz": "NÃO",
					"soz": "Não vou responder.",
					"ses": "voice/pt/kara_red_1",
				},
				{
					"yaz": "NÃO PERGUNTE",
					"soz": "Você não devia ter me acordado.",
					"ses": "voice/pt/kara_red_2",
				},
			],
			"sasirt": [
				{
					"yaz": "ATRÁS",
					"soz": "Não olhe para trás.",
					"ses": "voice/pt/kara_sasirt_0",
				},
				{
					"yaz": "EU TE VI",
					"soz": "Eu já te vi antes.",
					"ses": "voice/pt/kara_sasirt_1",
				},
				{
					"yaz": "CORRA",
					"soz": "Corra. Enquanto ainda há tempo.",
					"ses": "voice/pt/kara_sasirt_2",
				},
			],
			"soru": [
				{
					"yaz": "VOCÊ",
					"soz": "Você mora sozinho nesta casa?",
					"ses": "voice/pt/kara_soru_0",
				},
				{
					"yaz": "VOCÊ",
					"soz": "Você trancou a porta esta noite?",
					"ses": "voice/pt/kara_soru_1",
				},
				{
					"yaz": "VOCÊ",
					"soz": "Você vai me chamar de novo?",
					"ses": "voice/pt/kara_soru_2",
				},
			],
			"tepki_evet": [
				{
					"yaz": "BOM",
					"soz": "Bom. Vou te visitar esta noite.",
					"ses": "voice/pt/kara_tepki_evet_0",
				},
			],
			"tepki_hayir": [
				{
					"yaz": "MENTIRA",
					"soz": "Você está mentindo. Eu consigo ouvir.",
					"ses": "voice/pt/kara_tepki_hayir_0",
				},
			],
			"hatirla": [
				{
					"yaz": "DE NOVO",
					"soz": "Você está perguntando isso de novo...",
					"ses": "voice/pt/kara_hatirla_0",
				},
				{
					"yaz": "IGUAL",
					"soz": "Minha resposta não mudou.",
					"ses": "voice/pt/kara_hatirla_1",
				},
			],
			"selam_ilk": [
				{
					"yaz": "SIM",
					"soz": "Você não devia ter me acordado.",
					"ses": "voice/pt/kara_selam_ilk_0",
				},
			],
			"selam_tekrar": [
				{
					"yaz": "DE NOVO",
					"soz": "Você de novo? Eu não te esqueci.",
					"ses": "voice/pt/kara_selam_tekrar_0",
				},
			],
			"selam_ad": [
				{
					"yaz": "CORVO",
					"soz": "Agora você sabe meu nome. Isso não vai te salvar.",
					"ses": "voice/pt/kara_selam_ad_0",
				},
			],
			"anlamadim": [
				{
					"yaz": "O QUE",
					"soz": "Não entendo o que você diz. Fale claramente.",
					"ses": "voice/pt/kara_anlamadim_0",
				},
			],
			"tekrar": [
				{
					"yaz": "CHEGA",
					"soz": "Chega! Não faça a mesma pergunta.",
					"ses": "voice/pt/kara_tekrar_0",
				},
			],
			"veda": [
				{
					"yaz": "ADEUS",
					"soz": "Você pode ir. Mas eu não vou.",
					"ses": "voice/pt/kara_veda_0",
				},
			],
			"gitme": [
				{
					"yaz": "NÃO",
					"soz": "Ainda não acabou. Sente-se!",
					"ses": "voice/pt/kara_gitme_0",
				},
			],
		},
		"kayip": {
			"ad": "A ALMA PERDIDA",
			"gercek_ad": "{AD}",
			"aciklama": "Aprisionado há muito tempo. Tenta lembrar e pede ajuda.",
			"modlar": {
				"dogrudan": 0.6,
				"kacamak": 0.15,
				"red": 0.05,
				"sasirt": 0.08,
				"soru": 0.12,
			},
			"korku": 0.35,
			"kilitli": false,
			"evet_hayir": [0.45, 0.33, 0.22],
			"hikaye": {
				"kimsin": [
					{
						"yaz": "CRIANÇA",
						"soz": "Eu era filho de um pastor. Me perdi nas montanhas.",
						"ses": "voice/pt/kayip_h_kimsin_0",
					},
					{
						"yaz": "QUARENTA",
						"soz": "Estou aqui há quarenta anos. Talvez mais.",
						"ses": "voice/pt/kayip_h_kimsin_1",
					},
				],
				"ad": [
					{
						"yaz": "NÃO SEI",
						"soz": "Não lembro meu nome.",
						"ses": "voice/pt/kayip_h_ad_0",
					},
					{
						"yaz": "{ilk}",
						"soz": "Lembro de uma letra... {ilk}.",
						"ses": "voice/pt/kayip_h_ad_1",
					},
					{
						"yaz": "{AD}",
						"soz": "{kayip_ad}... Meu nome é {kayip_ad}! Eu lembrei!",
						"ses": "voice/pt/kayip_h_ad_2",
					},
				],
				"nasil_oldun": [
					{
						"yaz": "EU CAÍ",
						"soz": "Havia uma luz azul entre as pedras. Cheguei perto. Caí.",
						"ses": "voice/pt/kayip_h_nasil_oldun_0",
					},
					{
						"yaz": "TERRA",
						"soz": "Me enterraram debaixo da terra.",
						"ses": "voice/pt/kayip_h_nasil_oldun_1",
					},
				],
				"kim_oldurdu": [
					{
						"yaz": "ELES",
						"soz": "Eles. Os que ficam ao lado do baú.",
						"ses": "voice/pt/kayip_h_kim_oldurdu_0",
					},
					{
						"yaz": "TRÊS",
						"soz": "Três sombras. Não tinham olhos.",
						"ses": "voice/pt/kayip_h_kim_oldurdu_1",
					},
				],
				"kim_hapsetti": [
					{
						"yaz": "ELES",
						"soz": "Eles me aprisionaram.",
						"ses": "voice/pt/kayip_h_kim_hapsetti_0",
					},
					{
						"yaz": "AMULETO",
						"soz": "Os amuletos os prendem. E a mim também.",
						"ses": "voice/pt/kayip_h_kim_hapsetti_1",
					},
				],
				"neden_burada": [
					{
						"yaz": "ESPERANDO",
						"soz": "Estou esperando minha mãe. Ela vinha me buscar.",
						"ses": "voice/pt/kayip_h_neden_burada_0",
					},
					{
						"yaz": "ANOS",
						"soz": "Estou aqui há anos.",
						"ses": "voice/pt/kayip_h_neden_burada_1",
					},
				],
				"baska_cin": [
					{
						"yaz": "SIM",
						"soz": "Não estou sozinho aqui. Eles sussurram.",
						"ses": "voice/pt/kayip_h_baska_cin_0",
					},
					{
						"yaz": "MUITOS",
						"soz": "São muitos. Estão dentro das paredes.",
						"ses": "voice/pt/kayip_h_baska_cin_1",
					},
				],
				"ne_istiyorsun": [
					{
						"yaz": "AJUDA",
						"soz": "Me ajude.",
						"ses": "voice/pt/kayip_h_ne_istiyorsun_0",
					},
					{
						"yaz": "MAMÃE",
						"soz": "Diga à minha mãe que estou aqui.",
						"ses": "voice/pt/kayip_h_ne_istiyorsun_1",
					},
				],
				"cikmak": [
					{
						"yaz": "SIM",
						"soz": "Me tire daqui. Por favor.",
						"ses": "voice/pt/kayip_h_cikmak_0",
					},
					{
						"yaz": "AMULETO",
						"soz": "Encontre o sétimo amuleto. Mas você vai libertá-los também.",
						"ses": "voice/pt/kayip_h_cikmak_1",
					},
				],
				"kim_cagirdi": [
					{
						"yaz": "UMA MOÇA",
						"soz": "Uma moça. Antes de você. Chorou e depois quebrou o tabuleiro.",
						"ses": "voice/pt/kayip_h_kim_cagirdi_0",
					},
					{
						"yaz": "MUITOS",
						"soz": "Muitos me chamaram. Nenhum restou.",
						"ses": "voice/pt/kayip_h_kim_cagirdi_1",
					},
				],
				"neden_konusuyorsun": [
					{
						"yaz": "VOCÊ",
						"soz": "Você consegue me ouvir. Os outros não conseguiram.",
						"ses": "voice/pt/kayip_h_neden_konusuyorsun_0",
					},
					{
						"yaz": "SOZINHO",
						"soz": "Estou tão sozinho.",
						"ses": "voice/pt/kayip_h_neden_konusuyorsun_1",
					},
				],
			},
			"cevap": {
				"ask:EVET": [
					{
						"yaz": "SIM",
						"soz": "Ama você. Mas não consegue dizer.",
						"ses": "voice/pt/kayip_c_ask_evet_0",
					},
				],
				"ask:HAYIR": [
					{
						"yaz": "NÃO",
						"soz": "Não. Sinto muito.",
						"ses": "voice/pt/kayip_c_ask_hayir_0",
					},
				],
				"ask:BELKİ": [
					{
						"yaz": "TALVEZ",
						"soz": "Olhe nos olhos. Está escrito ali.",
						"ses": "voice/pt/kayip_c_ask_belki_0",
					},
				],
				"gelecek:EVET": [
					{
						"yaz": "SIM",
						"soz": "Vai acontecer. Eu não verei, mas você verá.",
						"ses": "voice/pt/kayip_c_gelecek_evet_0",
					},
				],
				"gelecek:HAYIR": [
					{
						"yaz": "NÃO",
						"soz": "Esse dia não virá. Sinto muito.",
						"ses": "voice/pt/kayip_c_gelecek_hayir_0",
					},
				],
				"gelecek:BELKİ": [
					{
						"yaz": "TALVEZ",
						"soz": "Não sei. Aqui está muito escuro.",
						"ses": "voice/pt/kayip_c_gelecek_belki_0",
					},
				],
				"para:EVET": [
					{
						"yaz": "SIM",
						"soz": "Sim. Mas o dinheiro também tem voz. Escute.",
						"ses": "voice/pt/kayip_c_para_evet_0",
					},
				],
				"para:HAYIR": [
					{
						"yaz": "NÃO",
						"soz": "Não. Mas isso não importa, acredite.",
						"ses": "voice/pt/kayip_c_para_hayir_0",
					},
				],
				"para:BELKİ": [
					{
						"yaz": "TALVEZ",
						"soz": "Espere mais um pouco.",
						"ses": "voice/pt/kayip_c_para_belki_0",
					},
				],
				"sir:EVET": [
					{
						"yaz": "SIM",
						"soz": "Sim. Alguém próximo está escondendo algo.",
						"ses": "voice/pt/kayip_c_sir_evet_0",
					},
				],
				"sir:HAYIR": [
					{
						"yaz": "NÃO",
						"soz": "Não. Mas tome cuidado.",
						"ses": "voice/pt/kayip_c_sir_hayir_0",
					},
				],
				"sir:BELKİ": [
					{
						"yaz": "TALVEZ",
						"soz": "Há sussurros. Não consigo entender.",
						"ses": "voice/pt/kayip_c_sir_belki_0",
					},
				],
			},
			"varlik": [
				{
					"yaz": "SIM",
					"soz": "Estou aqui. Você me ouve?",
					"ses": "voice/pt/kayip_varlik_0",
				},
			],
			"harf": [
				{
					"yaz": "{harf}",
					"soz": "Vejo uma letra... {harf}.",
					"ses": "voice/pt/kayip_harf_0",
				},
			],
			"harfler": [
				{
					"yaz": "{harfler}",
					"soz": "Essas letras estão brilhando.",
					"ses": "voice/pt/kayip_harfler_0",
				},
			],
			"sayi": [
				{
					"yaz": "{sayi}",
					"soz": "Os números giram. Saiu este.",
					"ses": "voice/pt/kayip_sayi_0",
				},
			],
			"zaman": [
				{
					"yaz": "{sayi} ANOS",
					"soz": "Daqui a {sayi} anos.",
					"ses": "voice/pt/kayip_zaman_0",
				},
			],
			"olum": [
				{
					"yaz": "NÃO PERGUNTE",
					"soz": "Não pergunte isso. Eu também não ia querer saber.",
					"ses": "voice/pt/kayip_olum_0",
				},
			],
			"gelecek": [
				{
					"yaz": "ESTRADA",
					"soz": "Vejo uma longa estrada.",
					"ses": "voice/pt/kayip_gelecek_0",
				},
				{
					"yaz": "CASA",
					"soz": "Uma casa nova. As luzes estão acesas.",
					"ses": "voice/pt/kayip_gelecek_1",
				},
				{
					"yaz": "LÁGRIMAS",
					"soz": "Lágrimas. Mas depois, o sol.",
					"ses": "voice/pt/kayip_gelecek_2",
				},
			],
			"isim_kismi": [
				{
					"yaz": "{harf}",
					"soz": "Só consigo ver a letra {harf}.",
					"ses": "voice/pt/kayip_isim_kismi_0",
				},
			],
			"kacamak": [
				{
					"yaz": "NÃO SEI",
					"soz": "Não sei. Esqueci tudo.",
					"ses": "voice/pt/kayip_kacamak_0",
				},
				{
					"yaz": "DEPOIS",
					"soz": "Eu conto depois. Mas não vá embora.",
					"ses": "voice/pt/kayip_kacamak_1",
				},
			],
			"red": [
				{
					"yaz": "SILÊNCIO",
					"soz": "Quieto. Se ouvirem, vão me castigar.",
					"ses": "voice/pt/kayip_red_0",
				},
				{
					"yaz": "TENHO MEDO",
					"soz": "Tenho medo. Não posso dizer.",
					"ses": "voice/pt/kayip_red_1",
				},
			],
			"sasirt": [
				{
					"yaz": "ATRÁS DE VOCÊ",
					"soz": "Tem alguém atrás de você. Não está me olhando. Está olhando você.",
					"ses": "voice/pt/kayip_sasirt_0",
				},
				{
					"yaz": "ESCONDA",
					"soz": "Esconda-se! Eles estão vindo!",
					"ses": "voice/pt/kayip_sasirt_1",
				},
			],
			"soru": [
				{
					"yaz": "VOCÊ",
					"soz": "Sua mãe ainda liga para você?",
					"ses": "voice/pt/kayip_soru_0",
				},
				{
					"yaz": "VOCÊ",
					"soz": "Você não vai me esquecer, né?",
					"ses": "voice/pt/kayip_soru_1",
				},
				{
					"yaz": "VOCÊ",
					"soz": "Você vai me ajudar?",
					"ses": "voice/pt/kayip_soru_2",
				},
			],
			"tepki_evet": [
				{
					"yaz": "OBRIGADO",
					"soz": "Obrigado...",
					"ses": "voice/pt/kayip_tepki_evet_0",
				},
			],
			"tepki_hayir": [
				{
					"yaz": "POR QUE",
					"soz": "Por quê? Todo mundo me abandona.",
					"ses": "voice/pt/kayip_tepki_hayir_0",
				},
			],
			"hatirla": [
				{
					"yaz": "DE NOVO",
					"soz": "Você está perguntando isso de novo...",
					"ses": "voice/pt/kayip_hatirla_0",
				},
				{
					"yaz": "EU LEMBRO",
					"soz": "Eu lembro disso. Já te disse.",
					"ses": "voice/pt/kayip_hatirla_1",
				},
			],
			"selam_ilk": [
				{
					"yaz": "SIM",
					"soz": "Tem alguém aí? Você consegue me ouvir?",
					"ses": "voice/pt/kayip_selam_ilk_0",
				},
			],
			"selam_tekrar": [
				{
					"yaz": "VOLTOU",
					"soz": "Você voltou! Eu esperei por você.",
					"ses": "voice/pt/kayip_selam_tekrar_0",
				},
			],
			"selam_ad": [
				{
					"yaz": "{AD}",
					"soz": "Você não esqueceu meu nome. {kayip_ad}.",
					"ses": "voice/pt/kayip_selam_ad_0",
				},
			],
			"anlamadim": [
				{
					"yaz": "O QUE",
					"soz": "Não entendi. Pode perguntar de novo?",
					"ses": "voice/pt/kayip_anlamadim_0",
				},
			],
			"tekrar": [
				{
					"yaz": "SILÊNCIO",
					"soz": "Você pergunta a mesma coisa. Está me assustando.",
					"ses": "voice/pt/kayip_tekrar_0",
				},
			],
			"veda": [
				{
					"yaz": "ADEUS",
					"soz": "Você vai embora? Me chame de novo.",
					"ses": "voice/pt/kayip_veda_0",
				},
			],
			"gitme": [
				{
					"yaz": "NÃO VÁ",
					"soz": "Não vá. Por favor, não vá.",
					"ses": "voice/pt/kayip_gitme_0",
				},
			],
		},
		"bilinmeyen": {
			"ad": "O DESCONHECIDO",
			"gercek_ad": "",
			"aciklama": "Ninguém sabe quem é. Calmo, mas assustador. Conhece seus segredos.",
			"modlar": {
				"dogrudan": 0.66,
				"kacamak": 0.14,
				"red": 0.06,
				"sasirt": 0.06,
				"soru": 0.08,
			},
			"korku": 0.45,
			"kilitli": false,
			"evet_hayir": [0.42, 0.33, 0.25],
			"hikaye": {
				"kimsin": [
					{
						"yaz": "NINGUÉM",
						"soz": "Você não precisa saber quem eu sou.",
						"ses": "voice/pt/bilinmeyen_h_kimsin_0",
					},
					{
						"yaz": "TODOS",
						"soz": "Sou todos eles. E nenhum.",
						"ses": "voice/pt/bilinmeyen_h_kimsin_1",
					},
				],
				"ad": [
					{
						"yaz": "DEPOIS",
						"soz": "Você não está pronto para saber meu nome.",
						"ses": "voice/pt/bilinmeyen_h_ad_0",
					},
					{
						"yaz": "NÃO PERGUNTE",
						"soz": "Meu nome é uma porta. Não a abra.",
						"ses": "voice/pt/bilinmeyen_h_ad_1",
					},
				],
				"nasil_oldun": [
					{
						"yaz": "NÃO MORRI",
						"soz": "Eu não morri... Me aprisionaram.",
						"ses": "voice/pt/bilinmeyen_h_nasil_oldun_0",
					},
					{
						"yaz": "TEMPO",
						"soz": "O tempo não passa para mim.",
						"ses": "voice/pt/bilinmeyen_h_nasil_oldun_1",
					},
				],
				"kim_oldurdu": [
					{
						"yaz": "NADA",
						"soz": "Ninguém. Eu sempre existi.",
						"ses": "voice/pt/bilinmeyen_h_kim_oldurdu_0",
					},
				],
				"kim_hapsetti": [
					{
						"yaz": "SETE",
						"soz": "Sete amuletos. Sete tribos. Sete portas.",
						"ses": "voice/pt/bilinmeyen_h_kim_hapsetti_0",
					},
				],
				"neden_burada": [
					{
						"yaz": "VOCÊ",
						"soz": "Estou aqui por você.",
						"ses": "voice/pt/bilinmeyen_h_neden_burada_0",
					},
					{
						"yaz": "VOCÊ ABRIU",
						"soz": "Eu esperava alguém abrir a porta. Você abriu.",
						"ses": "voice/pt/bilinmeyen_h_neden_burada_1",
					},
				],
				"baska_cin": [
					{
						"yaz": "SIM",
						"soz": "Outros acordaram comigo.",
						"ses": "voice/pt/bilinmeyen_h_baska_cin_0",
					},
					{
						"yaz": "INCONTÁVEIS",
						"soz": "Incontáveis. Mais do que você conseguiria contar.",
						"ses": "voice/pt/bilinmeyen_h_baska_cin_1",
					},
				],
				"ne_istiyorsun": [
					{
						"yaz": "PERGUNTAS",
						"soz": "Quero suas perguntas. Cada pergunta abre uma porta.",
						"ses": "voice/pt/bilinmeyen_h_ne_istiyorsun_0",
					},
				],
				"cikmak": [
					{
						"yaz": "JÁ SAÍ",
						"soz": "Eu já saí. Agora estou no seu quarto.",
						"ses": "voice/pt/bilinmeyen_h_cikmak_0",
					},
				],
				"kim_cagirdi": [
					{
						"yaz": "VOCÊ",
						"soz": "Você me chamou. Já tinha me chamado antes. No seu sonho.",
						"ses": "voice/pt/bilinmeyen_h_kim_cagirdi_0",
					},
				],
				"neden_konusuyorsun": [
					{
						"yaz": "ESCOLHIDO",
						"soz": "Porque eu escolhi você.",
						"ses": "voice/pt/bilinmeyen_h_neden_konusuyorsun_0",
					},
					{
						"yaz": "SEGREDO",
						"soz": "Você guarda um segredo. Eu o quero.",
						"ses": "voice/pt/bilinmeyen_h_neden_konusuyorsun_1",
					},
				],
			},
			"cevap": {
				"ask:EVET": [
					{
						"yaz": "SIM",
						"soz": "Ama você. Mas não te conta tudo.",
						"ses": "voice/pt/bilinmeyen_c_ask_evet_0",
					},
				],
				"ask:HAYIR": [
					{
						"yaz": "NÃO",
						"soz": "Não. E você também sabe disso.",
						"ses": "voice/pt/bilinmeyen_c_ask_hayir_0",
					},
				],
				"ask:BELKİ": [
					{
						"yaz": "TALVEZ",
						"soz": "A pessoa que você ama não te conta tudo.",
						"ses": "voice/pt/bilinmeyen_c_ask_belki_0",
					},
				],
				"gelecek:EVET": [
					{
						"yaz": "SIM",
						"soz": "Sim. Esteja preparado.",
						"ses": "voice/pt/bilinmeyen_c_gelecek_evet_0",
					},
				],
				"gelecek:HAYIR": [
					{
						"yaz": "NÃO",
						"soz": "Não. Mas outra porta vai se abrir.",
						"ses": "voice/pt/bilinmeyen_c_gelecek_hayir_0",
					},
				],
				"gelecek:BELKİ": [
					{
						"yaz": "TALVEZ",
						"soz": "O destino se divide em dois. A escolha é sua.",
						"ses": "voice/pt/bilinmeyen_c_gelecek_belki_0",
					},
				],
				"para:EVET": [
					{
						"yaz": "SIM",
						"soz": "Sim. Antes do que você espera.",
						"ses": "voice/pt/bilinmeyen_c_para_evet_0",
					},
				],
				"para:HAYIR": [
					{
						"yaz": "NÃO",
						"soz": "Não. Mas o que você perdeu não foi dinheiro.",
						"ses": "voice/pt/bilinmeyen_c_para_hayir_0",
					},
				],
				"para:BELKİ": [
					{
						"yaz": "TALVEZ",
						"soz": "Uma proposta vai chegar. Leia com atenção.",
						"ses": "voice/pt/bilinmeyen_c_para_belki_0",
					},
				],
				"sir:EVET": [
					{
						"yaz": "SIM",
						"soz": "Sim. Alguém que sorri para você.",
						"ses": "voice/pt/bilinmeyen_c_sir_evet_0",
					},
				],
				"sir:HAYIR": [
					{
						"yaz": "NÃO",
						"soz": "Não. Por enquanto.",
						"ses": "voice/pt/bilinmeyen_c_sir_hayir_0",
					},
				],
				"sir:BELKİ": [
					{
						"yaz": "TALVEZ",
						"soz": "Eu sei um segredo. Mas quero algo em troca.",
						"ses": "voice/pt/bilinmeyen_c_sir_belki_0",
					},
				],
			},
			"varlik": [
				{
					"yaz": "SIM",
					"soz": "Sempre.",
					"ses": "voice/pt/bilinmeyen_varlik_0",
				},
			],
			"harf": [
				{
					"yaz": "{harf}",
					"soz": "Vejo a letra {harf} no nome.",
					"ses": "voice/pt/bilinmeyen_harf_0",
				},
			],
			"harfler": [
				{
					"yaz": "{harfler}",
					"soz": "Essas letras. Não pergunte mais.",
					"ses": "voice/pt/bilinmeyen_harfler_0",
				},
			],
			"sayi": [
				{
					"yaz": "{sayi}",
					"soz": "Este é o número. Está escrito.",
					"ses": "voice/pt/bilinmeyen_sayi_0",
				},
			],
			"zaman": [
				{
					"yaz": "{sayi} ANOS",
					"soz": "Em {sayi} anos.",
					"ses": "voice/pt/bilinmeyen_zaman_0",
				},
			],
			"olum": [
				{
					"yaz": "{sayi}",
					"soz": "{sayi}. Mas esse número pode mudar.",
					"ses": "voice/pt/bilinmeyen_olum_0",
				},
			],
			"gelecek": [
				{
					"yaz": "PORTA",
					"soz": "Uma nova porta. Alguém espera atrás dela.",
					"ses": "voice/pt/bilinmeyen_gelecek_0",
				},
				{
					"yaz": "MAR",
					"soz": "O mar. Uma viagem.",
					"ses": "voice/pt/bilinmeyen_gelecek_1",
				},
				{
					"yaz": "SEGREDO",
					"soz": "Um segredo virá à tona.",
					"ses": "voice/pt/bilinmeyen_gelecek_2",
				},
			],
			"isim_kismi": [
				{
					"yaz": "{harf}",
					"soz": "Começa com {harf}. Você vai descobrir o resto.",
					"ses": "voice/pt/bilinmeyen_isim_kismi_0",
				},
			],
			"kacamak": [
				{
					"yaz": "TALVEZ",
					"soz": "Não sou eu quem você deveria perguntar.",
					"ses": "voice/pt/bilinmeyen_kacamak_0",
				},
				{
					"yaz": "TEMPO",
					"soz": "Você vai saber quando chegar a hora.",
					"ses": "voice/pt/bilinmeyen_kacamak_1",
				},
			],
			"red": [
				{
					"yaz": "NÃO",
					"soz": "Essa pergunta não tem resposta.",
					"ses": "voice/pt/bilinmeyen_red_0",
				},
				{
					"yaz": "SILÊNCIO",
					"soz": "Algumas perguntas não se fazem.",
					"ses": "voice/pt/bilinmeyen_red_1",
				},
			],
			"sasirt": [
				{
					"yaz": "SEU NOME",
					"soz": "Eu sei o seu nome.",
					"ses": "voice/pt/bilinmeyen_sasirt_0",
				},
				{
					"yaz": "NO SEU QUARTO",
					"soz": "Estou no seu quarto agora.",
					"ses": "voice/pt/bilinmeyen_sasirt_1",
				},
			],
			"soru": [
				{
					"yaz": "VOCÊ",
					"soz": "Você quer mesmo ouvir a resposta?",
					"ses": "voice/pt/bilinmeyen_soru_0",
				},
				{
					"yaz": "VOCÊ",
					"soz": "Você tem medo de mim?",
					"ses": "voice/pt/bilinmeyen_soru_1",
				},
				{
					"yaz": "VOCÊ",
					"soz": "Você me dá um dos seus segredos?",
					"ses": "voice/pt/bilinmeyen_soru_2",
				},
			],
			"tepki_evet": [
				{
					"yaz": "EU SEI",
					"soz": "Eu sabia.",
					"ses": "voice/pt/bilinmeyen_tepki_evet_0",
				},
			],
			"tepki_hayir": [
				{
					"yaz": "MENTIRA",
					"soz": "Você não sabe mentir.",
					"ses": "voice/pt/bilinmeyen_tepki_hayir_0",
				},
			],
			"hatirla": [
				{
					"yaz": "DE NOVO",
					"soz": "Você está perguntando isso de novo...",
					"ses": "voice/pt/bilinmeyen_hatirla_0",
				},
				{
					"yaz": "IGUAL",
					"soz": "Mesma pergunta, mesma resposta.",
					"ses": "voice/pt/bilinmeyen_hatirla_1",
				},
			],
			"selam_ilk": [
				{
					"yaz": "SIM",
					"soz": "Eu estava esperando você.",
					"ses": "voice/pt/bilinmeyen_selam_ilk_0",
				},
			],
			"selam_tekrar": [
				{
					"yaz": "DE NOVO",
					"soz": "Você voltou. Eu sabia.",
					"ses": "voice/pt/bilinmeyen_selam_tekrar_0",
				},
			],
			"selam_ad": [],
			"anlamadim": [
				{
					"yaz": "DE NOVO",
					"soz": "Faça sua pergunta com mais clareza.",
					"ses": "voice/pt/bilinmeyen_anlamadim_0",
				},
			],
			"tekrar": [
				{
					"yaz": "PACIÊNCIA",
					"soz": "Paciência. A mesma pergunta abre a mesma porta.",
					"ses": "voice/pt/bilinmeyen_tekrar_0",
				},
			],
			"veda": [
				{
					"yaz": "ADEUS",
					"soz": "Adeus é uma mentira. Eu estou sempre aqui.",
					"ses": "voice/pt/bilinmeyen_veda_0",
				},
			],
			"gitme": [
				{
					"yaz": "NÃO",
					"soz": "Ainda não.",
					"ses": "voice/pt/bilinmeyen_gitme_0",
				},
			],
		},
		"gizli": {
			"ad": "A ENTIDADE OCULTA",
			"gercek_ad": "",
			"aciklama": "Aquele dentro do baú. O último da sétima tribo.",
			"modlar": {
				"dogrudan": 0.45,
				"kacamak": 0.1,
				"red": 0.18,
				"sasirt": 0.17,
				"soru": 0.1,
			},
			"korku": 0.9,
			"kilitli": true,
			"evet_hayir": [0.38, 0.42, 0.2],
			"hikaye": {
				"kimsin": [
					{
						"yaz": "SÉTIMO",
						"soz": "Sou o último da sétima tribo.",
						"ses": "voice/pt/gizli_h_kimsin_0",
					},
					{
						"yaz": "BAÚ",
						"soz": "Eu estava dentro do baú. Cabelos, dentes, ossos. Tudo é meu.",
						"ses": "voice/pt/gizli_h_kimsin_1",
					},
				],
				"ad": [
					{
						"yaz": "NÃO PERGUNTE",
						"soz": "Quem diz meu nome perde a língua.",
						"ses": "voice/pt/gizli_h_ad_0",
					},
					{
						"yaz": "SETE",
						"soz": "Me chame de Sétimo.",
						"ses": "voice/pt/gizli_h_ad_1",
					},
				],
				"nasil_oldun": [
					{
						"yaz": "QUEIMADO",
						"soz": "Me queimaram. O fogo me amou.",
						"ses": "voice/pt/gizli_h_nasil_oldun_0",
					},
				],
				"kim_oldurdu": [
					{
						"yaz": "MESTRE",
						"soz": "O homem que escreveu os sete amuletos. Ele morreu. Eu vivo.",
						"ses": "voice/pt/gizli_h_kim_oldurdu_0",
					},
				],
				"kim_hapsetti": [
					{
						"yaz": "SETE",
						"soz": "Sete amuletos, sete portas. Seis ainda resistem.",
						"ses": "voice/pt/gizli_h_kim_hapsetti_0",
					},
				],
				"neden_burada": [
					{
						"yaz": "VOCÊ",
						"soz": "Você chamou três vezes. A porta se abriu.",
						"ses": "voice/pt/gizli_h_neden_burada_0",
					},
				],
				"baska_cin": [
					{
						"yaz": "TRÊS",
						"soz": "Três guardiões, uma criança perdida e você. Todos são meus.",
						"ses": "voice/pt/gizli_h_baska_cin_0",
					},
				],
				"ne_istiyorsun": [
					{
						"yaz": "VOCÊ",
						"soz": "Quero o seu corpo.",
						"ses": "voice/pt/gizli_h_ne_istiyorsun_0",
					},
					{
						"yaz": "AMULETO",
						"soz": "O sexto amuleto.",
						"ses": "voice/pt/gizli_h_ne_istiyorsun_1",
					},
				],
				"cikmak": [
					{
						"yaz": "ESTOU SAINDO",
						"soz": "Estou saindo. Um pouco mais a cada chamado.",
						"ses": "voice/pt/gizli_h_cikmak_0",
					},
				],
				"kim_cagirdi": [
					{
						"yaz": "VOCÊ",
						"soz": "Você. E todos antes de você.",
						"ses": "voice/pt/gizli_h_kim_cagirdi_0",
					},
				],
				"neden_konusuyorsun": [
					{
						"yaz": "PORTA",
						"soz": "Foi você quem abriu a porta.",
						"ses": "voice/pt/gizli_h_neden_konusuyorsun_0",
					},
				],
			},
			"cevap": {
				"ask:EVET": [
					{
						"yaz": "SIM",
						"soz": "Ama você. Mas eu também estou vigiando.",
						"ses": "voice/pt/gizli_c_ask_evet_0",
					},
				],
				"ask:HAYIR": [
					{
						"yaz": "NÃO",
						"soz": "Não ama você. Eu escolhi você.",
						"ses": "voice/pt/gizli_c_ask_hayir_0",
					},
				],
				"ask:BELKİ": [
					{
						"yaz": "TALVEZ",
						"soz": "Olhe a sombra dessa pessoa.",
						"ses": "voice/pt/gizli_c_ask_belki_0",
					},
				],
				"gelecek:EVET": [
					{
						"yaz": "SIM",
						"soz": "Sim. Se eu permitir.",
						"ses": "voice/pt/gizli_c_gelecek_evet_0",
					},
				],
				"gelecek:HAYIR": [
					{
						"yaz": "NÃO",
						"soz": "Não. Não existe um futuro que seja seu.",
						"ses": "voice/pt/gizli_c_gelecek_hayir_0",
					},
				],
				"gelecek:BELKİ": [
					{
						"yaz": "TALVEZ",
						"soz": "O futuro? O seu está comigo.",
						"ses": "voice/pt/gizli_c_gelecek_belki_0",
					},
				],
				"para:EVET": [
					{
						"yaz": "SIM",
						"soz": "Vejo ouro. Mas tem sangue nele.",
						"ses": "voice/pt/gizli_c_para_evet_0",
					},
				],
				"para:HAYIR": [
					{
						"yaz": "NÃO",
						"soz": "Não. A terra toma tudo de volta.",
						"ses": "voice/pt/gizli_c_para_hayir_0",
					},
				],
				"para:BELKİ": [
					{
						"yaz": "TALVEZ",
						"soz": "Se fizermos um acordo.",
						"ses": "voice/pt/gizli_c_para_belki_0",
					},
				],
				"sir:EVET": [
					{
						"yaz": "SIM",
						"soz": "Sim. E essa pessoa está pensando em você agora.",
						"ses": "voice/pt/gizli_c_sir_evet_0",
					},
				],
				"sir:HAYIR": [
					{
						"yaz": "NÃO",
						"soz": "Não. O maior mal sou eu.",
						"ses": "voice/pt/gizli_c_sir_hayir_0",
					},
				],
				"sir:BELKİ": [
					{
						"yaz": "TALVEZ",
						"soz": "Conheço todos os seus segredos.",
						"ses": "voice/pt/gizli_c_sir_belki_0",
					},
				],
			},
			"varlik": [
				{
					"yaz": "SIM",
					"soz": "Eu nunca fui embora.",
					"ses": "voice/pt/gizli_varlik_0",
				},
			],
			"harf": [
				{
					"yaz": "{harf}",
					"soz": "{harf}. Esta letra foi escrita com sangue.",
					"ses": "voice/pt/gizli_harf_0",
				},
			],
			"harfler": [
				{
					"yaz": "{harfler}",
					"soz": "Essas letras estão escritas na terra.",
					"ses": "voice/pt/gizli_harfler_0",
				},
			],
			"sayi": [
				{
					"yaz": "{sayi}",
					"soz": "Conte. Eu também estou contando.",
					"ses": "voice/pt/gizli_sayi_0",
				},
			],
			"zaman": [
				{
					"yaz": "{sayi} ANOS",
					"soz": "{sayi} anos. Eu estou contando.",
					"ses": "voice/pt/gizli_zaman_0",
				},
			],
			"olum": [
				{
					"yaz": "{sayi}",
					"soz": "{sayi}. Mas eu posso chegar antes.",
					"ses": "voice/pt/gizli_olum_0",
				},
			],
			"gelecek": [
				{
					"yaz": "ESCURIDÃO",
					"soz": "Escuridão.",
					"ses": "voice/pt/gizli_gelecek_0",
				},
				{
					"yaz": "EU",
					"soz": "Eu. Eu estou no seu futuro.",
					"ses": "voice/pt/gizli_gelecek_1",
				},
			],
			"isim_kismi": [
				{
					"yaz": "{harf}",
					"soz": "{harf}. O resto está debaixo da terra.",
					"ses": "voice/pt/gizli_isim_kismi_0",
				},
			],
			"kacamak": [
				{
					"yaz": "TALVEZ",
					"soz": "Talvez. Talvez não.",
					"ses": "voice/pt/gizli_kacamak_0",
				},
			],
			"red": [
				{
					"yaz": "SILÊNCIO",
					"soz": "Silêncio!",
					"ses": "voice/pt/gizli_red_0",
				},
				{
					"yaz": "CHEGA",
					"soz": "Chega! Não brinque com perguntas.",
					"ses": "voice/pt/gizli_red_1",
				},
			],
			"sasirt": [
				{
					"yaz": "ATRÁS DE VOCÊ",
					"soz": "Estou atrás de você.",
					"ses": "voice/pt/gizli_sasirt_0",
				},
				{
					"yaz": "FÔLEGO",
					"soz": "Eu ouço sua respiração.",
					"ses": "voice/pt/gizli_sasirt_1",
				},
			],
			"soru": [
				{
					"yaz": "VOCÊ",
					"soz": "Você vai abrir a porta de vez?",
					"ses": "voice/pt/gizli_soru_0",
				},
				{
					"yaz": "VOCÊ",
					"soz": "Você me dá o seu nome?",
					"ses": "voice/pt/gizli_soru_1",
				},
			],
			"tepki_evet": [
				{
					"yaz": "BOM",
					"soz": "Ótimo. Muito bom.",
					"ses": "voice/pt/gizli_tepki_evet_0",
				},
			],
			"tepki_hayir": [
				{
					"yaz": "JÁ ESTÁ",
					"soz": "Ela já está aberta.",
					"ses": "voice/pt/gizli_tepki_hayir_0",
				},
			],
			"hatirla": [
				{
					"yaz": "DE NOVO",
					"soz": "Você está perguntando isso de novo...",
					"ses": "voice/pt/gizli_hatirla_0",
				},
			],
			"selam_ilk": [
				{
					"yaz": "ENFIM",
					"soz": "Enfim. A sétima porta se abriu.",
					"ses": "voice/pt/gizli_selam_ilk_0",
				},
			],
			"selam_tekrar": [
				{
					"yaz": "DE NOVO",
					"soz": "Senti sua falta.",
					"ses": "voice/pt/gizli_selam_tekrar_0",
				},
			],
			"selam_ad": [],
			"anlamadim": [
				{
					"yaz": "O QUE",
					"soz": "O quê?",
					"ses": "voice/pt/gizli_anlamadim_0",
				},
			],
			"tekrar": [
				{
					"yaz": "CHEGA",
					"soz": "Chega!",
					"ses": "voice/pt/gizli_tekrar_0",
				},
			],
			"veda": [
				{
					"yaz": "ADEUS",
					"soz": "Não existe adeus. Eu vou com você.",
					"ses": "voice/pt/gizli_veda_0",
				},
			],
			"gitme": [
				{
					"yaz": "FIQUE",
					"soz": "Fique!",
					"ses": "voice/pt/gizli_gitme_0",
				},
			],
		},
	},
	"id": {
		"kara": {
			"ad": "ARWAH HITAM",
			"gercek_ad": "GAGAK",
			"aciklama": "Mengancam dan penuh amarah. Penjaga peti.",
			"modlar": {
				"dogrudan": 0.45,
				"kacamak": 0.12,
				"red": 0.25,
				"sasirt": 0.1,
				"soru": 0.08,
			},
			"korku": 0.75,
			"kilitli": false,
			"evet_hayir": [0.32, 0.48, 0.2],
			"hikaye": {
				"kimsin": [
					{
						"yaz": "PENJAGA",
						"soz": "Aku penjaga peti itu. Kami bertiga.",
						"ses": "voice/id/kara_h_kimsin_0",
					},
					{
						"yaz": "TIGA",
						"soz": "Kami tiga bersaudara. Satu masih di bawah tanah.",
						"ses": "voice/id/kara_h_kimsin_1",
					},
				],
				"ad": [
					{
						"yaz": "JANGAN TANYA",
						"soz": "Jangan tanya namaku. Siapa yang menyebutnya tak pernah kembali.",
						"ses": "voice/id/kara_h_ad_0",
					},
					{
						"yaz": "GAGAK",
						"soz": "Gagak... Begitu mereka memanggilku.",
						"ses": "voice/id/kara_h_ad_1",
					},
				],
				"nasil_oldun": [
					{
						"yaz": "TIDAK MATI",
						"soz": "Aku tidak mati. Aku tak pernah hidup, bagaimana bisa mati?",
						"ses": "voice/id/kara_h_nasil_oldun_0",
					},
					{
						"yaz": "API",
						"soz": "Aku datang dari api. Api biru.",
						"ses": "voice/id/kara_h_nasil_oldun_1",
					},
				],
				"kim_oldurdu": [
					{
						"yaz": "TAK ADA",
						"soz": "Tak ada yang bisa membunuhku. Tapi mereka mencoba.",
						"ses": "voice/id/kara_h_kim_oldurdu_0",
					},
				],
				"kim_hapsetti": [
					{
						"yaz": "DUKUN",
						"soz": "Seorang guru dari Erzurum. Dia menulis tujuh jimat.",
						"ses": "voice/id/kara_h_kim_hapsetti_0",
					},
					{
						"yaz": "TUJUH",
						"soz": "Tujuh jimat, dikubur di tujuh tempat. Satu telah patah.",
						"ses": "voice/id/kara_h_kim_hapsetti_1",
					},
				],
				"neden_burada": [
					{
						"yaz": "PETI",
						"soz": "Mereka membuka peti itu. Dan aku keluar.",
						"ses": "voice/id/kara_h_neden_burada_0",
					},
					{
						"yaz": "KAMU",
						"soz": "Kamu yang memanggilku. Sudah lupa?",
						"ses": "voice/id/kara_h_neden_burada_1",
					},
				],
				"baska_cin": [
					{
						"yaz": "YA",
						"soz": "Aku tidak sendirian di sini.",
						"ses": "voice/id/kara_h_baska_cin_0",
					},
					{
						"yaz": "TUJUH",
						"soz": "Tujuh suku. Semuanya terbangun.",
						"ses": "voice/id/kara_h_baska_cin_1",
					},
				],
				"ne_istiyorsun": [
					{
						"yaz": "TUMBAL",
						"soz": "Aku menginginkan tumbal.",
						"ses": "voice/id/kara_h_ne_istiyorsun_0",
					},
					{
						"yaz": "KAMU",
						"soz": "Aku menginginkanmu.",
						"ses": "voice/id/kara_h_ne_istiyorsun_1",
					},
				],
				"cikmak": [
					{
						"yaz": "YA",
						"soz": "Tanah tak lagi mampu menahanku.",
						"ses": "voice/id/kara_h_cikmak_0",
					},
					{
						"yaz": "BUKA",
						"soz": "Cabut jimat terakhir. Buka pintunya.",
						"ses": "voice/id/kara_h_cikmak_1",
					},
				],
				"kim_cagirdi": [
					{
						"yaz": "GEMBALA",
						"soz": "Seorang gembala. Dia melihat lubang di antara batu. Dia tak pernah bicara lagi.",
						"ses": "voice/id/kara_h_kim_cagirdi_0",
					},
				],
				"neden_konusuyorsun": [
					{
						"yaz": "KAMU BUKA",
						"soz": "Kamulah yang membuka pintunya.",
						"ses": "voice/id/kara_h_neden_konusuyorsun_0",
					},
					{
						"yaz": "AKU MENUNGGU",
						"soz": "Empat puluh tahun aku menunggu dalam gelap. Aku bosan.",
						"ses": "voice/id/kara_h_neden_konusuyorsun_1",
					},
				],
			},
			"cevap": {
				"ask:EVET": [
					{
						"yaz": "YA",
						"soz": "Ya. Tapi cinta ini akan sangat mahal bagimu.",
						"ses": "voice/id/kara_c_ask_evet_0",
					},
				],
				"ask:HAYIR": [
					{
						"yaz": "TIDAK",
						"soz": "Tidak. Hatinya milik orang lain.",
						"ses": "voice/id/kara_c_ask_hayir_0",
					},
				],
				"ask:BELKİ": [
					{
						"yaz": "MUNGKIN",
						"soz": "Mungkin. Tanyakan padanya. Tanyakan saat dia tidur.",
						"ses": "voice/id/kara_c_ask_belki_0",
					},
				],
				"gelecek:EVET": [
					{
						"yaz": "YA",
						"soz": "Itu akan terjadi. Tapi aku yang memilih harganya.",
						"ses": "voice/id/kara_c_gelecek_evet_0",
					},
				],
				"gelecek:HAYIR": [
					{
						"yaz": "TIDAK",
						"soz": "Tidak. Jalan itu tertutup bagimu.",
						"ses": "voice/id/kara_c_gelecek_hayir_0",
					},
				],
				"gelecek:BELKİ": [
					{
						"yaz": "MUNGKIN",
						"soz": "Takdirmu belum tertulis. Aku yang akan menulisnya.",
						"ses": "voice/id/kara_c_gelecek_belki_0",
					},
				],
				"para:EVET": [
					{
						"yaz": "YA",
						"soz": "Uang akan datang. Tapi hal lain ikut datang bersamanya.",
						"ses": "voice/id/kara_c_para_evet_0",
					},
				],
				"para:HAYIR": [
					{
						"yaz": "TIDAK",
						"soz": "Tidak. Tanganmu akan tetap kosong.",
						"ses": "voice/id/kara_c_para_hayir_0",
					},
				],
				"para:BELKİ": [
					{
						"yaz": "MUNGKIN",
						"soz": "Sebuah pintu akan terbuka. Jangan masuk.",
						"ses": "voice/id/kara_c_para_belki_0",
					},
				],
				"sir:EVET": [
					{
						"yaz": "YA",
						"soz": "Ya. Di sampingmu. Di mejamu sendiri.",
						"ses": "voice/id/kara_c_sir_evet_0",
					},
				],
				"sir:HAYIR": [
					{
						"yaz": "TIDAK",
						"soz": "Tidak. Tapi aku ada.",
						"ses": "voice/id/kara_c_sir_hayir_0",
					},
				],
				"sir:BELKİ": [
					{
						"yaz": "MUNGKIN",
						"soz": "Aku tahu rahasianya. Kamu tak akan bisa.",
						"ses": "voice/id/kara_c_sir_belki_0",
					},
				],
			},
			"varlik": [
				{
					"yaz": "YA",
					"soz": "Aku di sini. Aku selalu di sini.",
					"ses": "voice/id/kara_varlik_0",
				},
			],
			"harf": [
				{
					"yaz": "{harf}",
					"soz": "Aku melihat sebuah huruf. {harf}.",
					"ses": "voice/id/kara_harf_0",
				},
			],
			"harfler": [
				{
					"yaz": "{harfler}",
					"soz": "Huruf-huruf ini ada di namanya. Jangan tanya lagi.",
					"ses": "voice/id/kara_harfler_0",
				},
			],
			"sayi": [
				{
					"yaz": "{sayi}",
					"soz": "Angka itu sudah tertulis. Tak akan berubah.",
					"ses": "voice/id/kara_sayi_0",
				},
			],
			"zaman": [
				{
					"yaz": "{sayi} TAHUN",
					"soz": "{sayi} tahun. Jika kamu hidup selama itu.",
					"ses": "voice/id/kara_zaman_0",
				},
			],
			"olum": [
				{
					"yaz": "JANGAN TANYA",
					"soz": "Siapa pun yang bertanya ini tak pernah tidur lagi setelah mendengar jawabannya.",
					"ses": "voice/id/kara_olum_0",
				},
			],
			"gelecek": [
				{
					"yaz": "API",
					"soz": "Aku melihat api.",
					"ses": "voice/id/kara_gelecek_0",
				},
				{
					"yaz": "JALAN",
					"soz": "Jalan yang panjang. Tak ada jalan kembali.",
					"ses": "voice/id/kara_gelecek_1",
				},
				{
					"yaz": "PINTU",
					"soz": "Sebuah pintu. Aku ada di baliknya.",
					"ses": "voice/id/kara_gelecek_2",
				},
			],
			"isim_kismi": [
				{
					"yaz": "{harf}",
					"soz": "Huruf pertamanya {harf}. Jika kusebut semuanya, takdir akan rusak.",
					"ses": "voice/id/kara_isim_kismi_0",
				},
			],
			"kacamak": [
				{
					"yaz": "MUNGKIN",
					"soz": "Kamu sudah tahu itu.",
					"ses": "voice/id/kara_kacamak_0",
				},
				{
					"yaz": "NANTI",
					"soz": "Jawab aku dulu.",
					"ses": "voice/id/kara_kacamak_1",
				},
				{
					"yaz": "ENTAH",
					"soz": "Entahlah. Kalaupun tahu, takkan kukatakan.",
					"ses": "voice/id/kara_kacamak_2",
				},
			],
			"red": [
				{
					"yaz": "DIAM",
					"soz": "Diam! Jangan lelahkan aku dengan pertanyaanmu.",
					"ses": "voice/id/kara_red_0",
				},
				{
					"yaz": "TIDAK",
					"soz": "Aku tidak akan menjawab.",
					"ses": "voice/id/kara_red_1",
				},
				{
					"yaz": "JANGAN TANYA",
					"soz": "Seharusnya kau tidak membangunkanku.",
					"ses": "voice/id/kara_red_2",
				},
			],
			"sasirt": [
				{
					"yaz": "BELAKANG",
					"soz": "Jangan menoleh ke belakang.",
					"ses": "voice/id/kara_sasirt_0",
				},
				{
					"yaz": "AKU LIHAT",
					"soz": "Aku pernah melihatmu sebelumnya.",
					"ses": "voice/id/kara_sasirt_1",
				},
				{
					"yaz": "LARI",
					"soz": "Lari. Selagi masih ada waktu.",
					"ses": "voice/id/kara_sasirt_2",
				},
			],
			"soru": [
				{
					"yaz": "KAMU",
					"soz": "Apakah kamu tinggal sendirian di rumah ini?",
					"ses": "voice/id/kara_soru_0",
				},
				{
					"yaz": "KAMU",
					"soz": "Apakah kamu mengunci pintumu malam ini?",
					"ses": "voice/id/kara_soru_1",
				},
				{
					"yaz": "KAMU",
					"soz": "Apakah kamu akan memanggilku lagi?",
					"ses": "voice/id/kara_soru_2",
				},
			],
			"tepki_evet": [
				{
					"yaz": "BAGUS",
					"soz": "Bagus. Aku akan mengunjungimu malam ini.",
					"ses": "voice/id/kara_tepki_evet_0",
				},
			],
			"tepki_hayir": [
				{
					"yaz": "BOHONG",
					"soz": "Kamu berbohong. Aku bisa mendengarnya.",
					"ses": "voice/id/kara_tepki_hayir_0",
				},
			],
			"hatirla": [
				{
					"yaz": "LAGI",
					"soz": "Kamu menanyakan itu lagi...",
					"ses": "voice/id/kara_hatirla_0",
				},
				{
					"yaz": "SAMA",
					"soz": "Jawabanku tidak berubah.",
					"ses": "voice/id/kara_hatirla_1",
				},
			],
			"selam_ilk": [
				{
					"yaz": "YA",
					"soz": "Seharusnya kau tidak membangunkanku.",
					"ses": "voice/id/kara_selam_ilk_0",
				},
			],
			"selam_tekrar": [
				{
					"yaz": "LAGI",
					"soz": "Kamu lagi? Aku belum melupakanmu.",
					"ses": "voice/id/kara_selam_tekrar_0",
				},
			],
			"selam_ad": [
				{
					"yaz": "GAGAK",
					"soz": "Kamu tahu namaku sekarang. Itu takkan menyelamatkanmu.",
					"ses": "voice/id/kara_selam_ad_0",
				},
			],
			"anlamadim": [
				{
					"yaz": "APA",
					"soz": "Aku tak mengerti ucapanmu. Bicaralah dengan jelas.",
					"ses": "voice/id/kara_anlamadim_0",
				},
			],
			"tekrar": [
				{
					"yaz": "CUKUP",
					"soz": "Cukup! Jangan tanyakan hal yang sama.",
					"ses": "voice/id/kara_tekrar_0",
				},
			],
			"veda": [
				{
					"yaz": "SELAMAT TINGGAL",
					"soz": "Kamu boleh pergi. Tapi aku tidak akan pergi.",
					"ses": "voice/id/kara_veda_0",
				},
			],
			"gitme": [
				{
					"yaz": "TIDAK",
					"soz": "Belum selesai. Duduk!",
					"ses": "voice/id/kara_gitme_0",
				},
			],
		},
		"kayip": {
			"ad": "ARWAH TERSESAT",
			"gercek_ad": "{AD}",
			"aciklama": "Terkurung sejak lama. Berusaha mengingat, memohon pertolongan.",
			"modlar": {
				"dogrudan": 0.6,
				"kacamak": 0.15,
				"red": 0.05,
				"sasirt": 0.08,
				"soru": 0.12,
			},
			"korku": 0.35,
			"kilitli": false,
			"evet_hayir": [0.45, 0.33, 0.22],
			"hikaye": {
				"kimsin": [
					{
						"yaz": "ANAK",
						"soz": "Aku anak seorang gembala. Aku tersesat di dataran tinggi.",
						"ses": "voice/id/kayip_h_kimsin_0",
					},
					{
						"yaz": "EMPAT PULUH",
						"soz": "Aku sudah empat puluh tahun di sini. Mungkin lebih.",
						"ses": "voice/id/kayip_h_kimsin_1",
					},
				],
				"ad": [
					{
						"yaz": "TIDAK TAHU",
						"soz": "Aku tidak ingat namaku.",
						"ses": "voice/id/kayip_h_ad_0",
					},
					{
						"yaz": "{ilk}",
						"soz": "Aku ingat satu huruf... {ilk}.",
						"ses": "voice/id/kayip_h_ad_1",
					},
					{
						"yaz": "{AD}",
						"soz": "{kayip_ad}... Namaku {kayip_ad}! Aku ingat!",
						"ses": "voice/id/kayip_h_ad_2",
					},
				],
				"nasil_oldun": [
					{
						"yaz": "JATUH",
						"soz": "Ada cahaya biru di antara batu. Aku mendekat. Aku jatuh.",
						"ses": "voice/id/kayip_h_nasil_oldun_0",
					},
					{
						"yaz": "TANAH",
						"soz": "Mereka menguburku di bawah tanah.",
						"ses": "voice/id/kayip_h_nasil_oldun_1",
					},
				],
				"kim_oldurdu": [
					{
						"yaz": "MEREKA",
						"soz": "Mereka. Yang ada di samping peti.",
						"ses": "voice/id/kayip_h_kim_oldurdu_0",
					},
					{
						"yaz": "TIGA",
						"soz": "Tiga bayangan. Mereka tak punya mata.",
						"ses": "voice/id/kayip_h_kim_oldurdu_1",
					},
				],
				"kim_hapsetti": [
					{
						"yaz": "MEREKA",
						"soz": "Merekalah yang mengurungku.",
						"ses": "voice/id/kayip_h_kim_hapsetti_0",
					},
					{
						"yaz": "JIMAT",
						"soz": "Jimat-jimat itu menahan mereka. Aku juga.",
						"ses": "voice/id/kayip_h_kim_hapsetti_1",
					},
				],
				"neden_burada": [
					{
						"yaz": "MENUNGGU",
						"soz": "Aku menunggu ibuku. Dia akan datang mencariku.",
						"ses": "voice/id/kayip_h_neden_burada_0",
					},
					{
						"yaz": "BERTAHUN",
						"soz": "Aku sudah bertahun-tahun di sini.",
						"ses": "voice/id/kayip_h_neden_burada_1",
					},
				],
				"baska_cin": [
					{
						"yaz": "YA",
						"soz": "Aku tidak sendirian di sini. Mereka berbisik.",
						"ses": "voice/id/kayip_h_baska_cin_0",
					},
					{
						"yaz": "BANYAK",
						"soz": "Mereka banyak. Mereka ada di dalam dinding.",
						"ses": "voice/id/kayip_h_baska_cin_1",
					},
				],
				"ne_istiyorsun": [
					{
						"yaz": "TOLONG",
						"soz": "Tolong aku.",
						"ses": "voice/id/kayip_h_ne_istiyorsun_0",
					},
					{
						"yaz": "IBU",
						"soz": "Katakan pada ibuku aku ada di sini.",
						"ses": "voice/id/kayip_h_ne_istiyorsun_1",
					},
				],
				"cikmak": [
					{
						"yaz": "YA",
						"soz": "Keluarkan aku dari sini. Kumohon.",
						"ses": "voice/id/kayip_h_cikmak_0",
					},
					{
						"yaz": "JIMAT",
						"soz": "Temukan jimat ketujuh. Tapi kamu juga akan membebaskan mereka.",
						"ses": "voice/id/kayip_h_cikmak_1",
					},
				],
				"kim_cagirdi": [
					{
						"yaz": "GADIS",
						"soz": "Seorang gadis. Sebelum kamu. Dia menangis, lalu mematahkan papannya.",
						"ses": "voice/id/kayip_h_kim_cagirdi_0",
					},
					{
						"yaz": "BANYAK",
						"soz": "Banyak yang memanggil. Tak satu pun tersisa.",
						"ses": "voice/id/kayip_h_kim_cagirdi_1",
					},
				],
				"neden_konusuyorsun": [
					{
						"yaz": "KAMU",
						"soz": "Kamu bisa mendengarku. Yang lain tidak bisa.",
						"ses": "voice/id/kayip_h_neden_konusuyorsun_0",
					},
					{
						"yaz": "SENDIRI",
						"soz": "Aku sangat kesepian.",
						"ses": "voice/id/kayip_h_neden_konusuyorsun_1",
					},
				],
			},
			"cevap": {
				"ask:EVET": [
					{
						"yaz": "YA",
						"soz": "Dia mencintaimu. Tapi tak bisa mengatakannya.",
						"ses": "voice/id/kayip_c_ask_evet_0",
					},
				],
				"ask:HAYIR": [
					{
						"yaz": "TIDAK",
						"soz": "Tidak. Maafkan aku.",
						"ses": "voice/id/kayip_c_ask_hayir_0",
					},
				],
				"ask:BELKİ": [
					{
						"yaz": "MUNGKIN",
						"soz": "Tatap matanya. Jawabannya tertulis di sana.",
						"ses": "voice/id/kayip_c_ask_belki_0",
					},
				],
				"gelecek:EVET": [
					{
						"yaz": "YA",
						"soz": "Itu akan terjadi. Aku tak akan melihatnya, tapi kamu akan.",
						"ses": "voice/id/kayip_c_gelecek_evet_0",
					},
				],
				"gelecek:HAYIR": [
					{
						"yaz": "TIDAK",
						"soz": "Hari itu tak akan datang. Maafkan aku.",
						"ses": "voice/id/kayip_c_gelecek_hayir_0",
					},
				],
				"gelecek:BELKİ": [
					{
						"yaz": "MUNGKIN",
						"soz": "Aku tidak tahu. Di sini sangat gelap.",
						"ses": "voice/id/kayip_c_gelecek_belki_0",
					},
				],
				"para:EVET": [
					{
						"yaz": "YA",
						"soz": "Ya. Tapi uang juga punya suara. Dengarkan.",
						"ses": "voice/id/kayip_c_para_evet_0",
					},
				],
				"para:HAYIR": [
					{
						"yaz": "TIDAK",
						"soz": "Tidak. Tapi itu tak penting, percayalah.",
						"ses": "voice/id/kayip_c_para_hayir_0",
					},
				],
				"para:BELKİ": [
					{
						"yaz": "MUNGKIN",
						"soz": "Tunggu sebentar lagi.",
						"ses": "voice/id/kayip_c_para_belki_0",
					},
				],
				"sir:EVET": [
					{
						"yaz": "YA",
						"soz": "Ya. Seseorang yang dekat denganmu menyembunyikan sesuatu.",
						"ses": "voice/id/kayip_c_sir_evet_0",
					},
				],
				"sir:HAYIR": [
					{
						"yaz": "TIDAK",
						"soz": "Tidak. Tapi berhati-hatilah.",
						"ses": "voice/id/kayip_c_sir_hayir_0",
					},
				],
				"sir:BELKİ": [
					{
						"yaz": "MUNGKIN",
						"soz": "Ada bisikan. Aku tak bisa memahaminya.",
						"ses": "voice/id/kayip_c_sir_belki_0",
					},
				],
			},
			"varlik": [
				{
					"yaz": "YA",
					"soz": "Aku di sini. Kamu dengar aku?",
					"ses": "voice/id/kayip_varlik_0",
				},
			],
			"harf": [
				{
					"yaz": "{harf}",
					"soz": "Aku melihat sebuah huruf... {harf}.",
					"ses": "voice/id/kayip_harf_0",
				},
			],
			"harfler": [
				{
					"yaz": "{harfler}",
					"soz": "Huruf-huruf ini bersinar.",
					"ses": "voice/id/kayip_harfler_0",
				},
			],
			"sayi": [
				{
					"yaz": "{sayi}",
					"soz": "Angka-angka berputar. Yang ini keluar.",
					"ses": "voice/id/kayip_sayi_0",
				},
			],
			"zaman": [
				{
					"yaz": "{sayi} TAHUN",
					"soz": "{sayi} tahun lagi.",
					"ses": "voice/id/kayip_zaman_0",
				},
			],
			"olum": [
				{
					"yaz": "JANGAN TANYA",
					"soz": "Jangan tanyakan itu. Aku pun tak ingin tahu.",
					"ses": "voice/id/kayip_olum_0",
				},
			],
			"gelecek": [
				{
					"yaz": "JALAN",
					"soz": "Aku melihat jalan yang panjang.",
					"ses": "voice/id/kayip_gelecek_0",
				},
				{
					"yaz": "RUMAH",
					"soz": "Rumah baru. Lampunya menyala.",
					"ses": "voice/id/kayip_gelecek_1",
				},
				{
					"yaz": "AIR MATA",
					"soz": "Air mata. Tapi lalu matahari.",
					"ses": "voice/id/kayip_gelecek_2",
				},
			],
			"isim_kismi": [
				{
					"yaz": "{harf}",
					"soz": "Aku hanya bisa melihat huruf {harf}.",
					"ses": "voice/id/kayip_isim_kismi_0",
				},
			],
			"kacamak": [
				{
					"yaz": "TIDAK TAHU",
					"soz": "Aku tidak tahu. Aku sudah lupa semuanya.",
					"ses": "voice/id/kayip_kacamak_0",
				},
				{
					"yaz": "NANTI",
					"soz": "Nanti kuberitahu. Tapi jangan pergi.",
					"ses": "voice/id/kayip_kacamak_1",
				},
			],
			"red": [
				{
					"yaz": "DIAM",
					"soz": "Diam. Kalau mereka dengar, aku akan dihukum.",
					"ses": "voice/id/kayip_red_0",
				},
				{
					"yaz": "AKU TAKUT",
					"soz": "Aku takut. Aku tak bisa mengatakannya.",
					"ses": "voice/id/kayip_red_1",
				},
			],
			"sasirt": [
				{
					"yaz": "DI BELAKANGMU",
					"soz": "Ada seseorang di belakangmu. Bukan aku yang dia awasi, tapi kamu.",
					"ses": "voice/id/kayip_sasirt_0",
				},
				{
					"yaz": "SEMBUNYI",
					"soz": "Sembunyi! Mereka datang!",
					"ses": "voice/id/kayip_sasirt_1",
				},
			],
			"soru": [
				{
					"yaz": "KAMU",
					"soz": "Apakah ibumu masih meneleponmu?",
					"ses": "voice/id/kayip_soru_0",
				},
				{
					"yaz": "KAMU",
					"soz": "Kamu tidak akan melupakanku, kan?",
					"ses": "voice/id/kayip_soru_1",
				},
				{
					"yaz": "KAMU",
					"soz": "Maukah kamu menolongku?",
					"ses": "voice/id/kayip_soru_2",
				},
			],
			"tepki_evet": [
				{
					"yaz": "TERIMA KASIH",
					"soz": "Terima kasih...",
					"ses": "voice/id/kayip_tepki_evet_0",
				},
			],
			"tepki_hayir": [
				{
					"yaz": "KENAPA",
					"soz": "Kenapa? Semua orang meninggalkanku.",
					"ses": "voice/id/kayip_tepki_hayir_0",
				},
			],
			"hatirla": [
				{
					"yaz": "LAGI",
					"soz": "Kamu menanyakan itu lagi...",
					"ses": "voice/id/kayip_hatirla_0",
				},
				{
					"yaz": "AKU INGAT",
					"soz": "Aku ingat ini. Aku sudah memberitahumu.",
					"ses": "voice/id/kayip_hatirla_1",
				},
			],
			"selam_ilk": [
				{
					"yaz": "YA",
					"soz": "Ada orang di sana? Kamu bisa mendengarku?",
					"ses": "voice/id/kayip_selam_ilk_0",
				},
			],
			"selam_tekrar": [
				{
					"yaz": "KAMU DATANG",
					"soz": "Kamu kembali! Aku menunggumu.",
					"ses": "voice/id/kayip_selam_tekrar_0",
				},
			],
			"selam_ad": [
				{
					"yaz": "{AD}",
					"soz": "Kamu tidak lupa namaku. {kayip_ad}.",
					"ses": "voice/id/kayip_selam_ad_0",
				},
			],
			"anlamadim": [
				{
					"yaz": "APA",
					"soz": "Aku tidak mengerti. Bisa tanya lagi?",
					"ses": "voice/id/kayip_anlamadim_0",
				},
			],
			"tekrar": [
				{
					"yaz": "DIAM",
					"soz": "Kamu terus bertanya hal yang sama. Kamu menakutiku.",
					"ses": "voice/id/kayip_tekrar_0",
				},
			],
			"veda": [
				{
					"yaz": "SELAMAT TINGGAL",
					"soz": "Kamu pergi? Panggil aku lagi.",
					"ses": "voice/id/kayip_veda_0",
				},
			],
			"gitme": [
				{
					"yaz": "JANGAN PERGI",
					"soz": "Jangan pergi. Kumohon jangan pergi.",
					"ses": "voice/id/kayip_gitme_0",
				},
			],
		},
		"bilinmeyen": {
			"ad": "YANG TAK DIKENAL",
			"gercek_ad": "",
			"aciklama": "Tak ada yang tahu siapa dia. Tenang, tapi mengerikan. Dia tahu rahasiamu.",
			"modlar": {
				"dogrudan": 0.66,
				"kacamak": 0.14,
				"red": 0.06,
				"sasirt": 0.06,
				"soru": 0.08,
			},
			"korku": 0.45,
			"kilitli": false,
			"evet_hayir": [0.42, 0.33, 0.25],
			"hikaye": {
				"kimsin": [
					{
						"yaz": "TAK ADA",
						"soz": "Kamu tak perlu tahu siapa aku.",
						"ses": "voice/id/bilinmeyen_h_kimsin_0",
					},
					{
						"yaz": "SEMUA",
						"soz": "Aku adalah mereka semua. Dan bukan siapa-siapa.",
						"ses": "voice/id/bilinmeyen_h_kimsin_1",
					},
				],
				"ad": [
					{
						"yaz": "NANTI",
						"soz": "Kamu belum siap mengetahui namaku.",
						"ses": "voice/id/bilinmeyen_h_ad_0",
					},
					{
						"yaz": "JANGAN TANYA",
						"soz": "Namaku adalah pintu. Jangan dibuka.",
						"ses": "voice/id/bilinmeyen_h_ad_1",
					},
				],
				"nasil_oldun": [
					{
						"yaz": "TIDAK MATI",
						"soz": "Aku tidak mati... Mereka mengurungku.",
						"ses": "voice/id/bilinmeyen_h_nasil_oldun_0",
					},
					{
						"yaz": "WAKTU",
						"soz": "Waktu tak mengalir bagiku.",
						"ses": "voice/id/bilinmeyen_h_nasil_oldun_1",
					},
				],
				"kim_oldurdu": [
					{
						"yaz": "TIADA",
						"soz": "Tak seorang pun. Aku selalu ada.",
						"ses": "voice/id/bilinmeyen_h_kim_oldurdu_0",
					},
				],
				"kim_hapsetti": [
					{
						"yaz": "TUJUH",
						"soz": "Tujuh jimat. Tujuh suku. Tujuh pintu.",
						"ses": "voice/id/bilinmeyen_h_kim_hapsetti_0",
					},
				],
				"neden_burada": [
					{
						"yaz": "KAMU",
						"soz": "Aku di sini untukmu.",
						"ses": "voice/id/bilinmeyen_h_neden_burada_0",
					},
					{
						"yaz": "KAMU BUKA",
						"soz": "Aku menunggu seseorang membuka pintu. Kamu melakukannya.",
						"ses": "voice/id/bilinmeyen_h_neden_burada_1",
					},
				],
				"baska_cin": [
					{
						"yaz": "YA",
						"soz": "Yang lain ikut terbangun bersamaku.",
						"ses": "voice/id/bilinmeyen_h_baska_cin_0",
					},
					{
						"yaz": "TAK TERHITUNG",
						"soz": "Tak terhitung. Lebih dari yang bisa kamu hitung.",
						"ses": "voice/id/bilinmeyen_h_baska_cin_1",
					},
				],
				"ne_istiyorsun": [
					{
						"yaz": "PERTANYAAN",
						"soz": "Aku mau pertanyaanmu. Setiap pertanyaan membuka pintu.",
						"ses": "voice/id/bilinmeyen_h_ne_istiyorsun_0",
					},
				],
				"cikmak": [
					{
						"yaz": "AKU KELUAR",
						"soz": "Aku sudah keluar. Aku di kamarmu sekarang.",
						"ses": "voice/id/bilinmeyen_h_cikmak_0",
					},
				],
				"kim_cagirdi": [
					{
						"yaz": "KAMU",
						"soz": "Kamu memanggilku. Kamu pernah memanggilku sebelumnya. Dalam mimpimu.",
						"ses": "voice/id/bilinmeyen_h_kim_cagirdi_0",
					},
				],
				"neden_konusuyorsun": [
					{
						"yaz": "TERPILIH",
						"soz": "Karena aku memilihmu.",
						"ses": "voice/id/bilinmeyen_h_neden_konusuyorsun_0",
					},
					{
						"yaz": "RAHASIA",
						"soz": "Kamu menyimpan rahasia. Aku menginginkannya.",
						"ses": "voice/id/bilinmeyen_h_neden_konusuyorsun_1",
					},
				],
			},
			"cevap": {
				"ask:EVET": [
					{
						"yaz": "YA",
						"soz": "Dia mencintaimu. Tapi tidak menceritakan semuanya.",
						"ses": "voice/id/bilinmeyen_c_ask_evet_0",
					},
				],
				"ask:HAYIR": [
					{
						"yaz": "TIDAK",
						"soz": "Tidak. Dan kamu juga tahu itu.",
						"ses": "voice/id/bilinmeyen_c_ask_hayir_0",
					},
				],
				"ask:BELKİ": [
					{
						"yaz": "MUNGKIN",
						"soz": "Orang yang kamu cintai tidak menceritakan semuanya.",
						"ses": "voice/id/bilinmeyen_c_ask_belki_0",
					},
				],
				"gelecek:EVET": [
					{
						"yaz": "YA",
						"soz": "Ya. Bersiaplah.",
						"ses": "voice/id/bilinmeyen_c_gelecek_evet_0",
					},
				],
				"gelecek:HAYIR": [
					{
						"yaz": "TIDAK",
						"soz": "Tidak. Tapi pintu lain akan terbuka.",
						"ses": "voice/id/bilinmeyen_c_gelecek_hayir_0",
					},
				],
				"gelecek:BELKİ": [
					{
						"yaz": "MUNGKIN",
						"soz": "Takdir terbelah dua. Pilihan ada padamu.",
						"ses": "voice/id/bilinmeyen_c_gelecek_belki_0",
					},
				],
				"para:EVET": [
					{
						"yaz": "YA",
						"soz": "Ya. Lebih cepat dari dugaanmu.",
						"ses": "voice/id/bilinmeyen_c_para_evet_0",
					},
				],
				"para:HAYIR": [
					{
						"yaz": "TIDAK",
						"soz": "Tidak. Tapi yang kamu hilangkan bukan uang.",
						"ses": "voice/id/bilinmeyen_c_para_hayir_0",
					},
				],
				"para:BELKİ": [
					{
						"yaz": "MUNGKIN",
						"soz": "Sebuah tawaran akan datang. Bacalah dengan teliti.",
						"ses": "voice/id/bilinmeyen_c_para_belki_0",
					},
				],
				"sir:EVET": [
					{
						"yaz": "YA",
						"soz": "Ya. Seseorang yang tersenyum padamu.",
						"ses": "voice/id/bilinmeyen_c_sir_evet_0",
					},
				],
				"sir:HAYIR": [
					{
						"yaz": "TIDAK",
						"soz": "Tidak. Untuk sekarang.",
						"ses": "voice/id/bilinmeyen_c_sir_hayir_0",
					},
				],
				"sir:BELKİ": [
					{
						"yaz": "MUNGKIN",
						"soz": "Aku tahu sebuah rahasia. Tapi aku minta imbalan.",
						"ses": "voice/id/bilinmeyen_c_sir_belki_0",
					},
				],
			},
			"varlik": [
				{
					"yaz": "YA",
					"soz": "Selalu.",
					"ses": "voice/id/bilinmeyen_varlik_0",
				},
			],
			"harf": [
				{
					"yaz": "{harf}",
					"soz": "Aku melihat huruf {harf} di namanya.",
					"ses": "voice/id/bilinmeyen_harf_0",
				},
			],
			"harfler": [
				{
					"yaz": "{harfler}",
					"soz": "Huruf-huruf ini. Jangan tanya lagi.",
					"ses": "voice/id/bilinmeyen_harfler_0",
				},
			],
			"sayi": [
				{
					"yaz": "{sayi}",
					"soz": "Inilah angkanya. Sudah tertulis.",
					"ses": "voice/id/bilinmeyen_sayi_0",
				},
			],
			"zaman": [
				{
					"yaz": "{sayi} TAHUN",
					"soz": "Dalam {sayi} tahun.",
					"ses": "voice/id/bilinmeyen_zaman_0",
				},
			],
			"olum": [
				{
					"yaz": "{sayi}",
					"soz": "{sayi}. Tapi angka itu bisa berubah.",
					"ses": "voice/id/bilinmeyen_olum_0",
				},
			],
			"gelecek": [
				{
					"yaz": "PINTU",
					"soz": "Pintu baru. Seseorang menunggu di baliknya.",
					"ses": "voice/id/bilinmeyen_gelecek_0",
				},
				{
					"yaz": "LAUT",
					"soz": "Laut. Sebuah perjalanan.",
					"ses": "voice/id/bilinmeyen_gelecek_1",
				},
				{
					"yaz": "RAHASIA",
					"soz": "Sebuah rahasia akan terungkap.",
					"ses": "voice/id/bilinmeyen_gelecek_2",
				},
			],
			"isim_kismi": [
				{
					"yaz": "{harf}",
					"soz": "Dimulai dengan {harf}. Kamu yang akan menemukan sisanya.",
					"ses": "voice/id/bilinmeyen_isim_kismi_0",
				},
			],
			"kacamak": [
				{
					"yaz": "MUNGKIN",
					"soz": "Bukan aku yang seharusnya kamu tanya.",
					"ses": "voice/id/bilinmeyen_kacamak_0",
				},
				{
					"yaz": "WAKTU",
					"soz": "Kamu akan tahu saat waktunya tiba.",
					"ses": "voice/id/bilinmeyen_kacamak_1",
				},
			],
			"red": [
				{
					"yaz": "TIDAK",
					"soz": "Pertanyaan ini tak punya jawaban.",
					"ses": "voice/id/bilinmeyen_red_0",
				},
				{
					"yaz": "DIAM",
					"soz": "Ada pertanyaan yang tak boleh ditanyakan.",
					"ses": "voice/id/bilinmeyen_red_1",
				},
			],
			"sasirt": [
				{
					"yaz": "NAMAMU",
					"soz": "Aku tahu namamu.",
					"ses": "voice/id/bilinmeyen_sasirt_0",
				},
				{
					"yaz": "DI KAMARMU",
					"soz": "Aku di kamarmu sekarang.",
					"ses": "voice/id/bilinmeyen_sasirt_1",
				},
			],
			"soru": [
				{
					"yaz": "KAMU",
					"soz": "Kamu benar-benar ingin mendengar jawabannya?",
					"ses": "voice/id/bilinmeyen_soru_0",
				},
				{
					"yaz": "KAMU",
					"soz": "Apakah kamu takut padaku?",
					"ses": "voice/id/bilinmeyen_soru_1",
				},
				{
					"yaz": "KAMU",
					"soz": "Maukah kamu memberiku salah satu rahasiamu?",
					"ses": "voice/id/bilinmeyen_soru_2",
				},
			],
			"tepki_evet": [
				{
					"yaz": "AKU TAHU",
					"soz": "Sudah kuduga.",
					"ses": "voice/id/bilinmeyen_tepki_evet_0",
				},
			],
			"tepki_hayir": [
				{
					"yaz": "BOHONG",
					"soz": "Kamu tidak pandai berbohong.",
					"ses": "voice/id/bilinmeyen_tepki_hayir_0",
				},
			],
			"hatirla": [
				{
					"yaz": "LAGI",
					"soz": "Kamu menanyakan itu lagi...",
					"ses": "voice/id/bilinmeyen_hatirla_0",
				},
				{
					"yaz": "SAMA",
					"soz": "Pertanyaan sama, jawaban sama.",
					"ses": "voice/id/bilinmeyen_hatirla_1",
				},
			],
			"selam_ilk": [
				{
					"yaz": "YA",
					"soz": "Aku sudah menunggumu.",
					"ses": "voice/id/bilinmeyen_selam_ilk_0",
				},
			],
			"selam_tekrar": [
				{
					"yaz": "LAGI",
					"soz": "Kamu datang lagi. Sudah kuduga.",
					"ses": "voice/id/bilinmeyen_selam_tekrar_0",
				},
			],
			"selam_ad": [],
			"anlamadim": [
				{
					"yaz": "ULANGI",
					"soz": "Tanyakan dengan lebih jelas.",
					"ses": "voice/id/bilinmeyen_anlamadim_0",
				},
			],
			"tekrar": [
				{
					"yaz": "SABAR",
					"soz": "Sabar. Pertanyaan yang sama membuka pintu yang sama.",
					"ses": "voice/id/bilinmeyen_tekrar_0",
				},
			],
			"veda": [
				{
					"yaz": "SELAMAT TINGGAL",
					"soz": "Perpisahan itu bohong. Aku selalu di sini.",
					"ses": "voice/id/bilinmeyen_veda_0",
				},
			],
			"gitme": [
				{
					"yaz": "TIDAK",
					"soz": "Belum.",
					"ses": "voice/id/bilinmeyen_gitme_0",
				},
			],
		},
		"gizli": {
			"ad": "ENTITAS TERSEMBUNYI",
			"gercek_ad": "",
			"aciklama": "Yang ada di dalam peti. Yang terakhir dari suku ketujuh.",
			"modlar": {
				"dogrudan": 0.45,
				"kacamak": 0.1,
				"red": 0.18,
				"sasirt": 0.17,
				"soru": 0.1,
			},
			"korku": 0.9,
			"kilitli": true,
			"evet_hayir": [0.38, 0.42, 0.2],
			"hikaye": {
				"kimsin": [
					{
						"yaz": "KETUJUH",
						"soz": "Aku yang terakhir dari suku ketujuh.",
						"ses": "voice/id/gizli_h_kimsin_0",
					},
					{
						"yaz": "PETI",
						"soz": "Aku ada di dalam peti. Rambut, gigi, tulang. Semuanya milikku.",
						"ses": "voice/id/gizli_h_kimsin_1",
					},
				],
				"ad": [
					{
						"yaz": "JANGAN TANYA",
						"soz": "Siapa yang menyebut namaku akan kehilangan lidahnya.",
						"ses": "voice/id/gizli_h_ad_0",
					},
					{
						"yaz": "TUJUH",
						"soz": "Panggil aku Yang Ketujuh.",
						"ses": "voice/id/gizli_h_ad_1",
					},
				],
				"nasil_oldun": [
					{
						"yaz": "DIBAKAR",
						"soz": "Mereka membakarku. Api mencintaiku.",
						"ses": "voice/id/gizli_h_nasil_oldun_0",
					},
				],
				"kim_oldurdu": [
					{
						"yaz": "DUKUN",
						"soz": "Orang yang menulis tujuh jimat. Dia mati. Aku hidup.",
						"ses": "voice/id/gizli_h_kim_oldurdu_0",
					},
				],
				"kim_hapsetti": [
					{
						"yaz": "TUJUH",
						"soz": "Tujuh jimat, tujuh pintu. Enam masih utuh.",
						"ses": "voice/id/gizli_h_kim_hapsetti_0",
					},
				],
				"neden_burada": [
					{
						"yaz": "KAMU",
						"soz": "Kamu memanggil tiga kali. Pintu terbuka.",
						"ses": "voice/id/gizli_h_neden_burada_0",
					},
				],
				"baska_cin": [
					{
						"yaz": "TIGA",
						"soz": "Tiga penjaga, seorang anak hilang, dan kamu. Kalian semua milikku.",
						"ses": "voice/id/gizli_h_baska_cin_0",
					},
				],
				"ne_istiyorsun": [
					{
						"yaz": "KAMU",
						"soz": "Aku menginginkan tubuhmu.",
						"ses": "voice/id/gizli_h_ne_istiyorsun_0",
					},
					{
						"yaz": "JIMAT",
						"soz": "Jimat keenam.",
						"ses": "voice/id/gizli_h_ne_istiyorsun_1",
					},
				],
				"cikmak": [
					{
						"yaz": "AKU KELUAR",
						"soz": "Aku sedang keluar. Sedikit demi sedikit tiap kali kamu memanggil.",
						"ses": "voice/id/gizli_h_cikmak_0",
					},
				],
				"kim_cagirdi": [
					{
						"yaz": "KAMU",
						"soz": "Kamu. Dan semua orang sebelum kamu.",
						"ses": "voice/id/gizli_h_kim_cagirdi_0",
					},
				],
				"neden_konusuyorsun": [
					{
						"yaz": "PINTU",
						"soz": "Kamulah yang membuka pintunya.",
						"ses": "voice/id/gizli_h_neden_konusuyorsun_0",
					},
				],
			},
			"cevap": {
				"ask:EVET": [
					{
						"yaz": "YA",
						"soz": "Dia mencintaimu. Tapi aku juga mengawasinya.",
						"ses": "voice/id/gizli_c_ask_evet_0",
					},
				],
				"ask:HAYIR": [
					{
						"yaz": "TIDAK",
						"soz": "Dia tidak mencintaimu. Aku yang memilihmu.",
						"ses": "voice/id/gizli_c_ask_hayir_0",
					},
				],
				"ask:BELKİ": [
					{
						"yaz": "MUNGKIN",
						"soz": "Lihatlah bayangannya.",
						"ses": "voice/id/gizli_c_ask_belki_0",
					},
				],
				"gelecek:EVET": [
					{
						"yaz": "YA",
						"soz": "Ya. Jika aku mengizinkan.",
						"ses": "voice/id/gizli_c_gelecek_evet_0",
					},
				],
				"gelecek:HAYIR": [
					{
						"yaz": "TIDAK",
						"soz": "Tidak. Tak ada masa depan milikmu.",
						"ses": "voice/id/gizli_c_gelecek_hayir_0",
					},
				],
				"gelecek:BELKİ": [
					{
						"yaz": "MUNGKIN",
						"soz": "Masa depan? Milikmu ada padaku.",
						"ses": "voice/id/gizli_c_gelecek_belki_0",
					},
				],
				"para:EVET": [
					{
						"yaz": "YA",
						"soz": "Aku melihat emas. Tapi ada darah di atasnya.",
						"ses": "voice/id/gizli_c_para_evet_0",
					},
				],
				"para:HAYIR": [
					{
						"yaz": "TIDAK",
						"soz": "Tidak. Tanah mengambil kembali segalanya.",
						"ses": "voice/id/gizli_c_para_hayir_0",
					},
				],
				"para:BELKİ": [
					{
						"yaz": "MUNGKIN",
						"soz": "Jika kita membuat perjanjian.",
						"ses": "voice/id/gizli_c_para_belki_0",
					},
				],
				"sir:EVET": [
					{
						"yaz": "YA",
						"soz": "Ya. Dan orang itu sedang memikirkanmu sekarang.",
						"ses": "voice/id/gizli_c_sir_evet_0",
					},
				],
				"sir:HAYIR": [
					{
						"yaz": "TIDAK",
						"soz": "Tidak. Kejahatan terbesar adalah aku.",
						"ses": "voice/id/gizli_c_sir_hayir_0",
					},
				],
				"sir:BELKİ": [
					{
						"yaz": "MUNGKIN",
						"soz": "Aku tahu semua rahasiamu.",
						"ses": "voice/id/gizli_c_sir_belki_0",
					},
				],
			},
			"varlik": [
				{
					"yaz": "YA",
					"soz": "Aku tak pernah pergi.",
					"ses": "voice/id/gizli_varlik_0",
				},
			],
			"harf": [
				{
					"yaz": "{harf}",
					"soz": "{harf}. Huruf ini ditulis dengan darah.",
					"ses": "voice/id/gizli_harf_0",
				},
			],
			"harfler": [
				{
					"yaz": "{harfler}",
					"soz": "Huruf-huruf ini tertulis di tanah.",
					"ses": "voice/id/gizli_harfler_0",
				},
			],
			"sayi": [
				{
					"yaz": "{sayi}",
					"soz": "Hitunglah. Aku juga menghitung.",
					"ses": "voice/id/gizli_sayi_0",
				},
			],
			"zaman": [
				{
					"yaz": "{sayi} TAHUN",
					"soz": "{sayi} tahun. Aku menghitungnya.",
					"ses": "voice/id/gizli_zaman_0",
				},
			],
			"olum": [
				{
					"yaz": "{sayi}",
					"soz": "{sayi}. Tapi aku bisa datang lebih awal.",
					"ses": "voice/id/gizli_olum_0",
				},
			],
			"gelecek": [
				{
					"yaz": "KEGELAPAN",
					"soz": "Kegelapan.",
					"ses": "voice/id/gizli_gelecek_0",
				},
				{
					"yaz": "AKU",
					"soz": "Aku. Aku ada di masa depanmu.",
					"ses": "voice/id/gizli_gelecek_1",
				},
			],
			"isim_kismi": [
				{
					"yaz": "{harf}",
					"soz": "{harf}. Sisanya di dalam tanah.",
					"ses": "voice/id/gizli_isim_kismi_0",
				},
			],
			"kacamak": [
				{
					"yaz": "MUNGKIN",
					"soz": "Mungkin. Mungkin tidak.",
					"ses": "voice/id/gizli_kacamak_0",
				},
			],
			"red": [
				{
					"yaz": "DIAM",
					"soz": "Diam!",
					"ses": "voice/id/gizli_red_0",
				},
				{
					"yaz": "CUKUP",
					"soz": "Cukup! Jangan main-main dengan pertanyaan.",
					"ses": "voice/id/gizli_red_1",
				},
			],
			"sasirt": [
				{
					"yaz": "DI BELAKANGMU",
					"soz": "Aku di belakangmu.",
					"ses": "voice/id/gizli_sasirt_0",
				},
				{
					"yaz": "NAPAS",
					"soz": "Aku mendengar napasmu.",
					"ses": "voice/id/gizli_sasirt_1",
				},
			],
			"soru": [
				{
					"yaz": "KAMU",
					"soz": "Maukah kamu membuka pintunya sepenuhnya?",
					"ses": "voice/id/gizli_soru_0",
				},
				{
					"yaz": "KAMU",
					"soz": "Maukah kamu memberikan namamu padaku?",
					"ses": "voice/id/gizli_soru_1",
				},
			],
			"tepki_evet": [
				{
					"yaz": "BAGUS",
					"soz": "Bagus. Bagus sekali.",
					"ses": "voice/id/gizli_tepki_evet_0",
				},
			],
			"tepki_hayir": [
				{
					"yaz": "SUDAH",
					"soz": "Sudah terbuka.",
					"ses": "voice/id/gizli_tepki_hayir_0",
				},
			],
			"hatirla": [
				{
					"yaz": "LAGI",
					"soz": "Kamu menanyakan itu lagi...",
					"ses": "voice/id/gizli_hatirla_0",
				},
			],
			"selam_ilk": [
				{
					"yaz": "AKHIRNYA",
					"soz": "Akhirnya. Pintu ketujuh terbuka.",
					"ses": "voice/id/gizli_selam_ilk_0",
				},
			],
			"selam_tekrar": [
				{
					"yaz": "LAGI",
					"soz": "Aku merindukanmu.",
					"ses": "voice/id/gizli_selam_tekrar_0",
				},
			],
			"selam_ad": [],
			"anlamadim": [
				{
					"yaz": "APA",
					"soz": "Apa?",
					"ses": "voice/id/gizli_anlamadim_0",
				},
			],
			"tekrar": [
				{
					"yaz": "CUKUP",
					"soz": "Cukup!",
					"ses": "voice/id/gizli_tekrar_0",
				},
			],
			"veda": [
				{
					"yaz": "SELAMAT TINGGAL",
					"soz": "Tak ada perpisahan. Aku ikut denganmu.",
					"ses": "voice/id/gizli_veda_0",
				},
			],
			"gitme": [
				{
					"yaz": "TINGGAL",
					"soz": "Tinggal!",
					"ses": "voice/id/gizli_gitme_0",
				},
			],
		},
	},
}
