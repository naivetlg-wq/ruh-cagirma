# -*- coding: utf-8 -*-
"""Yapay zekâ konuşma motoru (Google Gemini).

Gemini'ye ulaşılamazsa (anahtar yok, kota doldu, internet yok) yayın durmasın diye
hazır kalıplardan rastgele, tekrar etmeyen cümleler kurulur."""
import asyncio
import json
import random
import re

import aiohttp

import ayarlar as A

API = "https://generativelanguage.googleapis.com/v1beta"

SISTEM = """Sen "Ruh Çağırma" adlı Türk korku oyununun TikTok canlı yayınındaki gizemli sunucu sesisin.
Ekranda mumlarla aydınlanan bir ruh çağırma odası, tahta ve cam fincan var. Odada "Kara Ruh" denen öfkeli bir cin dolaşıyor.
İzleyiciler hediye gönderince odada paranormal olaylar oluyor; sen o anı izleyiciye anlatıyorsun.

Kurallar:
- Sadece Türkçe konuş. 1 ya da 2 kısa cümle, en fazla 24 kelime.
- Hediye gönderen kişiye adıyla hitap et; adı aynen yaz, değiştirme, çevirme.
- Korku atmosferini koru: gizemli, karanlık, sinematik. Dabbe, Siccin gibi Türk cin filmlerinin havası.
- Her seferinde farklı kelimeler ve farklı bir giriş kullan. Sana verilen son cümleleri asla tekrar etme.
- Kişi daha önce geldiyse onu hatırladığını hissettir ve geçmişine kısaca değin.
- Gerektiğinde izleyicileri yayına katılmaya, cesaret göstermeye davet et.
- Gerçek kişileri tehdit etme, aşağılama. Küfür, cinsellik, kan-vahşet tasviri, intihar, din adamlarını ya da dinleri aşağılama yok.
- Para, jeton, fiyat sayısı söyleme. Yapay zekâ olduğunu söyleme. Emoji, etiket, tırnak işareti kullanma.
- Sadece söylenecek cümleyi yaz; açıklama ekleme."""


# ---------------- model seçimi ----------------
def _surum(ad: str) -> float:
    m = re.search(r"gemini-(\d+(?:\.\d+)?)", ad)
    return float(m.group(1)) if m else 0.0


def modelleri_sec(modeller: list):
    """ListModels sonucundan en uygun metin ve ses modelini seçer."""
    metin, ses = [], []
    for m in modeller:
        ad = m.get("name", "").replace("models/", "")
        yontem = m.get("supportedGenerationMethods", [])
        if "generateContent" not in yontem or not ad.startswith("gemini-"):
            continue
        if "tts" in ad:
            ses.append(ad)
        elif "flash" in ad and not any(x in ad for x in ("image", "live", "audio", "embedding", "thinking", "exp", "computer", "robotics", "native")):
            metin.append(ad)

    def puan_metin(ad):
        return (_surum(ad), "lite" not in ad, "preview" not in ad, -len(ad))

    def puan_ses(ad):
        return ("flash" in ad, "lite" not in ad, _surum(ad), "preview" not in ad, -len(ad))

    metin.sort(key=puan_metin, reverse=True)
    ses.sort(key=puan_ses, reverse=True)
    return (metin[0] if metin else ""), (ses[0] if ses else "")


async def model_listesi(oturum: aiohttp.ClientSession, anahtar: str) -> list:
    async with oturum.get(f"{API}/models", params={"pageSize": "1000"}, headers={"x-goog-api-key": anahtar},
                          timeout=aiohttp.ClientTimeout(total=15)) as r:
        veri = await r.json(content_type=None)
        if r.status != 200:
            raise RuntimeError(_hata_metni(veri, r.status))
        return veri.get("models", [])


def _hata_metni(veri, durum) -> str:
    try:
        return f"{durum}: {veri['error']['message'][:200]}"
    except Exception:
        return f"HTTP {durum}"


