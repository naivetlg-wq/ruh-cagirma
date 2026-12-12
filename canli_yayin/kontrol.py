# -*- coding: utf-8 -*-
"""RUH ÇAĞIRMA – Canlı Yayın Kontrolcüsü

TikTok LIVE (TikFinity) -> hediye çözümleme -> yapay zekâ cümlesi (Gemini) -> Türkçe ses
-> Godot oyunu (WebSocket) . Yönetim paneli: http://127.0.0.1:8765

Çalıştırma:  python kontrol.py        (Windows paketinde: BASLAT.bat)"""
import asyncio
import collections
import itertools
import json
import os
import random
import sys
import time
import webbrowser

import aiohttp
from aiohttp import web

import ayarlar as A
import hediyeler as H
import yapay_zeka as Z
from hafiza import Hafiza
from seslendirme import Seslendirici

try:
    sys.stdout.reconfigure(encoding="utf-8", errors="replace")
except Exception:
    pass


def simdi() -> float:
    return time.time()


class Kontrol:
    def __init__(self):
        self.ay = A.oku()
        self.hafiza = Hafiza()
        self.yedek = Z.YedekYazar()
        self.ses = Seslendirici()
        self.seri = H.SeriTakip()
        self.oturum: aiohttp.ClientSession = None

        self.metin_modeli = ""
        self.ses_modeli = ""
        self.gemini_durum = "Başlatılıyor"
        self.gemini_hata = ""

        self.tf = {"bagli": False, "son_olay": 0.0, "izleyici": 0, "hata": "", "begeni": 0, "yorum": 0}
        self.oyunlar = set()

        self._sayac = itertools.count(1)
        self.kuyruk = []                       # bekleyen konuşma işleri
        self._kuyruk_var = asyncio.Event()
        self.hazir = asyncio.Queue(maxsize=1)  # sesi hazırlanmış, sırası gelen konuşma
        self.hazirlanan = None
        self.konusan = None
        self._bitti = {}
        self.son_cumleler = collections.deque(maxlen=8)
        self.son_aktivite = simdi()
        self.korunma_bitis = 0.0

        self.gunluk = collections.deque(maxlen=120)
        self.son_hediyeler = collections.deque(maxlen=40)
        self.katalog = {}

    # ---------------- günlük ----------------
    def yaz(self, metin: str, tur: str = "bilgi"):
        satir = {"t": time.strftime("%H:%M:%S"), "tur": tur, "metin": metin}
        self.gunluk.append(satir)
        print(f"[{satir['t']}] {metin}")
        try:
            with open(A.KAYIT_DOSYASI, "a", encoding="utf-8") as f:
                f.write(f"{time.strftime('%Y-%m-%d')} {satir['t']} {metin}\n")
        except OSError:
            pass

    # ---------------- Gemini ----------------
    async def gemini_hazirla(self):
        anahtar = self.ay.get("gemini_anahtar", "")
        self.metin_modeli = self.ay.get("metin_modeli", "")
        self.ses_modeli = self.ay.get("ses_modeli", "")
        if not anahtar:
            self.gemini_durum = "Anahtar yok: hazır cümleler + Microsoft Ahmet sesi kullanılıyor"
            return
        try:
            modeller = await Z.model_listesi(self.oturum, anahtar)
            m, s = Z.modelleri_sec(modeller)
            self.metin_modeli = self.metin_modeli or m
            self.ses_modeli = self.ses_modeli or s
            self.gemini_hata = ""
            if self.metin_modeli and self.ses_modeli:
                self.gemini_durum = "Hazır"
            else:
                self.gemini_durum = "Uygun model bulunamadı"
            self.yaz(f"Gemini hazır. Metin: {self.metin_modeli or '-'} | Ses: {self.ses_modeli or '-'}")
        except Exception as e:
            self.gemini_durum = "Bağlanamadı"
            self.gemini_hata = str(e)
            self.yaz(f"Gemini'ye bağlanılamadı: {e}", "hata")

    # ---------------- oyuna gönder ----------------
    async def oyuna(self, mesaj: dict):
        olu = []
        for ws in list(self.oyunlar):
            try:
                await ws.send_str(json.dumps(mesaj, ensure_ascii=False))
            except Exception:
                olu.append(ws)
        for ws in olu:
            self.oyunlar.discard(ws)

    # ---------------- hediye ----------------
    async def hediye_isle(self, d: dict, adet: int, test: bool = False):
        kimlik = str(d.get("uniqueId") or d.get("userId") or "bilinmeyen")
        ad = H.konusma_adi(d.get("nickname", ""), kimlik)
        hediye = str(d.get("giftName") or f"hediye #{d.get('giftId', '?')}")
        try:
            birim = int(d.get("diamondCount") or 0)
        except (TypeError, ValueError):
            birim = 0
        toplam = birim * adet
        k = self.katalog.setdefault(hediye, {"ad": hediye, "elmas": birim, "resim": d.get("giftPictureUrl", ""), "sayi": 0})
        k["sayi"] += adet
        k["elmas"] = birim or k["elmas"]

        olay, kural = H.olay_bul(hediye, adet, toplam, self.ay)
        self.son_hediyeler.appendleft({"t": time.strftime("%H:%M:%S"), "kullanici": kimlik, "ad": ad, "hediye": hediye,
                                       "adet": adet, "elmas": toplam, "olay": olay or "", "kural": bool(kural), "test": test})
        etiket = A.OLAYLAR[olay][0] if olay else "olay yok"
        self.yaz(f"{'[TEST] ' if test else ''}🎁 {ad} -> {adet} x {hediye} ({toplam} elmas) => {etiket}", "hediye")
        if not olay:
            return
        self.son_aktivite = simdi()
        gecmis = self.hafiza.ozet(kimlik)
        if not test:
            self.hafiza.hediye_ekle(kimlik, ad, hediye, adet, olay, toplam)
        korunuyor = simdi() < self.korunma_bitis
        if olay == "muska":
            self.korunma_bitis = simdi() + 30
        tr_hediye = H.turkce_hediye(hediye)
        await self.oyuna({"tip": "olay", "olay": olay, "kullanici": ad, "hediye": tr_hediye, "adet": adet,
                          "korunuyor": korunuyor})
        onem = A.OLAYLAR[olay][1]
        self._kuyruga({"tur": "hediye", "oncelik": onem * 100000 + toplam, "kimlik": kimlik, "ad": ad,
                       "hediye": tr_hediye, "adet": adet, "olay": olay, "gecmis": gecmis, "korunuyor": korunuyor,
                       "test": test})

    def _kuyruga(self, is_: dict):
        is_["no"] = next(self._sayac)
        # aynı kişi + aynı olay zaten bekliyorsa birleştir (ör. arka arkaya güller)
        if is_["tur"] == "hediye":
            for eski in self.kuyruk:
                if eski["tur"] == "hediye" and eski["kimlik"] == is_["kimlik"] and eski["olay"] == is_["olay"]:
                    eski["adet"] += is_["adet"]
                    eski["oncelik"] = max(eski["oncelik"], is_["oncelik"])
                    return
        self.kuyruk.append(is_)
        sinir = int(self.ay.get("kuyruk_siniri", 6))
        while len(self.kuyruk) > sinir:
            en_dusuk = min(self.kuyruk, key=lambda x: (x["oncelik"], -x["no"]))
            self.kuyruk.remove(en_dusuk)
            self.yaz(f"Kuyruk dolu, konuşma atlandı: {en_dusuk.get('ad', 'sessizlik')} ({en_dusuk.get('olay', en_dusuk['tur'])})", "uyari")
        self._kuyruk_var.set()

    # ---------------- konuşma hazırlama ----------------
    async def _cumle(self, is_: dict) -> str:
        if is_["tur"] == "elle":
            return is_["metin"]
        anahtar = self.ay.get("gemini_anahtar", "")
        son = list(self.son_cumleler)
        if anahtar and self.metin_modeli:
            try:
                if is_["tur"] == "hediye":
                    istem = Z.istem_hediye(is_["ad"], is_["hediye"], is_["adet"], is_["olay"], is_["gecmis"], son, is_["korunuyor"])
                elif is_["tur"] == "takip":
                    istem = Z.istem_takip(is_["ad"], son)
                else:
                    ornek = [f'{r["hediye"].split("|")[0]}: {A.OLAYLAR[r["olay"]][0]}' for r in self.ay["kurallar"][:8]]
                    istem = Z.istem_sessizlik(son, self.tf["izleyici"], random.sample(ornek, min(2, len(ornek))))
                return await Z.gemini_yaz(self.oturum, anahtar, self.metin_modeli, istem)
            except Exception as e:
                self.gemini_hata = f"Metin: {e}"
                self.yaz(f"Gemini cümle kuramadı, hazır cümle kullanılıyor ({e})", "uyari")
        if is_["tur"] == "hediye":
            return self.yedek.hediye(is_["ad"], is_["hediye"], is_["adet"], is_["olay"], is_["gecmis"], is_["korunuyor"])
        if is_["tur"] == "takip":
            return self.yedek.takip(is_["ad"])
        return self.yedek.sessizlik()

    async def hazirlayici(self):
        while True:
            await self._kuyruk_var.wait()
            if not self.kuyruk:
                self._kuyruk_var.clear()
                continue
            is_ = max(self.kuyruk, key=lambda x: (x["oncelik"], -x["no"]))
            self.kuyruk.remove(is_)
            if not self.kuyruk:
                self._kuyruk_var.clear()
            self.hazirlanan = is_
            try:
                metin = await self._cumle(is_)
                self.son_cumleler.append(metin)
                if is_["tur"] == "hediye" and not is_.get("test"):
                    self.hafiza.soz_ekle(is_["kimlik"], metin)
                yol, sure = await self.ses.uret(self.oturum, self.ay, self.ses_modeli, metin)
                is_["metin"], is_["dosya"], is_["sure"] = metin, yol, sure
            except Exception as e:
                self.yaz(f"Konuşma hazırlanamadı: {e}", "hata")
                self.hazirlanan = None
                continue
            self.hazirlanan = None
            await self.hazir.put(is_)

    async def oynatici(self):
        while True:
            is_ = await self.hazir.get()
            self.konusan = is_
            self.son_aktivite = simdi()
            self.yaz(f"🗣 {is_['metin']}", "konusma")
            if not is_.get("dosya"):
                await asyncio.sleep(0.5)
            elif not self.oyunlar:
                self.yaz("Oyun bağlı değil, konuşma oynatılamadı.", "uyari")
                await asyncio.sleep(1.0)
            else:
                kimlik = f"k{is_['no']}"
                olay = asyncio.Event()
                self._bitti[kimlik] = olay
                await self.oyuna({"tip": "konus", "id": kimlik, "dosya": os.path.abspath(is_["dosya"]),
                                  "metin": is_["metin"], "kullanici": is_.get("ad", ""), "onem": is_["oncelik"]})
                try:
                    await asyncio.wait_for(olay.wait(), timeout=(is_["sure"] or 20.0) + 10.0)
                except asyncio.TimeoutError:
                    pass
                self._bitti.pop(kimlik, None)
            self.konusan = None
            self.son_aktivite = simdi()
            await asyncio.sleep(0.5)

    def mesgul(self) -> bool:
        return bool(self.kuyruk or self.hazirlanan or self.konusan or not self.hazir.empty())

    # ---------------- zamanlayıcı ----------------
    async def zamanlayici(self):
        while True:
            await asyncio.sleep(1.0)
            for d, adet in self.seri.zaman_asimi():
                await self.hediye_isle(d, adet)
            sessiz = float(self.ay.get("sessizlik_saniye", 45))
            if self.oyunlar and not self.mesgul() and simdi() - self.son_aktivite > sessiz:
                self.son_aktivite = simdi()
                self._kuyruga({"tur": "sessizlik", "oncelik": 0, "ad": ""})
                if random.random() < 0.6:
                    await self.oyuna({"tip": "olay", "olay": random.choice(["mum_titret", "fisilti"]), "kullanici": "",
                                      "hediye": "", "adet": 0, "korunuyor": False})

    # ---------------- TikFinity ----------------
    async def tikfinity(self):
        bekle = 2.0
        while True:
            adres = self.ay.get("tikfinity_adres") or A.VARSAYILAN["tikfinity_adres"]
            try:
                async with self.oturum.ws_connect(adres, heartbeat=20, timeout=aiohttp.ClientWSTimeout(ws_close=5)) as ws:
                    self.tf.update(bagli=True, hata="")
                    self.yaz(f"TikFinity'ye bağlanıldı ({adres})")
                    bekle = 2.0
                    async for msg in ws:
                        if msg.type != aiohttp.WSMsgType.TEXT:
                            continue
                        try:
                            j = json.loads(msg.data)
                        except ValueError:
                            continue
                        await self._tf_olay(j.get("event", ""), j.get("data") or {})
                self.tf["hata"] = "TikFinity bağlantıyı kapattı"
            except Exception as e:
                self.tf["hata"] = "TikFinity açık değil ya da bağlanamıyor" if isinstance(e, aiohttp.ClientConnectorError) else str(e) or type(e).__name__
            if self.tf["bagli"]:
                self.yaz("TikFinity bağlantısı koptu, yeniden deneniyor...", "uyari")
            self.tf["bagli"] = False
            await asyncio.sleep(bekle)
            bekle = min(bekle * 1.6, 10.0)

    async def _tf_olay(self, olay: str, d: dict):
        if olay and olay != "config":
            self.tf["son_olay"] = simdi()
        if olay == "gift":
            for veri, adet in self.seri.isle(d):
                await self.hediye_isle(veri, adet)
        elif olay == "roomUser":
            try:
                self.tf["izleyici"] = int(d.get("viewerCount") or 0)
            except (TypeError, ValueError):
                pass
        elif olay == "like":
            self.tf["begeni"] = int(d.get("totalLikeCount") or self.tf["begeni"])
        elif olay == "chat":
            self.tf["yorum"] += 1
        elif olay == "follow" and self.ay.get("takipcilere_tesekkur") and len(self.kuyruk) < 2:
            ad = H.konusma_adi(d.get("nickname", ""), d.get("uniqueId", ""))
            self.yaz(f"➕ {ad} takip etti")
            self._kuyruga({"tur": "takip", "oncelik": 50, "ad": ad})

    # ---------------- Godot WebSocket ----------------
    async def oyun_ws(self, istek):
        ws = web.WebSocketResponse(heartbeat=15)
        await ws.prepare(istek)
        self.oyunlar.add(ws)
        self.yaz("🎮 Oyun bağlandı")
        await ws.send_str(json.dumps({"tip": "merhaba"}))
        try:
            async for msg in ws:
                if msg.type != aiohttp.WSMsgType.TEXT:
                    continue
                try:
                    j = json.loads(msg.data)
                except ValueError:
                    continue
                if j.get("tip") == "konusma_bitti":
                    ev = self._bitti.get(j.get("id"))
                    if ev:
                        ev.set()
                elif j.get("tip") == "hata":
                    self.yaz(f"Oyun: {j.get('metin')}", "hata")
        finally:
            self.oyunlar.discard(ws)
            self.yaz("🎮 Oyun bağlantısı kapandı", "uyari")
        return ws

    # ---------------- panel API ----------------
    def _gizli_anahtar(self):
        k = self.ay.get("gemini_anahtar", "")
        return ("••••••••" + k[-4:]) if k else ""

    async def api_durum(self, istek):
        son = self.tf["son_olay"]
        def ozet(x):
            return {"ad": x.get("ad") or "(sessizlik)", "olay": A.OLAYLAR.get(x.get("olay"), (x["tur"],))[0], "adet": x.get("adet", 0)}
        return web.json_response({
            "tikfinity": {**self.tf, "son_olay_sn": round(simdi() - son) if son else None},
            "oyun": {"bagli": bool(self.oyunlar)},
            "gemini": {"durum": self.gemini_durum, "metin_modeli": self.metin_modeli, "ses_modeli": self.ses_modeli,
                       "hata": self.gemini_hata or self.ses.son_hata, "ses_kaynagi": self.ses.son_kaynak},
            "kuyruk": [ozet(x) for x in sorted(self.kuyruk, key=lambda x: -x["oncelik"])],
            "hazirlanan": ozet(self.hazirlanan) if self.hazirlanan else None,
            "konusan": {"ad": self.konusan.get("ad", ""), "metin": self.konusan.get("metin", "")} if self.konusan else None,
            "suren_seriler": self.seri.suren(),
            "gunluk": list(self.gunluk)[-60:],
            "son_hediyeler": list(self.son_hediyeler),
            "katalog": sorted(self.katalog.values(), key=lambda x: x["elmas"]),
            "hafiza": self.hafiza.istatistik(),
            "korunma_kalan": max(0, round(self.korunma_bitis - simdi())),
        })

    async def api_ayarlar_al(self, istek):
        veri = dict(self.ay)
        veri["gemini_anahtar"] = self._gizli_anahtar()
        return web.json_response({"ayarlar": veri, "olaylar": {k: v[0] for k, v in A.OLAYLAR.items()},
                                  "sesler": A.GEMINI_SESLERI})

    async def api_ayarlar_yaz(self, istek):
        gelen = await istek.json()
        if str(gelen.get("gemini_anahtar", "")).startswith("••"):
            gelen.pop("gemini_anahtar")
        eski = dict(self.ay)
        self.ay = A.temizle(gelen, self.ay)
        A.yaz(self.ay)
        self.yaz("Ayarlar kaydedildi")
        if any(self.ay.get(k) != eski.get(k) for k in ("gemini_anahtar", "metin_modeli", "ses_modeli")):
            await self.gemini_hazirla()
        return web.json_response({"tamam": True})

    async def api_test_hediye(self, istek):
        g = await istek.json()
        try:
            adet = max(1, int(g.get("adet", 1)))
            elmas = max(0, int(g.get("elmas", 1)))
        except (TypeError, ValueError):
            return web.json_response({"hata": "sayı hatalı"}, status=400)
        d = {"uniqueId": g.get("kullanici") or "test_izleyici", "nickname": g.get("kullanici") or "Test",
             "giftName": g.get("hediye") or "Rose", "diamondCount": elmas, "repeatEnd": True}
        await self.hediye_isle(d, adet, test=True)
        return web.json_response({"tamam": True})

    async def api_olay(self, istek):
        g = await istek.json()
        olay = g.get("olay")
        if olay not in A.OLAYLAR:
            return web.json_response({"hata": "olay yok"}, status=400)
        await self.oyuna({"tip": "olay", "olay": olay, "kullanici": g.get("kullanici", "Test"), "hediye": "", "adet": 1,
                          "korunuyor": False})
        return web.json_response({"tamam": True})

    async def api_konus(self, istek):
        g = await istek.json()
        metin = Z.temizle_cikti(str(g.get("metin", "")))
        if metin:
            self._kuyruga({"tur": "elle", "oncelik": 10 ** 9, "metin": metin, "ad": "Sen"})
        return web.json_response({"tamam": True})

    async def api_sustur(self, istek):
        self.kuyruk.clear()
        self._kuyruk_var.clear()
        while not self.hazir.empty():
            self.hazir.get_nowait()
        for ev in self._bitti.values():
            ev.set()
        await self.oyuna({"tip": "sustur"})
        self.yaz("⏹ Susturuldu, kuyruk temizlendi", "uyari")
        return web.json_response({"tamam": True})

    async def api_hafiza_sil(self, istek):
        self.hafiza.sil()
        self.yaz("İzleyici hafızası silindi", "uyari")
        return web.json_response({"tamam": True})

    async def api_ses_dene(self, istek):
        g = await istek.json()
        ay = dict(self.ay)
        if g.get("ses"):
            ay["ses"] = g["ses"]
        metin = g.get("metin") or "Bu gece aramızda cesur biri var mı? Bir gül gönderin... bakalım kim cevap verecek."
        yol, _ = await self.ses.uret(self.oturum, ay, self.ses_modeli, metin)
        if not yol:
            return web.json_response({"hata": self.ses.son_hata or "ses üretilemedi"}, status=500)
        return web.json_response({"adres": "/ses/" + os.path.basename(yol), "kaynak": self.ses.son_kaynak})

    async def ses_dosyasi(self, istek):
        ad = os.path.basename(istek.match_info["ad"])
        yol = os.path.join(A.SESLER, ad)
        if not os.path.isfile(yol):
            raise web.HTTPNotFound()
        return web.FileResponse(yol)

    async def panel(self, istek):
        return web.FileResponse(A.PANEL_HTML, headers={"Cache-Control": "no-store"})

    # ---------------- başlat ----------------
    async def baslat(self, tarayici=True):
        self.oturum = aiohttp.ClientSession(trust_env=True)
        app = web.Application(client_max_size=1024 ** 2)
        app.add_routes([
            web.get("/", self.panel),
            web.get("/oyun", self.oyun_ws),
            web.get("/api/durum", self.api_durum),
            web.get("/api/ayarlar", self.api_ayarlar_al),
            web.post("/api/ayarlar", self.api_ayarlar_yaz),
            web.post("/api/test_hediye", self.api_test_hediye),
            web.post("/api/olay", self.api_olay),
            web.post("/api/konus", self.api_konus),
            web.post("/api/sustur", self.api_sustur),
            web.post("/api/hafiza_sil", self.api_hafiza_sil),
            web.post("/api/ses_dene", self.api_ses_dene),
            web.get("/ses/{ad}", self.ses_dosyasi),
        ])
        calistirici = web.AppRunner(app, access_log=None)
        await calistirici.setup()
        try:
            await web.TCPSite(calistirici, "127.0.0.1", A.PANEL_PORT).start()
        except OSError:
            print(f"\n!!! {A.PANEL_PORT} numaralı kapı kullanımda. Kontrol programı zaten açık olabilir.\n")
            await asyncio.sleep(8)
            raise SystemExit(1)
        adres = f"http://127.0.0.1:{A.PANEL_PORT}"
        self.yaz(f"Yönetim paneli: {adres}")
        await self.gemini_hazirla()
        if tarayici:
            webbrowser.open(adres)
        await asyncio.gather(self.tikfinity(), self.hazirlayici(), self.oynatici(), self.zamanlayici())


def main():
    print("=" * 60)
    print("  RUH ÇAĞIRMA – Canlı Yayın Kontrolcüsü")
    print("  Bu pencereyi yayın boyunca açık bırak.")
    print("=" * 60)
    if sys.platform == "win32":
        asyncio.set_event_loop_policy(asyncio.WindowsSelectorEventLoopPolicy())
    try:
        asyncio.run(Kontrol().baslat(tarayici="--tarayici-acma" not in sys.argv))
    except KeyboardInterrupt:
        pass


if __name__ == "__main__":
    main()
