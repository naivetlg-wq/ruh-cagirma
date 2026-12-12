# -*- coding: utf-8 -*-
"""Ayarlar, klasörler ve olay kataloğu.

Bütün kullanıcı ayarları  veri/ayarlar.json  dosyasında saklanır (yönetim panelinden değişir).
Bu dosya GitHub'a gönderilmez (Gemini anahtarı içerir)."""
import copy
import json
import os
import sys
import threading

# ---------------- klasörler ----------------
if getattr(sys, "frozen", False):          # PyInstaller ile .exe yapıldıysa
    ANA_KLASOR = os.path.dirname(sys.executable)
    PAKET_KLASOR = getattr(sys, "_MEIPASS", ANA_KLASOR)
else:
    ANA_KLASOR = os.path.dirname(os.path.abspath(__file__))
    PAKET_KLASOR = ANA_KLASOR

VERI = os.environ.get("RUH_VERI") or os.path.join(ANA_KLASOR, "veri")
SESLER = os.path.join(VERI, "sesler")
AYAR_DOSYASI = os.path.join(VERI, "ayarlar.json")
HAFIZA_DOSYASI = os.path.join(VERI, "izleyiciler.json")
KAYIT_DOSYASI = os.path.join(VERI, "kayit.txt")
PANEL_HTML = os.path.join(PAKET_KLASOR, "panel.html")

PANEL_PORT = 8765

# ---------------- oyun olayları ----------------
# kimlik: (paneldeki ad, önem 1-6, yapay zekâya anlatım)
OLAYLAR = {
    "mum_titret":    ("Mumlar titresin", 1, "mumların alevleri titredi, sanki biri üfledi"),
    "fisilti":       ("Karanlıktan fısıltı", 2, "karanlıktan, kulağın dibinden bir fısıltı geldi"),
    "tahta_hareket": ("Ruh tahtası hareket etsin", 3, "fincan tahtanın üstünde kendiliğinden kaydı ve hediye gönderenin adını harf harf yazdı"),
    "kapi_acilir":   ("Kapı kendiliğinden açılsın", 3, "odanın kapısı gıcırdayarak kendiliğinden açıldı, içeri buz gibi bir rüzgâr doldu, sonra kapı çarptı"),
    "muska":         ("Muska / koruma", 3, "muska odayı korumaya aldı: mumlar altın rengine döndü, varlık bir süre geri çekildi"),
    "mumlar_soner":  ("Bütün mumlar sönsün", 4, "odadaki bütün mumlar aynı anda söndü, oda zifiri karanlığa gömüldü"),
    "cin_gorunur":   ("Cin ortaya çıksın", 5, "cin karanlıktan çıkıp göründü, hırladı ve güldü"),
    "buyuk_saldiri": ("En büyük paranormal saldırı", 6, "en büyük paranormal saldırı başladı: oda sarsıldı, mumlar söndü, fincan çıldırdı, cin çığlık attı"),
}

# Tabloda olmayan bir hediye gelirse, toplam elmas değerine göre olay seçilir.
ELMAS_BASAMAKLARI = [
    (5, "mum_titret"),
    (30, "fisilti"),
    (99, "tahta_hareket"),
    (499, "kapi_acilir"),
    (1999, "mumlar_soner"),
    (9999, "cin_gorunur"),
    (10 ** 12, "buyuk_saldiri"),
]

# Gemini sesleri (Google'ın tanımıyla). Korku için en uygunları başta.
GEMINI_SESLERI = [
    ("Algenib", "kısık, pürüzlü (önerilen)"),
    ("Enceladus", "nefesli, fısıltıya yakın"),
    ("Charon", "anlatıcı, ağırbaşlı"),
    ("Gacrux", "olgun, derin"),
    ("Orus", "sert"),
    ("Alnilam", "sert, tok"),
    ("Iapetus", "net"),
    ("Schedar", "dengeli"),
    ("Achernar", "yumuşak"),
    ("Kore", "kararlı (kadın)"),
    ("Despina", "pürüzsüz (kadın)"),
    ("Sulafat", "sıcak (kadın)"),
]