# ---------------- istem (prompt) ----------------
def istem_hediye(ad: str, hediye: str, adet: int, olay: str, gecmis: dict, son_cumleler: list, korunuyor: bool) -> str:
    etiket, onem, anlatim = A.OLAYLAR[olay]
    satirlar = [
        f"Olay: {ad} adlı izleyici {adet} adet '{hediye}' hediyesi gönderdi.",
        f"Odada şimdi olan: {anlatim}.",
        f"Olayın şiddeti (1-6): {onem}.",
    ]
    if korunuyor and olay in ("cin_gorunur", "buyuk_saldiri"):
        satirlar.append("Not: Biraz önce biri muska gönderdi. Varlık göründü ama muskanın ışığı onu geri püskürttü; yine de öfkeli ve geri gelecek.")
    if gecmis.get("yeni"):
        satirlar.append(f"{ad} bu yayına ilk kez hediye gönderiyor.")
    else:
        if gecmis.get("bu_yayinda"):
            satirlar.append(f"{ad} bu yayında daha önce şunları gönderdi: {', '.join(gecmis['bu_yayinda'])}.")
        if gecmis.get("onceki_yayinlarda"):
            satirlar.append(f"{ad} önceki gecelerde de gelmişti ve şunları göndermişti: {', '.join(gecmis['onceki_yayinlarda'])}.")
        if gecmis.get("son_soylenenler"):
            satirlar.append("Ona daha önce söylediklerin (tekrar etme): " + " / ".join(gecmis["son_soylenenler"]))
    if son_cumleler:
        satirlar.append("Yayında son söylediğin cümleler (bunlara benzeme): " + " / ".join(son_cumleler[-5:]))
    satirlar.append(f"Şimdi {ad} kişisine hitap eden cümleni yaz.")
    return "\n".join(satirlar)


def istem_sessizlik(son_cumleler: list, izleyici: int, ornek_hediyeler: list) -> str:
    satirlar = [
        "Yayın bir süredir sessiz, kimse hediye göndermiyor.",
        f"Şu an yayında yaklaşık {izleyici} izleyici var." if izleyici else "",
        "İzleyicileri ürpertici bir şekilde katılmaya davet et. Doğrudan kimsenin adını söyleme.",
    ]
    if ornek_hediyeler:
        satirlar.append("İstersen şu hediyelerden birinin odada ne yapacağını ima et: " + "; ".join(ornek_hediyeler))
    if son_cumleler:
        satirlar.append("Yayında son söylediğin cümleler (bunlara benzeme): " + " / ".join(son_cumleler[-5:]))
    return "\n".join(s for s in satirlar if s)


def istem_takip(ad: str, son_cumleler: list) -> str:
    return (f"{ad} adlı izleyici yayını takip etmeye başladı. Ona kısa, ürpertici bir hoş geldin de.\n"
            + ("Son cümlelerin (benzeme): " + " / ".join(son_cumleler[-5:]) if son_cumleler else ""))


def temizle_cikti(metin: str) -> str:
    metin = (metin or "").strip()
    metin = re.sub(r"[\"“”«»*_#`]", "", metin)
    metin = re.sub(r"\s+", " ", metin).strip()
    if len(metin) > 240:
        kesik = metin[:240]
        nokta = max(kesik.rfind("."), kesik.rfind("!"), kesik.rfind("?"))
        metin = kesik[: nokta + 1] if nokta > 60 else kesik
    return metin


async def gemini_yaz(oturum, anahtar: str, model: str, istem: str) -> str:
    govde = {
        "systemInstruction": {"parts": [{"text": SISTEM}]},
        "contents": [{"role": "user", "parts": [{"text": istem}]}],
        "generationConfig": {"temperature": 1.05, "topP": 0.95, "maxOutputTokens": 600},
        "safetySettings": [
            {"category": "HARM_CATEGORY_DANGEROUS_CONTENT", "threshold": "BLOCK_ONLY_HIGH"},
        ],
    }
    async with oturum.post(f"{API}/models/{model}:generateContent", json=govde,
                           headers={"x-goog-api-key": anahtar}, timeout=aiohttp.ClientTimeout(total=12)) as r:
        veri = await r.json(content_type=None)
        if r.status != 200:
            raise RuntimeError(_hata_metni(veri, r.status))
    parcalar = veri.get("candidates", [{}])[0].get("content", {}).get("parts", [])
    metin = " ".join(p.get("text", "") for p in parcalar if not p.get("thought"))
    metin = temizle_cikti(metin)
    if len(metin) < 4:
        raise RuntimeError("boş cevap")
    return metin


