# -*- coding: utf-8 -*-
"""İzleyici hafızası. Yalnızca kullanıcı adı, görünen ad, hediye olayları ve yayın içi
etkileşim sayıları saklanır (veri/izleyiciler.json). Panelden tek tuşla silinir."""
import json
import os
import threading
import time

import ayarlar as A

_MAKS_HEDIYE = 30


class Hafiza:
    def __init__(self, dosya: str = None):
        self.dosya = dosya or A.HAFIZA_DOSYASI
        self._kilit = threading.Lock()
        self.kisiler = {}
        self.yayin_baslangic = time.time()
        try:
            with open(self.dosya, "r", encoding="utf-8") as f:
                self.kisiler = json.load(f)
        except FileNotFoundError:
            pass
        except Exception as e:
            print("[hafiza] okunamadı, boş başlıyor:", e)

    def _kaydet(self):
        os.makedirs(os.path.dirname(self.dosya), exist_ok=True)
        gecici = self.dosya + ".tmp"
        with open(gecici, "w", encoding="utf-8") as f:
            json.dump(self.kisiler, f, ensure_ascii=False)
        os.replace(gecici, self.dosya)

    def ozet(self, kimlik: str) -> dict:
        """Bu hediyeden ÖNCEKİ geçmiş (yapay zekâya verilir)."""
        k = self.kisiler.get(kimlik)
        if not k:
            return {"yeni": True}
        bu_yayin = [h for h in k["hediyeler"] if h["t"] >= self.yayin_baslangic]
        onceki_yayin = [h for h in k["hediyeler"] if h["t"] < self.yayin_baslangic]
        return {
            "yeni": False,
            "toplam_hediye": k.get("toplam", 0),
            "bu_yayinda": [f'{h["adet"]} {h["hediye"]} ({A.OLAYLAR.get(h["olay"], ("?",))[0]})' for h in bu_yayin[-4:]],
            "onceki_yayinlarda": [f'{h["adet"]} {h["hediye"]} ({A.OLAYLAR.get(h["olay"], ("?",))[0]})' for h in onceki_yayin[-4:]],
            "son_gorulme_gun_once": round((time.time() - k.get("son", time.time())) / 86400, 1),
            "son_soylenenler": k.get("son_soz", [])[-3:],
        }

    def hediye_ekle(self, kimlik: str, gorunen: str, hediye: str, adet: int, olay: str, elmas: int):
        with self._kilit:
            k = self.kisiler.setdefault(kimlik, {"ad": gorunen, "ilk": time.time(), "hediyeler": [], "toplam": 0, "elmas": 0})
            k["ad"] = gorunen
            k["son"] = time.time()
            k["toplam"] = k.get("toplam", 0) + 1
            k["elmas"] = k.get("elmas", 0) + int(elmas or 0)
            k["hediyeler"].append({"t": time.time(), "hediye": hediye, "adet": adet, "olay": olay})
            k["hediyeler"] = k["hediyeler"][-_MAKS_HEDIYE:]
            self._kaydet()

    def soz_ekle(self, kimlik: str, soz: str):
        with self._kilit:
            k = self.kisiler.get(kimlik)
            if not k:
                return
            k.setdefault("son_soz", []).append(soz)
            k["son_soz"] = k["son_soz"][-5:]
            self._kaydet()

    def sil(self):
        with self._kilit:
            self.kisiler = {}
            self._kaydet()

    def istatistik(self):
        return {"kisi": len(self.kisiler),
                "bu_yayin": sum(1 for k in self.kisiler.values() if k.get("son", 0) >= self.yayin_baslangic)}
