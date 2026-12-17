package com.dilogretici.tv;

import android.content.Context;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;

/** iPhone uygulamasıyla aynı kelime listesi (assets/words.txt: ingilizce|türkçe|örnek|örneğin türkçesi). */
final class Words {
    static final class Word {
        final String english, turkish, example, exampleTR;
        /** kelime, kalip ya da cumle (export_words.py yazar). */
        final String kind;
        /** A2, B1, B1+, B2, C1 ya da "" (seviyesiz). */
        final String level;
        Word(String e, String t, String x, String xt, String k, String l) { english = e; turkish = t; example = x; exampleTR = xt; kind = k; level = l; }
    }

    static final class Question {
        final Word word;
        final String[] options = new String[2];
        final int correctIndex;
        /** Yanlış şıkkın İngilizcesi; cevaptan sonra gösterilir (iPhone'daki gibi yanlış şık da öğrenilsin). */
        final String wrongEnglish;
        Question(Word w, Word wrongWord, Random r) {
            word = w;
            wrongEnglish = wrongWord.english;
            String wrong = wrongWord.turkish;
            correctIndex = r.nextInt(2);
            // İki seçenek aynı biçimde görünsün (sondaki nokta yok, büyük/küçük harf aynı), yoksa cevap belli olur.
            String a = trimDot(w.turkish), b = trimDot(wrong);
            if (startsUpper(a) != startsUpper(b)) { a = capFirst(a); b = capFirst(b); }
            options[correctIndex] = a;
            options[1 - correctIndex] = b;
        }

        private static String trimDot(String s) { return s.endsWith(".") && !s.endsWith("..") ? s.substring(0, s.length() - 1) : s; }
        private static boolean startsUpper(String s) { return !s.isEmpty() && Character.isUpperCase(s.charAt(0)); }
        private static String capFirst(String s) {
            return s.isEmpty() ? s : s.substring(0, 1).toUpperCase(new java.util.Locale("tr", "TR")) + s.substring(1);
        }
    }

    private static List<Word> cache;
    private static final Random random = new Random();

    static synchronized List<Word> all(Context c) {
        if (cache != null) return cache;
        List<Word> list = new ArrayList<>();
        try (BufferedReader r = new BufferedReader(new InputStreamReader(
                c.getAssets().open("words.txt"), StandardCharsets.UTF_8))) {
            String line;
            while ((line = r.readLine()) != null) {
                String[] p = line.split("\\|", -1);
                if (p.length >= 2 && !p[0].isEmpty()) {
                    list.add(new Word(p[0].trim(), p[1].trim(), p.length > 2 ? p[2].trim() : "", p.length > 3 ? p[3].trim() : "",
                        p.length > 4 && !p[4].trim().isEmpty() ? p[4].trim() : "kalip",
                        p.length > 5 ? p[5].trim() : ""));
                }
            }
        } catch (Exception ignored) { }
        List<String> synonyms = new ArrayList<>();
        try (BufferedReader r = new BufferedReader(new InputStreamReader(
                c.getAssets().open("synonyms.txt"), StandardCharsets.UTF_8))) {
            String line;
            while ((line = r.readLine()) != null) synonyms.add(line);
        } catch (Exception ignored) { }
        Distractor.loadSynonyms(synonyms);
        cache = list;
        return list;
    }

    /** Seçili türdeki öğeler (Prefs.mode); "karisik" ya da o türden hiç yoksa tüm liste. */
    static List<Word> pool(Context c, String kind) {
        List<Word> list = all(c);
        if (kind == null || kind.equals(Prefs.MODE_MIXED)) return list;
        List<Word> out = new ArrayList<>();
        for (Word w : list) if (w.kind.equals(kind)) out.add(w);
        return out.size() >= 2 ? out : list;
    }

    /** Seçili tür ve seviyedeki öğeler. İkisine uyan yoksa önce seviye, sonra tür gevşetilir (QuizFilter ile aynı). */
    static List<Word> pool(Context c, String kind, String level) {
        List<Word> byKind = pool(c, kind);
        if (level == null || level.equals(Prefs.LEVEL_MIXED)) return byKind;
        List<Word> both = new ArrayList<>();
        for (Word w : byKind) if (w.level.equals(level)) both.add(w);
        if (both.size() >= 2) return both;
        List<Word> byLevel = new ArrayList<>();
        for (Word w : all(c)) if (w.level.equals(level)) byLevel.add(w);
        return byLevel.size() >= 2 ? byLevel : byKind;
    }

    static Question next(Context c) {
        List<Word> list = pool(c, Prefs.mode(c), Prefs.level(c));
        Word w = list.get(random.nextInt(list.size()));
        // Yanlış seçenek aynı türden ve doğru cevaba benzeyen bir öğe (bkz. Distractor), yoksa cevap belli olur.
        Word other = Distractor.pick(w, false, all(c), random);
        if (other == null) {
            List<Word> same = pool(c, w.kind);
            int tries = 0;
            do { other = same.get(random.nextInt(same.size())); }
            while (other.turkish.equalsIgnoreCase(w.turkish) && ++tries < 50);
        }
        return new Question(w, other, random);
    }
}