# ---------------- hazır kalıplar (yedek) ----------------
KALIP = {
    "mum_titret": [
        "{ad}... Hoş geldin. Ruhlar seni fark etti.",
        "{ad}, mumlar senin için titriyor. Bu odada nefesini hissettiler.",
        "Bak {ad}, alevler eğildi. Birisi senin geldiğini fısıldadı.",
        "{ad}, gülün karanlıkta kokuyor. Ve o koku birini uyandırıyor.",
    ],
    "fisilti": [
        "{ad}... duydun mu? Karanlıktan biri senin adını fısıldadı.",
        "Sessiz olun. {ad} için bir ses geliyor, tam kulağının dibinden.",
        "{ad}, arkanı dönme. Fısıltı senin için.",
    ],
    "tahta_hareket": [
        "{ad}, {adet} {hediye} gönderdin. Bakalım hangi ruh cevap verecek.",
        "Fincan kendi kendine kayıyor. {ad}, ruh senin adını yazıyor.",
        "{ad}... Tahta seni tanıdı. Harf harf adını çiziyor.",
    ],
    "kapi_acilir": [
        "{ad}, kapıyı sen mi açtın? İçeri giren rüzgâr bu dünyadan değil.",
        "Kapı açıldı {ad}. Şimdi kim girdiyse, artık bizimle.",
        "{ad}! O kapı yıllardır kapalıydı. Ne çağırdın sen?",
    ],
    "muska": [
        "{ad}, bizi korumaya mı geldin? Bu evdeki varlık o kadar kolay pes etmez.",
        "Muska yandı {ad}. Bir süre güvendeyiz. Ama sadece bir süre.",
        "{ad}, yedi muskanın biri şimdi bu odada. Varlık geri çekiliyor... şimdilik.",
    ],
    "mumlar_soner": [
        "{ad}... Bütün mumlar söndü. Karanlıkta yalnız değiliz.",
        "Işıklar gitti {ad}. Şimdi gözlerini kapatma.",
        "{ad}, karanlığı sen getirdin. Onun en sevdiği yer burası.",
    ],
    "cin_gorunur": [
        "{ad}! Sen ne yaptın? Onu uyandırdın!",
        "{ad}, o burada. Gözlerinin içine bakıyor.",
        "Ses çıkarmayın. {ad} onu çağırdı ve o geldi.",
    ],
    "buyuk_saldiri": [
        "BU NE! {ad} çok güçlü bir ruhu uyandırdı! Herkes dikkatli olsun!",
        "{ad}! Oda yıkılıyor! Bu varlık hiç bu kadar öfkeli olmamıştı!",
        "Herkes geri çekilsin! {ad} kapıları ardına kadar açtı!",
    ],
}
KALIP_KORUMA = [
    "{ad}, onu uyandırdın ama muska hâlâ yanıyor. Varlık kükredi... ve geri çekildi.",
    "{ad}! Geldi! Ama muskanın ışığına dokunamadı. Bu daha bitmedi.",
]
KALIP_TEKRAR = [
    "{ad}! Seni hatırlıyorum. Geçen sefer bu odada neler olduğunu unuttun mu?",
    "Yine sen {ad}. Ruhlar senin kokunu tanıyor artık.",
    "{ad}, geri döndün. O da seni bekliyordu.",
]
KALIP_SESSIZLIK = [
    "Bu gece aramızda cesur biri var mı?",
    "Bir gül gönderin. Bakalım bu gece kim bizimle iletişim kuracak.",
    "Kapının arkasında bir şey var. Onu uyandıracak kadar cesur musunuz?",
    "Mumlar sabırsızlanıyor. Biri adını tahtaya yazdırmak istemez mi?",
    "Çok sessizsiniz. O sessizliği sever... ama uzun sürmez.",
    "Bu odada kaç kişi var? Bir işaret verin, ruh sizi saysın.",
    "Fincan duruyor. Onu hareket ettirecek biri yok mu?",
]
KALIP_TAKIP = [
    "{ad}, aramıza katıldın. Artık geri dönüş yok.",
    "Hoş geldin {ad}. Ruhlar yeni bir isim duydu.",
]


class YedekYazar:
    def __init__(self):
        self._son = []

    def _sec(self, liste):
        aday = [x for x in liste if x not in self._son] or liste
        s = random.choice(aday)
        self._son = (self._son + [s])[-12:]
        return s

    def hediye(self, ad, hediye, adet, olay, gecmis, korunuyor=False):
        if korunuyor and olay in ("cin_gorunur", "buyuk_saldiri"):
            return self._sec(KALIP_KORUMA).format(ad=ad)
        if not gecmis.get("yeni") and random.random() < 0.45:
            return self._sec(KALIP_TEKRAR).format(ad=ad)
        return self._sec(KALIP[olay]).format(ad=ad, adet=adet, hediye=hediye)

    def sessizlik(self):
        return self._sec(KALIP_SESSIZLIK)

    def takip(self, ad):
        return self._sec(KALIP_TAKIP).format(ad=ad)
