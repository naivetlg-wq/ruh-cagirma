# -*- coding: utf-8 -*-
"""Türkçe seslendirme: önce Gemini TTS (doğal, sinematik), olmazsa Microsoft Ahmet (edge-tts)."""
import asyncio
import base64
import glob
import os
import re
import struct
import time
import uuid

import aiohttp

import ayarlar as A
from yapay_zeka import API, _hata_metni


def _wav_yap(pcm: bytes, oran: int = 24000, kanal: int = 1, bit: int = 16) -> bytes:
    bayt_oran = oran * kanal * bit // 8
    blok = kanal * bit // 8
    ust = b"RIFF" + struct.pack("<I", 36 + len(pcm)) + b"WAVE"
    ust += b"fmt " + struct.pack("<IHHIIHH", 16, 1, kanal, oran, bayt_oran, blok, bit)
    ust += b"data" + struct.pack("<I", len(pcm))
    return ust + pcm


def wav_suresi(veri: bytes) -> float:
    try:
        if veri[:4] != b"RIFF":
            return 0.0
        kanal, oran = struct.unpack("<HI", veri[22:28])
        bit = struct.unpack("<H", veri[34:36])[0]
        i = veri.find(b"data", 36)
        boy = struct.unpack("<I", veri[i + 4:i + 8])[0]
        if boy == 0 or boy > len(veri):
            boy = len(veri) - i - 8
        return boy / float(oran * kanal * bit // 8)
    except Exception:
        return 0.0


def _eski_sesleri_sil(tut: int = 40):
    dosyalar = sorted(glob.glob(os.path.join(A.SESLER, "*.*")), key=os.path.getmtime)
    for d in dosyalar[:-tut]:
        try:
            os.remove(d)
        except OSError:
            pass


class Seslendirici:
    def __init__(self):
        self._bicim = None      # "yeni" ya da "eski": hangi istek biçimi çalıştı
        self.son_hata = ""
        self.son_kaynak = ""

    async def _gemini(self, oturum, anahtar, model, ses, stil, metin):
        def govde(parca, ses_ayari):
            return {"contents": [{"role": "user", "parts": [parca]}],
                    "generationConfig": {"responseModalities": ["AUDIO"],
                                         "speechConfig": {"voiceConfig": ses_ayari}}}
        stilli = {"text": metin, "speech_metadata": {"style": stil}}
        onekli = {"text": f"{stil} Şunu Türkçe seslendir: {metin}"}
        hazir = {"prebuiltVoiceConfig": {"voiceName": ses}}
        dogrudan = {"voice": ses}
        sira = [("a", govde(stilli, hazir)), ("b", govde(stilli, dogrudan)), ("c", govde(onekli, hazir))]
        if self._bicim:
            sira.sort(key=lambda x: x[0] != self._bicim)
        son = None
        for ad, istek in sira:
            async with oturum.post(f"{API}/models/{model}:generateContent", json=istek,
                                   headers={"x-goog-api-key": anahtar},
                                   timeout=aiohttp.ClientTimeout(total=30)) as r:
                veri = await r.json(content_type=None)
                if r.status == 400:
                    son = RuntimeError(_hata_metni(veri, r.status))
                    continue
                if r.status != 200:
                    raise RuntimeError(_hata_metni(veri, r.status))
            for p in veri.get("candidates", [{}])[0].get("content", {}).get("parts", []):
                ic = p.get("inlineData") or p.get("inline_data")
                if ic and ic.get("data"):
                    self._bicim = ad
                    ham = base64.b64decode(ic["data"])
                    if ham[:4] == b"RIFF":
                        return ham
                    tur = ic.get("mimeType") or ic.get("mime_type") or ""
                    m = re.search(r"rate=(\d+)", tur)
                    return _wav_yap(ham, int(m.group(1)) if m else 24000)
            son = RuntimeError("ses verisi dönmedi")
        raise son or RuntimeError("ses üretilemedi")

    async def _edge(self, ses, metin, hedef):
        import edge_tts  # yedek; yalnız gerektiğinde yüklenir
        vekil = os.environ.get("HTTPS_PROXY") or os.environ.get("https_proxy")
        c = edge_tts.Communicate(metin, ses or "tr-TR-AhmetNeural", rate="-12%", pitch="-8Hz", proxy=vekil)
        await asyncio.wait_for(c.save(hedef), timeout=25)

    async def uret(self, oturum, ay: dict, ses_modeli: str, metin: str):
        """(dosya_yolu, süre_saniye) döndürür; süre bilinmiyorsa 0."""
        A.klasorleri_hazirla()
        _eski_sesleri_sil()
        kimlik = f"{int(time.time())}_{uuid.uuid4().hex[:6]}"
        anahtar = ay.get("gemini_anahtar", "")
        if anahtar and ses_modeli:
            try:
                wav = await self._gemini(oturum, anahtar, ses_modeli, ay.get("ses") or "Algenib",
                                         ay.get("ses_stili", ""), metin)
                yol = os.path.join(A.SESLER, kimlik + ".wav")
                with open(yol, "wb") as f:
                    f.write(wav)
                self.son_kaynak = "Gemini " + (ay.get("ses") or "")
                self.son_hata = ""
                return yol, wav_suresi(wav)
            except Exception as e:
                self.son_hata = f"Gemini ses: {e}"
                print("[ses]", self.son_hata)
        try:
            yol = os.path.join(A.SESLER, kimlik + ".mp3")
            await self._edge(ay.get("yedek_ses"), metin, yol)
            self.son_kaynak = "Microsoft Ahmet (yedek)"
            return yol, 0.0
        except Exception as e:
            self.son_hata = (self.son_hata + " | " if self.son_hata else "") + f"yedek ses: {e}"
            print("[ses] yedek de çalışmadı:", e)
            return None, 0.0
