package com.dilogretici.tv;

import android.app.Activity;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Bundle;
import android.provider.Settings;
import android.util.TypedValue;
import android.view.Gravity;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;

/** TV'deki ayar ekranı: aç/kapat, sıklık, şimdi dene, skor. */
public class MainActivity extends Activity {
    private TextView status;
    private Button toggle, interval, mode, level, speech, pause;

    private int dp(float v) {
        return Math.round(TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, v, getResources().getDisplayMetrics()));
    }

    private Button button(LinearLayout parent, String text, Runnable action) {
        Button b = new Button(this);
        b.setText(text);
        b.setAllCaps(false);
        b.setTextSize(18);
        b.setTextColor(Color.WHITE);
        b.setPadding(dp(20), dp(12), dp(20), dp(12));
        b.setBackground(bg(false));
        b.setOnFocusChangeListener((v, has) -> v.setBackground(bg(has)));
        b.setOnClickListener(v -> action.run());
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(dp(520), LinearLayout.LayoutParams.WRAP_CONTENT);
        lp.topMargin = dp(10);
        parent.addView(b, lp);
        return b;
    }

    private GradientDrawable bg(boolean focused) {
        GradientDrawable g = new GradientDrawable();
        g.setColor(focused ? 0xFF312E81 : 0xFF1F2937);
        g.setCornerRadius(dp(12));
        g.setStroke(dp(2), focused ? 0xFF818CF8 : 0xFF374151);
        return g;
    }

    @Override protected void onCreate(Bundle b) {
        super.onCreate(b);
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setGravity(Gravity.CENTER);
        root.setBackgroundColor(0xFF0B1020);

        TextView title = new TextView(this);
        title.setText("Dil Öğretici");
        title.setTextColor(Color.WHITE);
        title.setTextSize(34);
        title.setGravity(Gravity.CENTER);
        root.addView(title);

        TextView sub = new TextView(this);
        sub.setText("Film izlerken ara ara kelime sorar. Kumandayla seç, film durmaz.");
        sub.setTextColor(0xFF9CA3AF);
        sub.setTextSize(16);
        sub.setGravity(Gravity.CENTER);
        sub.setPadding(0, dp(6), 0, dp(12));
        root.addView(sub);

        toggle = button(root, "", () -> {
            boolean on = !Prefs.enabled(this);
            Prefs.setEnabled(this, on);
            if (on) QuizService.start(this); else { QuizService.cancelAlarm(this); stopService(new Intent(this, QuizService.class)); }
            refresh();
        });
        interval = button(root, "", () -> {
            int cur = Prefs.intervalMinutes(this), next = Prefs.INTERVALS[0];
            for (int i = 0; i < Prefs.INTERVALS.length; i++)
                if (Prefs.INTERVALS[i] == cur) next = Prefs.INTERVALS[(i + 1) % Prefs.INTERVALS.length];
            Prefs.setIntervalMinutes(this, next);
            if (Prefs.enabled(this)) QuizService.send(this, QuizService.ACTION_RESCHEDULE);
            refresh();
        });
        mode = button(root, "", () -> {
            String cur = Prefs.mode(this), next = Prefs.MODES[0];
            for (int i = 0; i < Prefs.MODES.length; i++)
                if (Prefs.MODES[i].equals(cur)) next = Prefs.MODES[(i + 1) % Prefs.MODES.length];
            Prefs.setMode(this, next);
            refresh();
        });
        level = button(root, "", () -> {
            String cur = Prefs.level(this), next = Prefs.LEVELS[0];
            for (int i = 0; i < Prefs.LEVELS.length; i++)
                if (Prefs.LEVELS[i].equals(cur)) next = Prefs.LEVELS[(i + 1) % Prefs.LEVELS.length];
            Prefs.setLevel(this, next);
            refresh();
        });
        speech = button(root, "", () -> { Prefs.setSpeech(this, !Prefs.speech(this)); refresh(); });
        pause = button(root, "", () -> { Prefs.setPause(this, !Prefs.pause(this)); refresh(); });
        button(root, "Şimdi bir soru göster", () -> {
            if (!Settings.canDrawOverlays(this)) { askOverlay(); return; }
            Prefs.setEnabled(this, true);
            QuizService.send(this, QuizService.ACTION_SHOW_NOW);
            refresh();
        });

        status = new TextView(this);
        status.setTextColor(0xFFD1D5DB);
        status.setTextSize(15);
        status.setGravity(Gravity.CENTER);
        status.setPadding(0, dp(18), 0, 0);
        root.addView(status);

        setContentView(root);
        toggle.requestFocus();
        if (Prefs.enabled(this)) QuizService.start(this);
    }

    private void askOverlay() {
        try {
            startActivity(new Intent(Settings.ACTION_MANAGE_OVERLAY_PERMISSION, Uri.parse("package:" + getPackageName())));
        } catch (Exception e) {
            status.setText("Bu TV izin ekranını açmıyor. Bilgisayardan şu komutla izin verilebilir:\nadb shell appops set " + getPackageName() + " SYSTEM_ALERT_WINDOW allow");
        }
    }

    @Override protected void onResume() { super.onResume(); refresh(); }

    private void refresh() {
        toggle.setText(Prefs.enabled(this) ? "Quiz: AÇIK (kapatmak için bas)" : "Quiz: KAPALI (açmak için bas)");
        interval.setText("Sıklık: " + Prefs.intervalMinutes(this) + " dakikada bir");
        mode.setText("Soru türü: " + Prefs.modeTitle(Prefs.mode(this)) + "  (değiştirmek için bas)");
        level.setText("Seviye: " + Prefs.levelTitle(Prefs.level(this)) + "  (değiştirmek için bas)");
        speech.setText("Sesli okuma: " + (Prefs.speech(this) ? "AÇIK" : "KAPALI"));
        pause.setText("Soru çıkınca filmi duraklat: " + (Prefs.pause(this) ? "AÇIK" : "KAPALI"));
        String perm = Settings.canDrawOverlays(this) ? "" : "\n⚠ Ekran üstü gösterme izni yok";
        status.setText("Doğru: " + Prefs.correct(this) + "   Yanlış: " + Prefs.wrong(this)
            + "   Seri: " + Prefs.streak(this) + "\n" + Words.all(this).size() + " öğe  ·  seçime uyan " + Words.pool(this, Prefs.mode(this), Prefs.level(this)).size() + perm);
    }
}
