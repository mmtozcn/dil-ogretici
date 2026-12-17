package com.dilogretici.tv;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Random;
import java.util.Set;

/**
 * Quiz'deki yanlış şıkkı seçer: doğru cevaba en çok benzeyen birkaç öğeden biri (aynı biçim, benzer uzunluk,
 * ortak kelimeler, aynı fiil eki, aynı başlangıç, listede aynı konu). Eş anlamlılar asla yanlış şık olmaz.
 * iPhone/Mac'teki Shared/Distractor.swift ile aynı kural.
 */
final class Distractor {
    static final int TOP_COUNT = 3;
    private static final Locale TR = new Locale("tr", "TR");
    /** Ortak olması anlamın aynı olduğunu göstermeyen yardımcı kelimeler (Distractor.swift ile aynı). */
    static final Set<String> HELPER_WORDS = new HashSet<>(Arrays.asList(
            "etmek", "olmak", "yapmak", "vermek", "edilmek", "olan", "eden", "için", "gibi", "kadar", "daha",
            "bir", "şey", "şeyi", "şeyler"));

    static final Set<String> QUESTION_PARTICLES = new HashSet<>(Arrays.asList(
        "mi", "mı", "mu", "mü", "misin", "mısın", "musun", "müsün", "miyim", "mıyım", "muyum", "müyüm",
        "miyiz", "mıyız", "muyuz", "müyüz", "misiniz", "mısınız", "musunuz", "müsünüz", "mıdır", "midir"));

    /** İngilizce (küçük harf) → eş anlamlı grup numarası. assets/synonyms.txt'ten (export_words.py yazar). */
    static Map<String, Integer> synonymGroup = new HashMap<>();

    static void loadSynonyms(List<String> lines) {
        Map<String, Integer> map = new HashMap<>();
        int i = 0;
        for (String line : lines) {
            for (String item : line.split(",")) {
                String key = normalize(item);
                if (!key.isEmpty()) map.put(key, i);
            }
            i++;
        }
        synonymGroup = map;
    }

    static final class Item {
        final Words.Word word;
        final int index;
        final String key;
        final List<String> en, tr;
        final Set<String> trLong, senses, enGrams, trGrams;
        final boolean question;
        final String trVerb;

        Item(Words.Word w, int index) {
            word = w;
            this.index = index;
            key = normalize(w.english);
            en = tokens(w.english, false);
            tr = tokens(w.turkish, true);
            trLong = new HashSet<>();
            for (String t : tr) if (t.codePointCount(0, t.length()) >= 4 && !HELPER_WORDS.contains(t)) trLong.add(t);
            senses = senses(w.turkish);
            boolean q = w.english.endsWith("?") || w.turkish.endsWith("?");
            for (String t : tr) if (QUESTION_PARTICLES.contains(t)) q = true;
            question = q;
            String verb = "";
            for (int i = tr.size() - 1; i >= 0; i--) if (!QUESTION_PARTICLES.contains(tr.get(i))) { verb = tr.get(i); break; }
            trVerb = verb;
            enGrams = grams(en);
            trGrams = grams(tr);
        }
    }

    static Words.Word pick(Words.Word word, boolean reversed, List<Words.Word> list, Random random) {
        int targetIndex = -1;
        for (int i = 0; i < list.size(); i++) if (list.get(i).english.equals(word.english)) { targetIndex = i; break; }
        Item target = new Item(word, targetIndex);
        List<Item> same = new ArrayList<>(), others = new ArrayList<>();
        for (int i = 0; i < list.size(); i++) {
            Words.Word w = list.get(i);
            if (i == targetIndex || w.english.equals(word.english)) continue;
            Item item = new Item(w, i);
            if (tooClose(target, item)) continue;
            (w.kind.equals(word.kind) ? same : others).add(item);
        }
        List<Item> pool = same.isEmpty() ? others : same;
        if (pool.isEmpty()) return null;
        List<double[]> ranked = new ArrayList<>();
        for (int i = 0; i < pool.size(); i++) ranked.add(new double[] { score(target, pool.get(i), reversed), i });
        Collections.sort(ranked, (a, b) -> Double.compare(b[0], a[0]));
        int n = Math.min(TOP_COUNT, ranked.size());
        return pool.get((int) ranked.get(random.nextInt(n))[1]).word;
    }

