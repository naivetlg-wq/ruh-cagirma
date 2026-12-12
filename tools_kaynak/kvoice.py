# -*- coding: utf-8 -*-
"""Nöral (Kokoro-82M, çevrimdışı) seslendirme + ruh karakterlerine özel ses işleme."""
import numpy as np, librosa, phonemizer, threading
import kokoro_onnx.tokenizer as T
from kokoro_onnx import Kokoro
from scipy.signal import fftconvolve, butter, sosfilt

KSR = 24000
_k = Kokoro('/home/claude/kokoro/kokoro-q8.onnx', '/home/claude/kokoro/voices.bin')
VOC = _k.tokenizer.vocab
ESPEAK = {"tr": "tr", "en": "en-us", "es": "es", "pt": "pt-br", "id": "id"}

# Karakter -> dil -> ses (karışım ağırlıkları). Türkçe ve Endonezce için İspanyolca sesler
# kullanılır (saf ünlüler, dokunmalı r: telaffuza en yakın ses yapısı).
VOICES = {
    "kara":       {"en": {"am_onyx": 0.6, "bm_lewis": 0.4}, "es": {"em_alex": 1.0}, "pt": {"pm_alex": 0.7, "pm_santa": 0.3},
                   "tr": {"em_alex": 0.8, "am_onyx": 0.2}, "id": {"em_alex": 0.8, "am_onyx": 0.2}},
    "kayip_f":    {"en": {"af_nicole": 0.5, "bf_isabella": 0.5}, "es": {"ef_dora": 1.0}, "pt": {"pf_dora": 1.0},
                   "tr": {"ef_dora": 0.85, "af_nicole": 0.15}, "id": {"ef_dora": 0.85, "af_nicole": 0.15}},
    "kayip_m":    {"en": {"bm_daniel": 0.7, "am_echo": 0.3}, "es": {"em_santa": 1.0}, "pt": {"pm_santa": 1.0},
                   "tr": {"em_santa": 1.0}, "id": {"em_santa": 1.0}},
    "bilinmeyen": {"en": {"af_nicole": 1.0}, "es": {"ef_dora": 0.6, "af_nicole": 0.4}, "pt": {"pf_dora": 0.6, "af_nicole": 0.4},
                   "tr": {"ef_dora": 0.7, "af_nicole": 0.3}, "id": {"ef_dora": 0.7, "af_nicole": 0.3}},
    "gizli":      {"en": {"am_fenrir": 0.6, "am_onyx": 0.4}, "es": {"em_alex": 0.8, "am_fenrir": 0.2}, "pt": {"pm_alex": 0.8, "am_fenrir": 0.2},
                   "tr": {"em_alex": 0.8, "am_fenrir": 0.2}, "id": {"em_alex": 0.8, "am_fenrir": 0.2}},
    "anlatici":   {"en": {"am_onyx": 0.7, "bm_george": 0.3}, "es": {"em_alex": 1.0}, "pt": {"pm_alex": 1.0},
                   "tr": {"em_alex": 0.9, "am_onyx": 0.1}, "id": {"em_alex": 0.9, "am_onyx": 0.1}},
}
_lock = threading.Lock()


def phon(text, lang):
    raw = phonemizer.phonemize(T.Tokenizer.normalize_text(text), ESPEAK[lang], preserve_punctuation=True, with_stress=True)
    raw = raw.replace("ɫ", "l")
    return "".join(c for c in raw if c in VOC).strip()


def style(mix):
    s = None
    for name, w in mix.items():
        v = _k.get_voice_style(name) * w
        s = v if s is None else s + v
    return s


def tts(text, lang, who, speed=0.92):
    p = phon(text, lang)
    with _lock:
        a, sr = _k.create(p, voice=style(VOICES[who][lang]), speed=speed, is_phonemes=True)
    return a.astype(np.float64)


