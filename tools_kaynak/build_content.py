# -*- coding: utf-8 -*-
"""content.py (+ i18n.py çevirileri) -> scripts/data/spirit_content.gd ve dil başına ses işi listesi.
Kullanım:  python3 build_content.py              -> gd + iş listeleri
           python3 build_content.py voices tr    -> o dilin seslendirmelerini üretir (kvoice / Kokoro)
"""
import sys, os, re, json
sys.path.insert(0, os.path.dirname(__file__))
import content as C

LANGS = ["tr", "en", "es", "pt", "id"]
OUT_GD = "/home/claude/spirit_call/scripts/data/spirit_content.gd"
AUDIO = "/home/claude/spirit_call/assets/audio/"
JOBS_DIR = "/home/claude/tools/jobs"

LINE_KEYS = ["varlik", "harf", "harfler", "sayi", "zaman", "olum", "gelecek", "isim_kismi", "kacamak", "red",
             "sasirt", "soru", "tepki_evet", "tepki_hayir", "hatirla", "selam_ilk", "selam_tekrar", "selam_ad",
             "anlamadim", "tekrar", "veda", "gitme"]

try:
    import i18n as I
except ImportError:
    I = None


def tr_(s, lang):
    if lang == "tr" or s == "":
        return s
    d = I.T[lang]
    if s in d:
        return d[s]
    raise KeyError(f"[{lang}] çevirisi yok: {s!r}")


def slug(s):
    s = s.replace("İ", "i").replace("ı", "i").replace("Ğ", "g").replace("Ü", "u").replace("Ş", "s").replace("Ö", "o").replace("Ç", "c")
    return re.sub(r"[^a-z0-9_]", "", s.lower())


def build_lang(lang, jobs):
    def line(sid, key, i, t):
        yaz, soz = tr_(t[0], lang), tr_(t[1], lang)
        ses_metin = tr_(t[2], lang) if len(t) > 2 else soz
        vid = slug(f"{sid}_{key.replace(':', '_')}_{i}")
        rel = f"voice/{lang}/{vid}"
        if sid == "kayip":
            for g, name in C.KAYIP_NAMES.items():
                jobs.append(("kayip", rel + "_" + g, ses_metin.replace("{kayip_ad}", name), g))
        else:
            jobs.append((sid, rel, ses_metin, None))
        return {"yaz": yaz, "soz": soz, "ses": rel}

    data = {}
    for sid, s in C.SPIRITS.items():
        d = {"ad": s["ad"] if lang == "tr" else I.NAMES[lang][sid],
             "gercek_ad": s["gercek_ad"] if lang == "tr" else I.REAL_NAMES[lang].get(sid, s["gercek_ad"]),
             "aciklama": tr_(s["aciklama"], lang), "modlar": s["modlar"], "korku": s["korku"], "kilitli": s["kilitli"],
             "evet_hayir": list(s["evet_hayir"])}
        d["hikaye"] = {q: [line(sid, "h_" + q, i, t) for i, t in enumerate(v)] for q, v in s["hikaye"].items()}
        d["cevap"] = {k: [line(sid, "c_" + k, i, t) for i, t in enumerate(v)] for k, v in s["cevap"].items()}
        for k in LINE_KEYS:
            d[k] = [line(sid, k, i, t) for i, t in enumerate(s.get(k, []))]
        data[sid] = d
    return data


def gd(v, ind=0):
    p = "\t" * ind
    if isinstance(v, dict):
        if not v:
            return "{}"
        items = [f'{p}\t{json.dumps(k, ensure_ascii=False)}: {gd(x, ind + 1)},' for k, x in v.items()]
        return "{\n" + "\n".join(items) + f"\n{p}}}"
    if isinstance(v, (list, tuple)):
        if not v:
            return "[]"
        if all(not isinstance(x, (dict, list, tuple)) for x in v):
            return "[" + ", ".join(gd(x) for x in v) + "]"
        return "[\n" + "\n".join(f"{p}\t{gd(x, ind + 1)}," for x in v) + f"\n{p}]"
    if isinstance(v, bool):
        return "true" if v else "false"
    if isinstance(v, (int, float)):
        return repr(v)
    return json.dumps(v, ensure_ascii=False)


def build(langs):
    os.makedirs(JOBS_DIR, exist_ok=True)
    spirits, soru, kw, cats, narr = {}, {}, {}, {}, {}
    for lang in langs:
        jobs = []
        spirits[lang] = build_lang(lang, jobs)
        if lang == "tr":
            soru[lang] = {a: c for a, b, c, t in C.QUESTIONS}
            kw[lang] = [{"kelimeler": k, "id": v} for k, v in C.KEYWORDS]
            cats[lang] = {a: b for a, b in C.CATEGORIES}
            narr_txt = C.NARRATOR
        else:
            soru[lang] = I.QUESTIONS[lang]
            kw[lang] = [{"kelimeler": k, "id": v} for k, v in I.KEYWORDS[lang]]
            cats[lang] = I.CATEGORIES[lang]
            narr_txt = I.NARRATOR[lang]
        for key, txt in narr_txt.items():
            jobs.append(("anlatici" if key != "whisper_behind" else "bilinmeyen", f"voice/{lang}/{key}", txt, None))
        json.dump(jobs, open(f"{JOBS_DIR}/{lang}.json", "w", encoding="utf-8"), ensure_ascii=False)
        print(lang, len(jobs), "ses işi")
    qs = [{"id": a, "kat": b, "tur": t} for a, b, c, t in C.QUESTIONS]
    out = ["# OTOMATİK ÜRETİLDİ: tools/content.py + tools/i18n.py düzenlenip tools/build_content.py ile yenilenir.",
           "# Ruhlar, hikâyeleri, cevap havuzları, sorular - 5 dilde.",
           "class_name SpiritContent", "extends RefCounted", "",
           f"const UNLOCK_SEANCES := {C.UNLOCK_SEANCES}",
           f"const KAYIP_NAMES := {gd(C.KAYIP_NAMES)}",
           f"const CATEGORY_IDS := {gd([a for a, b in C.CATEGORIES])}",
           f"const CATEGORIES := {gd(cats)}",
           f"const QUESTIONS := {gd(qs)}",
           f"const QUESTION_TEXT := {gd(soru)}",
           f"const KEYWORDS := {gd(kw)}",
           f"const SPIRITS := {gd(spirits)}", ""]
    open(OUT_GD, "w", encoding="utf-8").write("\n".join(out))


def voices(lang):
    import kvoice as K
    jobs = json.load(open(f"{JOBS_DIR}/{lang}.json", encoding="utf-8"))
    for i, (who, rel, text, g) in enumerate(jobs):
        path = AUDIO + rel + ".ogg"
        if os.path.exists(path):
            continue
        try:
            x = K.render(who, text, lang, g)
            K.write_ogg(path, x if who == "bilinmeyen" else K.to_mono(x))
        except Exception as e:
            print("HATA", rel, e, flush=True)
        if i % 20 == 0:
            print(lang, i, "/", len(jobs), flush=True)
    print(lang, "BİTTİ", flush=True)


if __name__ == "__main__":
    if len(sys.argv) > 2 and sys.argv[1] == "voices":
        for l in sys.argv[2:]:
            voices(l)
    else:
        build(sys.argv[1:] or LANGS)
