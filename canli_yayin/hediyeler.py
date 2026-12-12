# -*- coding: utf-8 -*-
"""Hediye çözümleme: seri (combo) hesabı, hediye -> oyun olayı eşleştirmesi, konuşulacak isim."""
import re
import time
import unicodedata

import ayarlar as A


# ---------------- isim ----------------
_KABA = {
    # yayında okunmaması gereken kelimeler (kısaltılmış liste; içinde geçen isimler okunmaz)
    "amk", "aq", "orospu", "oros", "piç", "pic", "sik", "yarra", "yarak", "göt", "got", "pezevenk",
    "ibne", "kahpe", "fuck", "shit", "bitch", "nigg", "porn", "sex", "seks", "hitler", "nazi",
}


def _harf_sayisi(s: str) -> int:
    return sum(1 for ch in s if ch.isalpha())


def _sadelestir(s: str) -> str:
    out = []
    for ch in s:
        cat = unicodedata.category(ch)
        if ch.isalnum() or ch in " -'":
            out.append(ch)
        elif ch in "._":
            out.append(" ")
        elif cat.startswith("Z"):
            out.append(" ")
    s = re.sub(r"\s+", " ", "".join(out)).strip()
    kesik = re.sub(r"[\s\d]+$", "", s).strip()   # sondaki rakamlar: ahmet1987 -> ahmet
    if _harf_sayisi(kesik) >= 2:
        s = kesik
    return s


def kaba_mi(metin: str) -> bool:
    kelimeler = re.findall(r"[a-zçğıöşü]+", (metin or "").lower())
    for w in kelimeler:
        for k in _KABA:
            if (len(k) <= 4 and w == k) or (len(k) > 4 and w.startswith(k)):
                return True
    return False


def konusma_adi(takma_ad: str, kullanici_adi: str) -> str:
    """Seslendirmede okunacak isim: okunabilir takma ad, yoksa sadeleştirilmiş kullanıcı adı."""
    for aday in (takma_ad or "", kullanici_adi or ""):
        s = _sadelestir(aday)
        if _harf_sayisi(s) >= 2:
            s = s[:22].strip()
            kucuk = s.lower().replace(" ", "")
            if any(k in kucuk for k in _KABA):
                return "bir misafir"
            return s
    return "isimsiz misafir"


# ---------------- eşleştirme ----------------
def _norm(s: str) -> str:
    return re.sub(r"\s+", " ", (s or "").strip().casefold())


def olay_bul(hediye_adi: str, adet: int, elmas_toplam: int, ay: dict):
    """(olay, kural) döndürür. Kural tablosundaki en yüksek uygun adet seçilir."""
    ad = _norm(hediye_adi)
    en_iyi = None
    for kural in ay.get("kurallar", []):
        adlar = [_norm(x) for x in str(kural.get("hediye", "")).split("|") if x.strip()]
        if ad in adlar and adet >= int(kural.get("adet", 1)):
            if en_iyi is None or int(kural["adet"]) > int(en_iyi["adet"]):
                en_iyi = kural
    if en_iyi:
        return en_iyi["olay"], en_iyi
    if ay.get("bilinmeyen_hediye_elmasla", True):
        for sinir, olay in A.ELMAS_BASAMAKLARI:
            if elmas_toplam <= sinir:
                return olay, None
    return None, None


# ---------------- seri (combo) takibi ----------------
class SeriTakip:
    """TikTok'ta güller gibi seri gönderilebilen hediyeler (giftType == 1) seri bitene kadar
    birçok olay olarak gelir; her biri o ana kadarki toplamı (repeatCount) taşır.
    Seri bitince (repeatEnd) tek bir hediye olarak sayılır. Bitiş haberi gelmezse
    6 saniye sessizlikten sonra son sayı ile kapatılır."""

    ZAMAN_ASIMI = 6.0

    def __init__(self):
        self._acik = {}   # anahtar -> {veri, adet, zaman}

    @staticmethod
    def _anahtar(d: dict) -> str:
        return f"{d.get('uniqueId') or d.get('userId')}|{d.get('giftId') or d.get('giftName')}|{d.get('groupId', '')}"

    def isle(self, d: dict):
        """Ham TikFinity hediye verisi alır. Bitmiş hediyeleri liste olarak döndürür."""
        try:
            adet = int(d.get("repeatCount") or 1)
        except (TypeError, ValueError):
            adet = 1
        seri_mi = int(d.get("giftType") or 0) == 1
        bitti = bool(d.get("repeatEnd")) or not seri_mi
        k = self._anahtar(d)
        if bitti:
            onceki = self._acik.pop(k, None)
            if onceki and adet < onceki["adet"]:
                adet = onceki["adet"]
            return [(d, adet)]
        self._acik[k] = {"veri": d, "adet": max(adet, self._acik.get(k, {}).get("adet", 0)), "zaman": time.time()}
        return []

    def zaman_asimi(self):
        simdi = time.time()
        biten = []
        for k in list(self._acik):
            if simdi - self._acik[k]["zaman"] > self.ZAMAN_ASIMI:
                x = self._acik.pop(k)
                biten.append((x["veri"], x["adet"]))
        return biten

    def suren(self):
        return [{"kullanici": x["veri"].get("uniqueId", ""), "hediye": x["veri"].get("giftName", ""), "adet": x["adet"]}
                for x in self._acik.values()]


# Konuşmada hediye adının Türkçesi (TikTok adları çoğunlukla İngilizce gelir)
_TR = {
    "rose": "gül", "heart me": "kalp", "finger heart": "parmak kalp", "heart": "kalp", "lion": "aslan",
    "whale diving": "balina", "whale": "balina", "diamond": "elmas", "tiktok": "TikTok", "gg": "GG",
    "ice cream cone": "dondurma", "doughnut": "çörek", "perfume": "parfüm", "universe": "evren",
    "galaxy": "galaksi", "corgi": "korgi", "money gun": "para tabancası", "sports car": "spor araba",
    "rocket": "roket", "planet": "gezegen", "love you": "seni seviyorum", "hand hearts": "el kalbi",
    "amulet": "muska", "evil eye": "nazar boncuğu",
}


def turkce_hediye(ad: str) -> str:
    return _TR.get(_norm(ad), ad)
