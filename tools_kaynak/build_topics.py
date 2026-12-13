# -*- coding: utf-8 -*-
"""topics.py -> scripts/data/topic_answers.gd"""
import os, sys, json
sys.path.insert(0, os.path.dirname(__file__))
import topics as T
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
out = ["# OTOMATİK ÜRETİLDİ: tools_kaynak/topics.py düzenlenip build_topics.py ile yenilenir.",
       "# KENDİ SORUN için hazır konular (Türkçe). Kelimeler Türkçe karaktersiz yazılır.",
       "extends RefCounted", "", "const TOPICS := ["]
for tid, kw, e, h, b in T.TOPICS:
    out.append("\t" + json.dumps({"id": tid, "kelimeler": kw, "EVET": e, "HAYIR": h, "BELKİ": b}, ensure_ascii=False) + ",")
out.append("]\n")
open(os.path.join(ROOT, "scripts/data/topic_answers.gd"), "w", encoding="utf-8").write("\n".join(out))
print(len(T.TOPICS), "konu")
