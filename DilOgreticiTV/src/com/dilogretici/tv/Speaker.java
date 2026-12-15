package com.dilogretici.tv;

import android.content.Context;
import android.os.Bundle;
import android.speech.tts.TextToSpeech;

import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/** Sesli okuma: İngilizceyi İngilizce sesle, Türkçeyi Türkçe sesle okur (TV'deki Google TTS). */
final class Speaker {
    static final Locale EN = Locale.US;
    static final Locale TR = new Locale("tr", "TR");

    private final Context context;
    private TextToSpeech tts;
    private boolean ready;
    private final List<String[]> pending = new ArrayList<>();
    private int counter;

    Speaker(Context c) {
        context = c.getApplicationContext();
        tts = new TextToSpeech(context, status -> {
            ready = status == TextToSpeech.SUCCESS;
            if (ready) {
                tts.setSpeechRate(0.9f);
                for (String[] p : pending) enqueue(p[0], p[1].equals("tr") ? TR : EN);
            }
            pending.clear();
        }, "com.google.android.tts");
    }

    /** Önceki konuşmayı keser ve yenisini başlatır. */
    void say(String text, Locale lang) {
        if (!Prefs.speech(context) || text == null || text.isEmpty()) return;
        if (ready) tts.stop();
        pending.clear();
        then(text, lang);
    }

    /** Sıraya ekler. */
    void then(String text, Locale lang) {
        if (!Prefs.speech(context) || text == null || text.isEmpty()) return;
        if (!ready) { pending.add(new String[]{text, lang == TR ? "tr" : "en"}); return; }
        enqueue(text, lang);
    }

    private void enqueue(String text, Locale lang) {
        tts.setLanguage(lang);
        tts.speak(text, TextToSpeech.QUEUE_ADD, new Bundle(), "u" + (counter++));
    }

    void stop() { if (ready) tts.stop(); pending.clear(); }

    void shutdown() { if (tts != null) tts.shutdown(); }
}