VARSAYILAN = {
    "tiktok_kullanici": "",
    "tikfinity_adres": "ws://127.0.0.1:21213/",
    "gemini_anahtar": "",
    "metin_modeli": "",      # boş = otomatik seç
    "ses_modeli": "",        # boş = otomatik seç
    "ses": "Algenib",
    "ses_stili": "Derin, kısık ve yavaş; korku filmindeki gizemli bir anlatıcı gibi, cümle aralarında kısa duraklamalarla, yer yer fısıltıya düşerek.",
    "yedek_ses": "tr-TR-AhmetNeural",
    "sessizlik_saniye": 45,
    "kuyruk_siniri": 6,
    "bilinmeyen_hediye_elmasla": True,
    "takipcilere_tesekkur": True,
    "sorular_acik": True,
    "soru_bekleme_saniye": 60,
    "begeni_esigi": 200,
    "seans_dakika": 15,
    "ofke_hedefi": 1000,
    "dua_acik": True,
    "kurallar": [
        {"hediye": "Rose|Gül", "adet": 1, "olay": "mum_titret"},
        {"hediye": "Rose|Gül", "adet": 5, "olay": "tahta_hareket"},
        {"hediye": "Rose|Gül", "adet": 10, "olay": "kapi_acilir"},
        {"hediye": "Muska|Amulet|Evil Eye|Nazar", "adet": 1, "olay": "muska"},
        {"hediye": "Heart Me|Finger Heart|Heart|Kalp", "adet": 1, "olay": "fisilti"},
        {"hediye": "Diamond|Elmas", "adet": 1, "olay": "mumlar_soner"},
        {"hediye": "Lion|Aslan", "adet": 1, "olay": "cin_gorunur"},
        {"hediye": "Whale diving|Whale|Balina", "adet": 1, "olay": "buyuk_saldiri"},
    ],
}

_kilit = threading.Lock()


def klasorleri_hazirla():
    os.makedirs(SESLER, exist_ok=True)


def oku() -> dict:
    klasorleri_hazirla()
    veri = copy.deepcopy(VARSAYILAN)
    try:
        with open(AYAR_DOSYASI, "r", encoding="utf-8") as f:
            kayitli = json.load(f)
        if isinstance(kayitli, dict):
            veri.update({k: v for k, v in kayitli.items() if k in VARSAYILAN})
    except FileNotFoundError:
        pass
    except Exception as e:  # bozuk dosya: varsayılanla devam et
        print("[ayarlar] okunamadı, varsayılanlar kullanılıyor:", e)
    return veri


def yaz(veri: dict) -> None:
    klasorleri_hazirla()
    with _kilit:
        gecici = AYAR_DOSYASI + ".tmp"
        with open(gecici, "w", encoding="utf-8") as f:
            json.dump(veri, f, ensure_ascii=False, indent=2)
        os.replace(gecici, AYAR_DOSYASI)


def temizle(gelen: dict, eski: dict) -> dict:
    """Panelden gelen ayarları doğrular."""
    yeni = copy.deepcopy(eski)
    for k, v in gelen.items():
        if k not in VARSAYILAN:
            continue
        if k == "kurallar":
            kurallar = []
            for r in v if isinstance(v, list) else []:
                ad = str(r.get("hediye", "")).strip()
                olay = str(r.get("olay", ""))
                if not ad or olay not in OLAYLAR:
                    continue
                try:
                    adet = max(1, int(r.get("adet", 1)))
                except (TypeError, ValueError):
                    adet = 1
                kurallar.append({"hediye": ad, "adet": adet, "olay": olay})
            yeni[k] = kurallar
        elif isinstance(VARSAYILAN[k], bool):
            yeni[k] = bool(v)
        elif isinstance(VARSAYILAN[k], int):
            try:
                yeni[k] = max({"sessizlik_saniye": 5, "soru_bekleme_saniye": 5, "begeni_esigi": 0, "seans_dakika": 3, "ofke_hedefi": 10}.get(k, 1), int(v))
            except (TypeError, ValueError):
                pass
        else:
            yeni[k] = str(v).strip()
    return yeni
