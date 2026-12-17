package com.dilogretici.tv;

import android.content.Context;
import android.content.SharedPreferences;

final class Prefs {
    static final int[] INTERVALS = {5, 10, 15, 20, 30, 45, 60};
    static final String MODE_MIXED = "karisik";
    /** Soru türleri, sırayla: karışık, kelime, kalıp, cümle. */
    static final String[] MODES = {MODE_MIXED, "kelime", "kalip", "cumle"};

    static String modeTitle(String m) {
        switch (m) {
            case "kelime": return "Kelime";
            case "kalip": return "Kalıp";
            case "cumle": return "Cümle";
            default: return "Karışık";
        }
    }

    static final String LEVEL_MIXED = "karisik";
    /** Seviyeler, sırayla: karışık, A2, B1, B1+, B2, C1 (iPhone/Mac'teki QuizLevel ile aynı). */
    static final String[] LEVELS = {LEVEL_MIXED, "A2", "B1", "B1+", "B2", "C1"};

    static String levelTitle(String l) {
        switch (l) {
            case "A2": return "Elementary (A2)";
            case "B1": return "Pre-intermediate (B1)";
            case "B1+": return "Intermediate (B1+)";
            case "B2": return "Upper-intermediate (B2)";
            case "C1": return "Advanced (C1)";
            default: return "Karışık";
        }
    }

    private static SharedPreferences p(Context c) {
        return c.getSharedPreferences("dilogretici", Context.MODE_PRIVATE);
    }

    static boolean enabled(Context c) { return p(c).getBoolean("enabled", true); }
    static void setEnabled(Context c, boolean v) { p(c).edit().putBoolean("enabled", v).apply(); }

    static int intervalMinutes(Context c) { return p(c).getInt("interval", 20); }
    static void setIntervalMinutes(Context c, int v) { p(c).edit().putInt("interval", v).apply(); }

    static String mode(Context c) { return p(c).getString("mode", MODE_MIXED); }
    static void setMode(Context c, String v) { p(c).edit().putString("mode", v).apply(); }

    static String level(Context c) { return p(c).getString("level", LEVEL_MIXED); }
    static void setLevel(Context c, String v) { p(c).edit().putString("level", v).apply(); }

    static long nextAt(Context c) { return p(c).getLong("nextAt", 0); }
    static void setNextAt(Context c, long v) { p(c).edit().putLong("nextAt", v).apply(); }

    static boolean speech(Context c) { return p(c).getBoolean("speech", true); }
    static void setSpeech(Context c, boolean v) { p(c).edit().putBoolean("speech", v).apply(); }

    static boolean pause(Context c) { return p(c).getBoolean("pause", true); }
    static void setPause(Context c, boolean v) { p(c).edit().putBoolean("pause", v).apply(); }

    static int correct(Context c) { return p(c).getInt("correct", 0); }
    static int wrong(Context c) { return p(c).getInt("wrong", 0); }
    static int streak(Context c) { return p(c).getInt("streak", 0); }

    static void record(Context c, boolean ok) {
        SharedPreferences s = p(c);
        s.edit()
            .putInt(ok ? "correct" : "wrong", s.getInt(ok ? "correct" : "wrong", 0) + 1)
            .putInt("streak", ok ? s.getInt("streak", 0) + 1 : 0)
            .apply();
    }
}