    static double score(Item t, Item c, boolean reversed) {
        List<String> shownT = reversed ? t.en : t.tr, shownC = reversed ? c.en : c.tr;
        List<String> otherT = reversed ? t.tr : t.en, otherC = reversed ? c.tr : c.en;
        double s = 0;
        s += t.question == c.question ? 3 : -3;
        if (!t.word.level.isEmpty() && t.word.level.equals(c.word.level)) s += 1.5; // aynı seviyeden şık
        s -= 0.6 * Math.abs(shownT.size() - shownC.size());
        s += 1.5 * common(shownT, shownC);
        s += 1.0 * common(otherT, otherC);
        s += 0.5 * Math.min(4, commonSuffix(t.trVerb, c.trVerb));
        if (!t.en.isEmpty() && !c.en.isEmpty() && t.en.get(0).equals(c.en.get(0))) s += 1.5;
        if (t.en.size() > 1 && c.en.size() > 1 && t.en.get(1).equals(c.en.get(1))) s += 0.5;
        int d = Math.abs(t.index - c.index);
        s += d <= 10 ? 2.5 : (d <= 30 ? 1 : 0);
        s += 3 * jaccard(reversed ? t.enGrams : t.trGrams, reversed ? c.enGrams : c.trGrams);
        return s;
    }

    static boolean tooClose(Item t, Item c) {
        if (!Collections.disjoint(t.senses, c.senses)) return true;
        String a = String.join(" ", t.tr), b = String.join(" ", c.tr);
        if (a.equals(b) || a.contains(b) || b.contains(a)) return true;
        if (jaccard(t.trGrams, c.trGrams) > 0.55) return true;
        if (t.en.equals(c.en)) return true;
        Integer g = synonymGroup.get(t.key);
        if (g != null && g.equals(synonymGroup.get(c.key))) return true;
        if (!t.word.kind.equals("cumle")) {
            if (!Collections.disjoint(t.trLong, c.trLong)) return true;
            String x = " " + String.join(" ", t.en) + " ", y = " " + String.join(" ", c.en) + " ";
            if (x.contains(y) || y.contains(x)) return true;
            if (t.en.size() > 1 && c.en.size() > 1 && t.en.get(0).equals(c.en.get(0))
                && t.en.get(t.en.size() - 1).equals(c.en.get(c.en.size() - 1))) return true;
        }
        return false;
    }

    static String normalize(String english) {
        return english.replace('\u2019', '\'').trim().toLowerCase(Locale.ROOT);
    }

    static List<String> tokens(String s, boolean turkish) {
        String lower = (turkish ? s.toLowerCase(TR) : s.toLowerCase(Locale.ROOT)).replace('\u2019', '\'');
        List<String> out = new ArrayList<>();
        StringBuilder cur = new StringBuilder();
        for (int i = 0; i < lower.length(); ) {
            int cp = lower.codePointAt(i);
            if (Character.isLetterOrDigit(cp) || cp == '\'') cur.appendCodePoint(cp);
            else if (cur.length() > 0) { out.add(cur.toString()); cur.setLength(0); }
            i += Character.charCount(cp);
        }
        if (cur.length() > 0) out.add(cur.toString());
        return out;
    }

    static Set<String> senses(String turkish) {
        Set<String> out = new HashSet<>();
        for (String part : turkish.replaceAll("\\(.*?\\)", "").split("[,/;]")) {
            String joined = String.join(" ", tokens(part, true));
            if (!joined.isEmpty()) out.add(joined);
        }
        return out;
    }

    static Set<String> grams(List<String> tokens) {
        int[] cps = (" " + String.join(" ", tokens) + " ").codePoints().toArray();
        Set<String> out = new HashSet<>();
        for (int i = 0; i + 3 <= cps.length; i++) out.add(new String(cps, i, 3));
        return out;
    }

    static double jaccard(Set<String> a, Set<String> b) {
        Set<String> union = new HashSet<>(a);
        union.addAll(b);
        if (union.isEmpty()) return 0;
        int inter = 0;
        for (String x : a) if (b.contains(x)) inter++;
        return (double) inter / union.size();
    }

    static int common(List<String> a, List<String> b) {
        Set<String> s = new HashSet<>(a);
        s.retainAll(new HashSet<>(b));
        return s.size();
    }

    static int commonSuffix(String a, String b) {
        int n = 0;
        while (n < a.length() && n < b.length() && a.charAt(a.length() - 1 - n) == b.charAt(b.length() - 1 - n)) n++;
        return n;
    }
}
