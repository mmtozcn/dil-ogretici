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
        Word(String e, String t, String x, String xt) { english = e; turkish = t; example = x; exampleTR = xt; }
    }

    static final class Question {
        final Word word;
        final String[] options = new String[2];
        final int correctIndex;
        Question(Word w, String wrong, Random r) {
            word = w;
            correctIndex = r.nextInt(2);
            options[correctIndex] = w.turkish;
            options[1 - correctIndex] = wrong;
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
                    list.add(new Word(p[0].trim(), p[1].trim(), p.length > 2 ? p[2].trim() : "", p.length > 3 ? p[3].trim() : ""));
                }
            }
        } catch (Exception ignored) { }
        cache = list;
        return list;
    }

    static Question next(Context c) {
        List<Word> list = all(c);
        Word w = list.get(random.nextInt(list.size()));
        Word other;
        do { other = list.get(random.nextInt(list.size())); }
        while (other.turkish.equalsIgnoreCase(w.turkish));
        return new Question(w, other.turkish, random);
    }
}
