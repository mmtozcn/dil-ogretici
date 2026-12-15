#!/usr/bin/env python3
"""iPhone/Mac uygulamasının varsayılan kelime listesini TV uygulamasına aktarır.

Shared/WordList*.swift ve Shared/ExampleTranslations.swift dosyalarını okur,
DilOgreticiTV/assets/words.txt dosyasını yazar (satır biçimi: ingilizce|türkçe|örnek|örneğin türkçesi).

Kullanım (repo kökünden):  python3 DilOgreticiTV/tools/export_words.py
"""
import os
import re

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
SHARED = os.path.join(ROOT, "Shared")
OUT = os.path.join(ROOT, "DilOgreticiTV", "assets", "words.txt")


def swift_text_block(path):
    """Dosyadaki ilk \"\"\" ... \"\"\" bloğunun satırları."""
    return open(path, encoding="utf-8").read().split('"""')[1].split("\n")


def main():
    words = []
    starter = open(os.path.join(SHARED, "WordList.swift"), encoding="utf-8").read()
    for m in re.finditer(r'Word\(english: "((?:[^"\\]|\\.)*)", turkish: "((?:[^"\\]|\\.)*)", example: "((?:[^"\\]|\\.)*)"', starter):
        words.append(tuple(g.replace('\\"', '"') for g in m.groups()))
    for name in ("WordListMore.swift", "WordListEveryday.swift"):
        for line in swift_text_block(os.path.join(SHARED, name)):
            line = line.strip()
            if not line or line.startswith("#") or "|" not in line:
                continue
            parts = [p.strip() for p in line.split("|")]
            words.append((parts[0], parts[1], parts[2] if len(parts) > 2 else ""))

    translations = {}
    for line in swift_text_block(os.path.join(SHARED, "ExampleTranslations.swift")):
        line = line.strip()
        if not line or line.startswith("#") or "|" not in line:
            continue
        key, value = line.split("|", 1)
        translations[key.strip().lower()] = value.strip()

    seen = set()
    with open(OUT, "w", encoding="utf-8") as f:
        for english, turkish, example in words:
            key = english.lower()
            if key in seen:
                continue
            seen.add(key)
            f.write(f"{english}|{turkish}|{example}|{translations.get(key, '')}\n")
    print(f"{len(seen)} kelime -> {os.path.relpath(OUT, ROOT)}")


if __name__ == "__main__":
    main()
