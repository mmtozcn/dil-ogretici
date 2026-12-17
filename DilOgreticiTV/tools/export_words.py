#!/usr/bin/env python3
"""iPhone/Mac uygulamasının varsayılan kelime listesini TV uygulamasına aktarır.

Shared/WordList*.swift ve Shared/ExampleTranslations.swift dosyalarını okur,
DilOgreticiTV/assets/words.txt ve synonyms.txt dosyalarını yazar
(satır biçimi: ingilizce|türkçe|örnek|örneğin türkçesi|tür). Tür (kelime/kalip/cumle),
Shared/WordKind.swift'teki kuralla ve elle düzeltme listesiyle aynı şekilde hesaplanır.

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


SUBJECTS = {
    "i", "i'll", "i've", "i'd", "you", "you're", "you've", "you'll", "it", "it's", "that", "that's",
    "this", "we", "we're", "they", "he", "she", "there's", "what's", "how's", "what", "how", "who",
    "where", "why", "can", "could", "do", "did", "is", "are", "was", "would", "will",
}


def normalize(english):
    return english.replace("\u2019", "'").strip().lower()


def guess_kind(key):
    """Shared/WordKind.swift içindeki WordKind.guess ile aynı kural."""
    parts = key.split()
    if len(parts) <= 1:
        return "kelime"
    if key[-1] in ".?!":
        return "cumle"
    first = parts[0]
    if first == "i'm":
        return "cumle"
    if len(parts) >= 3 and (first in ("don't", "let's") or first in SUBJECTS):
        return "cumle"
    return "kalip"


def kind_overrides():
    result = {}
    for line in swift_text_block(os.path.join(SHARED, "WordKind.swift")):
        parts = [p.strip() for p in line.split("|")]
        if len(parts) == 2 and parts[1] in ("kelime", "kalip", "cumle"):
            result[normalize(parts[0])] = parts[1]
    return result


def main():
    words = []
    starter = open(os.path.join(SHARED, "WordList.swift"), encoding="utf-8").read()
    for m in re.finditer(r'Word\(english: "((?:[^"\\]|\\.)*)", turkish: "((?:[^"\\]|\\.)*)", example: "((?:[^"\\]|\\.)*)"', starter):
        words.append(tuple(g.replace('\\"', '"') for g in m.groups()) + ("",))
    for name in ("WordListMore.swift", "WordListEveryday.swift", "WordListSentences.swift"):
        for line in swift_text_block(os.path.join(SHARED, name)):
            line = line.strip()
            if not line or line.startswith("#") or "|" not in line:
                continue
            parts = [p.strip() for p in line.split("|")]
            words.append((parts[0], parts[1], parts[2] if len(parts) > 2 else "", parts[3] if len(parts) > 3 else ""))

    translations = {}
    for line in swift_text_block(os.path.join(SHARED, "ExampleTranslations.swift")):
        line = line.strip()
        if not line or line.startswith("#") or "|" not in line:
            continue
        key, value = line.split("|", 1)
        translations[key.strip().lower()] = value.strip()

    overrides = kind_overrides()
    counts = {}
    seen = set()
    with open(OUT, "w", encoding="utf-8") as f:
        for english, turkish, example, example_tr in words:
            key = english.lower()
            if key in seen:
                continue
            seen.add(key)
            kind = overrides.get(normalize(english)) or guess_kind(normalize(english))
            counts[kind] = counts.get(kind, 0) + 1
            tr = example_tr or translations.get(key, "")
            f.write(f"{english}|{turkish}|{example}|{tr}|{kind}\n")
    print(f"{len(seen)} öğe -> {os.path.relpath(OUT, ROOT)}  {counts}")

    # Eş anlamlı gruplar (yanlış şık seçiminde birbirine şık olmazlar): Shared/Distractor.swift → synonyms.txt
    synonyms_out = os.path.join(os.path.dirname(OUT), "synonyms.txt")
    lines = [l.strip() for l in swift_text_block(os.path.join(SHARED, "Distractor.swift")) if l.strip()]
    with open(synonyms_out, "w", encoding="utf-8") as f:
        f.write("\n".join(lines) + "\n")
    print(f"{len(lines)} eş anlamlı grup -> {os.path.relpath(synonyms_out, ROOT)}")


if __name__ == "__main__":
    main()
