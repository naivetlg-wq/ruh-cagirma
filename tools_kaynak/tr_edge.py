# -*- coding: utf-8 -*-
"""TÜRKÇE seslendirmeyi ana dili Türkçe olan Microsoft nöral seslerle (tr-TR Ahmet / Emel) yeniden üretir.
Karakter işleme zinciri kvoice.py ile aynıdır; sadece ham ses kaynağı değişir.
Kullanım: python3 tr_edge.py [test]"""
import asyncio, io, json, os, subprocess, sys, numpy as np
sys.path.insert(0, os.path.dirname(__file__))
os.environ.setdefault("SSL_CERT_FILE", os.path.expanduser("~/.ccr/ca-bundle.crt"))
import edge_tts
import kvoice as K

AHMET, EMEL = "tr-TR-AhmetNeural", "tr-TR-EmelNeural"
# karakter -> (ses, hız, perde)  (perde Hz; hız %)
TR_VOICE = {
    "kara": (AHMET, "-16%", "-10Hz"),
    "kayip_f": (EMEL, "-14%", "-6Hz"),
    "kayip_m": (AHMET, "-12%", "+6Hz"),
    "bilinmeyen": (EMEL, "-20%", "-10Hz"),
    "gizli": (AHMET, "-22%", "-14Hz"),
    "anlatici": (AHMET, "-12%", "-6Hz"),
}
JOBS = "/home/claude/tools/jobs/tr.json"
AUDIO = "/home/claude/spirit_call/assets/audio/"
CACHE = "/home/claude/tools/edge_cache/"


async def _fetch(text, voice, rate, pitch, path):
    proxy = os.environ.get("HTTPS_PROXY") or os.environ.get("https_proxy")
    c = edge_tts.Communicate(text, voice, rate=rate, pitch=pitch, proxy=proxy)
    await c.save(path)


def edge_raw(text, who):
    voice, rate, pitch = TR_VOICE[who]
    os.makedirs(CACHE, exist_ok=True)
    key = f"{who}_{abs(hash((text, voice, rate, pitch)))}"
    mp3 = CACHE + key + ".mp3"
    if not os.path.exists(mp3):
        for attempt in range(4):
            try:
                asyncio.run(_fetch(text, voice, rate, pitch, mp3))
                break
            except Exception as e:
                if attempt == 3:
                    raise
    pcm = subprocess.run(["ffmpeg", "-v", "error", "-i", mp3, "-f", "f32le", "-ac", "1", "-ar", str(K.KSR), "-"],
                         capture_output=True, check=True).stdout
    return np.frombuffer(pcm, np.float32).astype(np.float64)


_orig_tts = K.tts


def tts_tr(text, lang, who, speed=0.9):
    if lang != "tr":
        return _orig_tts(text, lang, who, speed)
    return edge_raw(text, who)


K.tts = tts_tr


# Doğal sese uygun, daha hafif işleme (anlaşılırlık korunur)
def kara(text, lang):
    v = K.tts(text, lang, "kara")
    v = K.shift(v, -3.0)
    t = np.arange(len(v)) / K.KSR
    grit = np.tanh(K.norm(v) * 2.5) * (0.6 + 0.4 * np.sin(2 * np.pi * 29 * t))
    sub = K.shift(v, -12) * 0.3
    out = K.norm(v) * 0.85 + K.lp(grit, 2200) * 0.16 + K.lp(sub, 500)
    out = K.hp(out, 55)
    vv, sw = K.pre_swell(out, 0.14, 0.7)
    o = K.reverb(vv, 0.2, 1.6, 4.0, 3)
    o[: len(sw)] += sw
    return K.norm(K.trim(o, 0.9), 0.92)


def gizli(text, lang):
    v = K.tts(text, lang, "gizli")
    main = K.shift(v, -4.0)
    sub = K.shift(v, -12.0)
    hi = K.shift(v, 7.0)
    w = K.whisperize(v)
    t = np.arange(len(v)) / K.KSR
    ring = main * np.sin(2 * np.pi * 37 * t)
    out = K.norm(main) * 0.75 + K.norm(sub) * 0.4 + K.norm(hi) * 0.1 + K.norm(w) * 0.3 + K.norm(ring) * 0.1
    out = np.tanh(K.norm(out) * 1.4)
    out = K.hp(K.lp(out, 5500), 45)
    rw = K.norm(w[::-1]) * 0.22
    vv, sw = K.pre_swell(out, 0.28, 1.0)
    o = K.reverb(vv, 0.32, 3.0, 2.2, 9)
    o[: len(sw)] += sw
    s0 = int(1.0 * K.KSR)
    o[s0: s0 + len(rw), 1] += rw[: len(o) - s0]
    return K.norm(K.trim(o, 1.2), 0.93)


K.kara = kara
K.gizli = gizli


def run(only=None):
    jobs = json.load(open(JOBS, encoding="utf-8"))
    for i, (who, rel, text, g) in enumerate(jobs):
        if only and i not in only:
            continue
        path = AUDIO + rel + ".ogg"
        if os.path.exists(path) and os.path.getmtime(path) > os.path.getmtime("/home/claude/tools/tr_marker"):
            continue
        x = K.render(who, text, "tr", g)
        K.write_ogg(AUDIO + rel + ".ogg", x if who == "bilinmeyen" else K.to_mono(x), 2)
        if i % 20 == 0:
            print("tr", i, "/", len(jobs), flush=True)
    print("TR BİTTİ", flush=True)


if __name__ == "__main__":
    if len(sys.argv) > 1 and sys.argv[1] == "test":
        out = "/tmp/tr_test/"
        os.makedirs(out, exist_ok=True)
        for who, text, g in [("kara", "Beni uyandırmamalıydın. Arkana bakma.", None),
                             ("kayip", "Adımı hatırlamıyorum... Yıllardır buradayım. Çok üşüyorum.", "f"),
                             ("bilinmeyen", "Sevdiğin kişi sana her şeyi anlatmıyor.", None),
                             ("gizli", "Kapıyı açan sen oldun. Şimdi ben çıkıyorum.", None),
                             ("anlatici", "Bu gece yalnız değilsin...", None)]:
            x = K.render(who, text, "tr", g)
            K.write_ogg(out + who + ".ogg", x if who == "bilinmeyen" else K.to_mono(x), 3)
            print("ok", who)
    else:
        run()
