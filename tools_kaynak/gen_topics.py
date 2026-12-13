import sys, types, os, json, hashlib, asyncio, subprocess
sys.path.insert(0, "/home/claude/ruh-cagirma/tools_kaynak")
os.environ.setdefault("SSL_CERT_FILE", os.path.expanduser("~/.ccr/ca-bundle.crt"))
# Kokoro gerekmiyor (Türkçe Microsoft sesleriyle üretiliyor)
ko = types.ModuleType("kokoro_onnx"); ko.Kokoro = lambda *a, **k: types.SimpleNamespace(tokenizer=types.SimpleNamespace(vocab={}))
kt = types.ModuleType("kokoro_onnx.tokenizer"); kt.Tokenizer = None
sys.modules.update({"kokoro_onnx": ko, "kokoro_onnx.tokenizer": kt, "phonemizer": types.ModuleType("phonemizer")})
import numpy as np, edge_tts
import tr_edge as E, kvoice as K, topics as T

AUDIO = "/home/claude/ruh-cagirma/assets/audio/"
CACHE = "/home/claude/tools/topic_cache/"; os.makedirs(CACHE, exist_ok=True)
VARIANTS = [("kara", None, "kara"), ("kayip", "f", "kayip_f"), ("kayip", "m", "kayip_m"), ("bilinmeyen", None, "bilinmeyen"), ("gizli", None, "gizli")]
ANS = ["evet", "hayir", "belki"]

def mp3(text, who):
    v, r, p = E.TR_VOICE[who]
    return CACHE + who + "_" + hashlib.md5(f"{text}|{v}|{r}|{p}".encode()).hexdigest() + ".mp3"

jobs = []
for tid, kw, *lines in T.TOPICS:
    for a, text in zip(ANS, lines):
        for sp, g, who in VARIANTS:
            rel = f"voice/tr/konu_{tid}_{a}_{sp}" + (f"_{g}" if g else "")
            jobs.append((sp, g, who, text, rel))

async def fetch_all():
    sem = asyncio.Semaphore(8)
    proxy = os.environ.get("HTTPS_PROXY")
    async def one(text, who):
        path = mp3(text, who)
        if os.path.exists(path) and os.path.getsize(path) > 1000: return
        v, r, p = E.TR_VOICE[who]
        async with sem:
            for at in range(5):
                try:
                    await edge_tts.Communicate(text, v, rate=r, pitch=p, proxy=proxy).save(path); return
                except Exception as e:
                    await asyncio.sleep(2 + at * 2)
            print("FAIL", who, text)
    await asyncio.gather(*[one(t, w) for _, _, w, t, _ in {(j[2], j[3]): j for j in jobs}.values()])

def edge_raw(text, who):
    pcm = subprocess.run(["ffmpeg", "-v", "error", "-i", mp3(text, who), "-f", "f32le", "-ac", "1", "-ar", str(K.KSR), "-"], capture_output=True, check=True).stdout
    return np.frombuffer(pcm, np.float32).astype(np.float64)
E.edge_raw = edge_raw

def render(j):
    sp, g, who, text, rel = j
    out = AUDIO + rel + ".ogg"
    if os.path.exists(out): return
    x = K.render(sp, text, "tr", g)
    K.write_ogg(out, x if sp == "bilinmeyen" else K.to_mono(x), 2)

if __name__ == "__main__":
    if sys.argv[1] == "fetch":
        asyncio.run(fetch_all()); print("fetched", len(os.listdir(CACHE)))
    else:
        part, n = int(sys.argv[2]), int(sys.argv[3])
        for i, j in enumerate(jobs):
            if i % n == part: render(j)
        print("render done", part)