# ---------------- DSP ----------------
def lp(x, f, o=4):
    return sosfilt(butter(o, f, "low", fs=KSR, output="sos"), x, axis=0)


def hp(x, f, o=2):
    return sosfilt(butter(o, f, "high", fs=KSR, output="sos"), x, axis=0)


def norm(x, p=0.9):
    return x / (np.max(np.abs(x)) + 1e-9) * p


def shift(x, semis):
    return librosa.effects.pitch_shift(x.astype(np.float32), sr=KSR, n_steps=semis).astype(np.float64)


def whisperize(x):
    """Sesi fısıltıya çevirir: genlik korunur, faz rastgeleleşir (ses telleri titreşmez)."""
    S = librosa.stft(x.astype(np.float32), n_fft=1024, hop_length=256)
    ph = np.exp(1j * np.random.default_rng(7).uniform(0, 2 * np.pi, S.shape))
    w = librosa.istft(np.abs(S) * ph, hop_length=256, length=len(x))
    return hp(w.astype(np.float64), 300)


def ir(dur, decay, seed):
    r = np.random.default_rng(seed)
    n = int(dur * KSR)
    t = np.arange(n) / KSR
    h = np.stack([lp(r.standard_normal(n), 4500) * np.exp(-t * decay) for _ in range(2)], -1)
    h[: int(0.01 * KSR)] *= np.linspace(0, 1, int(0.01 * KSR))[:, None]
    return h / np.sqrt((h ** 2).sum(0))


def reverb(x, wet, dur=2.0, decay=3.5, seed=1):
    if x.ndim == 1:
        x = np.stack([x, x], -1)
    h = ir(dur, decay, seed)
    out = np.zeros((len(x) + len(h) - 1, 2))
    out[: len(x)] += x * (1 - wet)
    for c in range(2):
        out[:, c] += fftconvolve(x[:, c], h[:, c]) * wet * 1.1
    return out


def trim(out, tail=0.6):
    e = np.abs(out).max(1) if out.ndim == 2 else np.abs(out)
    idx = np.where(e > 0.008)[0]
    if len(idx) == 0:
        return out
    a = max(0, idx[0] - int(0.03 * KSR))
    b = min(len(out), idx[-1] + int(tail * KSR))
    out = out[a:b]
    f = int(0.2 * KSR)
    out[-f:] *= np.linspace(1, 0, f)[:, None] if out.ndim == 2 else np.linspace(1, 0, f)
    return out


def pre_swell(v, amt=0.2, dur=1.0):
    """Kelimelerden önce yükselen ters yankı (hayalet girişi)."""
    pad = int(dur * KSR)
    vv = np.pad(v, (pad, 0))
    rv = reverb(vv[::-1], 1.0, 1.0, 4.0, 4)[::-1]
    rv = rv[len(rv) - len(vv):]
    return vv, rv * amt


# ---------------- KARAKTER SESLERİ ----------------
def kara(text, lang):
    v = tts(text, lang, "kara", 0.88)
    v = shift(v, -4.5)
    t = np.arange(len(v)) / KSR
    grit = np.tanh(norm(v) * 3.0) * (0.6 + 0.4 * np.sin(2 * np.pi * 29 * t))
    sub = shift(v, -12) * 0.35
    out = norm(v) * 0.8 + lp(grit, 2500) * 0.22 + lp(sub, 600)
    out = hp(out, 55)
    vv, sw = pre_swell(out, 0.15, 0.7)
    o = reverb(vv, 0.22, 1.6, 4.0, 3) [: len(vv) + int(1.6 * KSR)]
    o[: len(sw)] += sw
    return norm(trim(o, 0.9), 0.92)


