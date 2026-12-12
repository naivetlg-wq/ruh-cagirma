# -*- coding: utf-8 -*-
"""Google Play mağaza listeleme metinleri (dil başına)."""
import os, json

OUT = "/home/claude/spirit_call/google_play"

STORE = {
    "tr-TR": {
        "title": "Ruh Çağırma",
        "short": "Fincanı tahtaya koy, ruhu çağır ve sorularını sor… Bu gece yalnız değilsin.",
        "full": """Karanlık bir oda. Eski bir masa. Üzerinde ruh çağırma tahtası ve ters çevrilmiş bir cam fincan…

RUH ÇAĞIRMA, Türk cin korkusu geleneğinden beslenen, atmosferi yüksek bir paranormal korku oyunudur. Parmağını fincanın üzerine koy, mumlar titresin ve ruhu çağır. Fincan harf harf hareket ederek sana cevap verecek.

👁 GERÇEK BİR SEANS HİSSİ
• Gerçekçi 3D oda, titreyen mum ışıkları, sis ve toz
• Harflerin üzerinde kayan cam fincan, cam sürtünme sesleri ve titreşim
• EVET, HAYIR, rakamlar ve bütün harfler: fincan cevabı tahtada heceler

🕯 DÖRT RUH, DÖRT FARKLI SES
• KARA RUH: Öfkeli, tehditkâr, sandığın bekçisi
• KAYIP RUH: Yıllardır hapsedilmiş, adını hatırlamaya çalışıyor
• BİLİNMEYEN: Sakin ama ürkütücü, sırlarını biliyor
• GİZLİ VARLIK: Kilitli… Onu uyandırmak için seansları tamamla

❤ KENDİ HAYATINI SOR
Aşk, evlilik, para, gelecek ve gizli sırlar… Hazır soruları seç ya da kendi sorunu yaz. Ruh seni hatırlar: aynı soruyu tekrar sorarsan “Yine onu soruyorsun…” der.

😱 BEKLENMEDİK KORKU ANLARI
Mumlar aniden söner, fincan çıldırır, kulağının dibinde fısıltılar duyarsın, gölgeler belirir. Her seans farklıdır.

🎧 Kulaklıkla, ışıklar kapalıyken oyna.
🌐 Türkçe, İngilizce, İspanyolca, Portekizce ve Endonezce. İnternet gerekmez.

Bu oyun tamamen kurgusaldır ve eğlence amaçlıdır.""",
        "keywords": ["ruh çağırma", "korku oyunu", "cin", "ouija", "fincan", "paranormal", "hayalet", "gerilim", "fal", "cin çağırma"],
        "feature_tagline": "Bu gece yalnız değilsin...",
        "captions": ["Ruhu çağır", "Fincan cevabı yazar", "Aşkını, geleceğini sor", "Dört ruh seni bekliyor"],
    },
    "en-US": {
        "title": "The Summoning",
        "short": "Touch the glass, call the spirit and ask your questions. You are not alone.",
        "full": """A dark room. An old table. A spirit board and an upturned glass…

THE SUMMONING is an atmospheric paranormal horror game inspired by Turkish jinn folklore. Put your finger on the glass, watch the candles flicker, and call the spirit. The glass will slide across the board and spell out its answers, letter by letter.

👁 A REAL SÉANCE EXPERIENCE
• Realistic 3D room with flickering candlelight, fog and dust
• A glass that glides over the letters, with glass-scraping sounds and haptics
• YES, NO, numbers and the full alphabet: the spirit spells its answers on the board

🕯 FOUR SPIRITS, FOUR VOICES
• THE DARK ONE: furious and menacing, guardian of the chest
• THE LOST SOUL: imprisoned for years, trying to remember its name
• THE UNKNOWN: calm, whispering… and it knows your secrets
• THE HIDDEN ONE: locked away… complete séances to awaken it

❤ ASK ABOUT YOUR OWN LIFE
Love, marriage, money, your future and hidden secrets. Pick a question or type your own. The spirits remember you: ask the same thing again and they'll say “You are asking that again…”

😱 UNEXPECTED SCARES
Candles blow out, the glass goes wild, whispers right next to your ear, shadows in the dark. Every séance is different.

🎧 Play with headphones, lights off.
🌐 English, Spanish, Portuguese, Indonesian and Turkish. No internet required.

This game is entirely fictional and made for entertainment.""",
        "keywords": ["ouija", "spirit board", "horror game", "séance", "paranormal", "ghost", "jinn", "scary game", "fortune", "summoning"],
        "feature_tagline": "Tonight, you are not alone...",
        "captions": ["Call the spirit", "The glass spells the answer", "Ask about love and fate", "Four spirits are waiting"],
    },
    "es-419": {
        "title": "La Invocación",
        "short": "Toca el vaso, invoca al espíritu y hazle preguntas. Esta noche no estás solo.",
        "full": """Una habitación oscura. Una mesa vieja. Una tabla espiritista y un vaso boca abajo…

LA INVOCACIÓN es un juego de terror paranormal lleno de atmósfera, inspirado en las leyendas turcas de los yinn. Pon tu dedo sobre el vaso, mira cómo tiemblan las velas e invoca al espíritu. El vaso se deslizará por el tablero y deletreará sus respuestas, letra por letra.

👁 UNA SESIÓN REAL
• Habitación 3D realista con velas parpadeantes, niebla y polvo
• Un vaso que se desliza sobre las letras, con sonido de cristal y vibración
• SÍ, NO, números y todo el abecedario (con Ñ): el espíritu deletrea en el tablero

🕯 CUATRO ESPÍRITUS, CUATRO VOCES
• EL OSCURO: furioso y amenazante, guardián del cofre
• EL ALMA PERDIDA: encerrada durante años, intenta recordar su nombre
• EL DESCONOCIDO: sereno, susurrante… y conoce tus secretos
• LA ENTIDAD OCULTA: bloqueada… completa sesiones para despertarla

❤ PREGUNTA POR TU PROPIA VIDA
Amor, matrimonio, dinero, futuro y secretos. Elige una pregunta o escribe la tuya. Los espíritus te recuerdan: si repites una pregunta, te dirán “Otra vez preguntas eso…”

😱 SUSTOS INESPERADOS
Las velas se apagan, el vaso enloquece, susurros junto a tu oído, sombras en la oscuridad. Cada sesión es distinta.

🎧 Juega con auriculares y con la luz apagada.
🌐 Español, inglés, portugués, indonesio y turco. No necesita internet.

Este juego es totalmente ficticio y de entretenimiento.""",
        "keywords": ["ouija", "tabla ouija", "juego de terror", "espiritismo", "paranormal", "fantasma", "invocación", "miedo", "espíritus", "suspenso"],
        "feature_tagline": "Esta noche no estás solo...",
        "captions": ["Invoca al espíritu", "El vaso deletrea la respuesta", "Pregunta por el amor y el destino", "Cuatro espíritus te esperan"],
    },
    "pt-BR": {
        "title": "Invocação",
        "short": "Toque no copo, chame o espírito e faça perguntas. Você não está sozinho.",
        "full": """Um quarto escuro. Uma mesa velha. Um tabuleiro ouija e um copo virado…

INVOCAÇÃO é um jogo de terror paranormal cheio de atmosfera, inspirado nas lendas turcas dos djinns. Coloque o dedo no copo, veja as velas tremerem e chame o espírito. O copo vai deslizar pelo tabuleiro e soletrar as respostas, letra por letra.

👁 UMA SESSÃO DE VERDADE
• Quarto 3D realista com velas tremeluzentes, névoa e poeira
• Um copo que desliza pelas letras, com som de vidro e vibração
• SIM, NÃO, números e o alfabeto completo: o espírito soletra no tabuleiro

🕯 QUATRO ESPÍRITOS, QUATRO VOZES
• O SOMBRIO: furioso e ameaçador, guardião do baú
• A ALMA PERDIDA: aprisionada há anos, tentando lembrar o próprio nome
• O DESCONHECIDO: calmo, sussurrante… e conhece seus segredos
• A ENTIDADE OCULTA: bloqueada… complete sessões para despertá-la

❤ PERGUNTE SOBRE A SUA VIDA
Amor, casamento, dinheiro, futuro e segredos. Escolha uma pergunta ou escreva a sua. Os espíritos lembram de você: repita a pergunta e eles dirão “Você está perguntando isso de novo…”

😱 SUSTOS INESPERADOS
As velas se apagam, o copo enlouquece, sussurros no seu ouvido, sombras no escuro. Cada sessão é diferente.

🎧 Jogue com fones de ouvido e com a luz apagada.
🌐 Português, inglês, espanhol, indonésio e turco. Não precisa de internet.

Este jogo é totalmente fictício e feito para entretenimento.""",
        "keywords": ["tabuleiro ouija", "jogo de terror", "invocação", "espíritos", "paranormal", "fantasma", "copo", "sessão espírita", "medo", "terror"],
        "feature_tagline": "Esta noite você não está sozinho...",
        "captions": ["Chame o espírito", "O copo soletra a resposta", "Pergunte sobre amor e destino", "Quatro espíritos esperam por você"],
    },
    "id": {
        "title": "Pemanggilan Arwah",
        "short": "Sentuh gelas, panggil arwah, dan ajukan pertanyaan. Kamu tidak sendirian.",
        "full": """Kamar yang gelap. Meja tua. Papan pemanggil arwah dan sebuah gelas terbalik…

PEMANGGILAN ARWAH adalah game horor paranormal yang mencekam, terinspirasi dari legenda jin Turki. Letakkan jarimu di atas gelas, lihat lilin berkedip, dan panggil arwahnya. Gelas akan bergerak di atas papan dan mengeja jawabannya huruf demi huruf.

👁 SENSASI RITUAL YANG NYATA
• Kamar 3D realistis dengan cahaya lilin berkedip, kabut, dan debu
• Gelas yang meluncur di atas huruf, dengan suara gesekan kaca dan getaran
• YA, TIDAK, angka, dan seluruh alfabet: arwah mengeja jawabannya di papan

🕯 EMPAT ARWAH, EMPAT SUARA
• ARWAH HITAM: penuh amarah dan ancaman, penjaga peti
• ARWAH TERSESAT: terkurung bertahun-tahun, berusaha mengingat namanya
• YANG TAK DIKENAL: tenang, berbisik… dan tahu rahasiamu
• ENTITAS TERSEMBUNYI: terkunci… selesaikan sesi untuk membangunkannya

❤ TANYAKAN TENTANG HIDUPMU
Cinta, pernikahan, uang, masa depan, dan rahasia tersembunyi. Pilih pertanyaan atau tulis sendiri. Para arwah mengingatmu: tanyakan hal yang sama lagi dan mereka akan berkata “Kamu menanyakan itu lagi…”

😱 KEJUTAN MENGERIKAN
Lilin tiba-tiba padam, gelas bergerak liar, bisikan tepat di telingamu, bayangan di kegelapan. Setiap sesi berbeda.

🎧 Mainkan dengan headphone dan lampu mati.
🌐 Bahasa Indonesia, Inggris, Spanyol, Portugis, dan Turki. Tanpa internet.

Game ini sepenuhnya fiksi dan dibuat untuk hiburan.""",
        "keywords": ["jelangkung", "papan ouija", "game horor", "arwah", "paranormal", "hantu", "jin", "pemanggilan arwah", "seram", "mistis"],
        "feature_tagline": "Malam ini kamu tidak sendirian...",
        "captions": ["Panggil arwahnya", "Gelas mengeja jawabannya", "Tanyakan cinta dan takdirmu", "Empat arwah menunggumu"],
    },
}
# İngiltere ve diğer İngilizce ülkeler aynı metni kullanır; İspanya da es-419 ile aynı (es-ES olarak ayrıca girilir)
STORE["en-GB"] = dict(STORE["en-US"])
STORE["es-ES"] = dict(STORE["es-419"])

if __name__ == "__main__":
    os.makedirs(OUT, exist_ok=True)
    for loc, d in STORE.items():
        assert len(d["title"]) <= 30, loc
        assert len(d["short"]) <= 80, (loc, len(d["short"]))
        assert len(d["full"]) <= 4000, loc
        os.makedirs(f"{OUT}/{loc}", exist_ok=True)
        with open(f"{OUT}/{loc}/magaza_metni.txt", "w", encoding="utf-8") as f:
            f.write(f"UYGULAMA ADI (en fazla 30 karakter):\n{d['title']}\n\n")
            f.write(f"KISA AÇIKLAMA (en fazla 80 karakter):\n{d['short']}\n\n")
            f.write(f"TAM AÇIKLAMA (en fazla 4000 karakter):\n{d['full']}\n\n")
            f.write("ANAHTAR KELİMELER (açıklamada geçiyor; etiket seçerken kullanın):\n" + ", ".join(d["keywords"]) + "\n")
        print(loc, len(d["short"]), len(d["full"]))
    json.dump(STORE, open(f"{OUT}/store_listing.json", "w", encoding="utf-8"), ensure_ascii=False, indent=1)