def kayip(text, lang, g):
    v = tts(text, lang, "kayip_" + g, 0.86)
    v = shift(v, -1.0 if g == "f" else -1.5)
    t = np.arange(len(v)) / KSR
    v = v * (1 + 0.1 * np.sin(2 * np.pi * 5.5 * t))
    w = whisperize(v)
    out = norm(v) * 0.75 + norm(w) * 0.3
    out = hp(lp(out, 6000), 120)
    vv, sw = pre_swell(out, 0.18, 0.8)
    o = reverb(vv, 0.38, 2.8, 2.6, 5)
    o[: len(sw)] += sw
    d = int(0.33 * KSR)
    o[d:] += o[:-d] * 0.22  # uzaktan yankı
    return norm(trim(o, 1.2), 0.9)


def bilinmeyen(text, lang):
    v = tts(text, lang, "bilinmeyen", 0.9)
    v = shift(v, -1.0)
    w = whisperize(v)
    mono = norm(v) * 0.4 + norm(w) * 0.75
    mono = hp(lp(mono, 7500), 140)
    # kulağın dibinde: sola yakın, iki kulak arasında 0.5 ms fark, çok az oda
    d = int(0.0005 * KSR) or 1
    L = mono
    R = np.concatenate([np.zeros(d), mono[:-d]]) * 0.45
    st = np.stack([L, R], -1)
    o = reverb(st, 0.1, 0.8, 6.0, 7)
    return norm(trim(o, 0.6), 0.9)


def gizli(text, lang):
    v = tts(text, lang, "gizli", 0.84)
    main = shift(v, -6.0)
    sub = shift(v, -13.0)
    hi = shift(v, 5.0)
    w = whisperize(v)
    t = np.arange(len(v)) / KSR
    ring = main * np.sin(2 * np.pi * 37 * t)
    out = norm(main) * 0.7 + norm(sub) * 0.45 + norm(hi) * 0.12 + norm(w) * 0.35 + norm(ring) * 0.15
    out = np.tanh(norm(out) * 1.6)
    out = hp(lp(out, 5000), 45)
    rw = np.pad(norm(w[::-1]), (0, 0)) * 0.25  # ters fısıltı katmanı
    vv, sw = pre_swell(out, 0.3, 1.0)
    o = reverb(vv, 0.35, 3.0, 2.2, 9)
    o[: len(sw)] += sw
    o[int(1.0 * KSR): int(1.0 * KSR) + len(rw), 1] += rw[: len(o) - int(1.0 * KSR)]
    return norm(trim(o, 1.2), 0.93)


def anlatici(text, lang):
    v = tts(text, lang, "anlatici", 0.85)
    v = shift(v, -2.5)
    w = whisperize(v)
    out = norm(v) * 0.75 + norm(w) * 0.35
    out = hp(lp(out, 7000), 70)
    o = reverb(out, 0.25, 2.0, 3.2, 11)
    return norm(trim(o, 0.9), 0.9)


def render(who, text, lang, g=None):
    if who == "kara":
        return kara(text, lang)
    if who == "kayip":
        return kayip(text, lang, g)
    if who == "bilinmeyen":
        return bilinmeyen(text, lang)
    if who == "gizli":
        return gizli(text, lang)
    return anlatici(text, lang)


def write_ogg(path, x, q=1):
    import subprocess, wave, tempfile, os
    x = np.asarray(x, np.float64)
    if x.ndim == 1:
        x = x[:, None]
    # bilinmeyen dışındakiler mono yeterli (boyut)
    pcm = (np.clip(x, -1, 1) * 32767).astype(np.int16)
    fd, wav = tempfile.mkstemp(suffix=".wav")
    os.close(fd)
    with wave.open(wav, "wb") as w:
        w.setnchannels(pcm.shape[1]); w.setsampwidth(2); w.setframerate(KSR); w.writeframes(pcm.tobytes())
    os.makedirs(os.path.dirname(path), exist_ok=True)
    subprocess.run(["ffmpeg", "-v", "error", "-y", "-i", wav, "-c:a", "libvorbis", "-q:a", str(q), path], check=True)
    os.remove(wav)


def to_mono(x):
    return x.mean(1) if x.ndim == 2 else x
