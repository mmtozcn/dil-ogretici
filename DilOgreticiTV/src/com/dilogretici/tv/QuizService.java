package com.dilogretici.tv;

import android.app.AlarmManager;
import android.app.Notification;
import android.app.PendingIntent;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.PixelFormat;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.media.AudioManager;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.os.SystemClock;
import android.provider.Settings;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.View;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;

/**
 * Arka planda çalışır; her N dakikada bir oynayan filmi duraklatır, tam ekran bir kelime sorusu
 * arka arkaya 5 soru sorar. Kumandayla cevaplanır; "Filme dön" ya da Geri ile film kaldığı yerden devam eder.
 */
public class QuizService extends Service {
    static final String ACTION_SHOW_NOW = "com.dilogretici.tv.SHOW_NOW";
    static final String ACTION_RESCHEDULE = "com.dilogretici.tv.RESCHEDULE";


    private final Handler handler = new Handler(Looper.getMainLooper());
    private WindowManager wm;
    private AudioManager audio;
    private Speaker speaker;
    private View card;
    /** Soruyu açarken bir şey oynuyordu ve biz duraklattık: kapanınca devam ettir. */
    private boolean pausedPlayback;

    private final Runnable close = this::hideQuiz;

    static void start(Context c) { send(c, null); }

    static void send(Context c, String action) {
        Intent i = new Intent(c, QuizService.class);
        if (action != null) i.setAction(action);
        c.startForegroundService(i);
    }

    @Override public void onCreate() {
        super.onCreate();
        wm = (WindowManager) getSystemService(WINDOW_SERVICE);
        audio = (AudioManager) getSystemService(AUDIO_SERVICE);
        speaker = new Speaker(this);
        NotificationManager nm = getSystemService(NotificationManager.class);
        nm.createNotificationChannel(new NotificationChannel("quiz", "Kelime quiz", NotificationManager.IMPORTANCE_MIN));
        goForeground();
    }

    /** Her startForegroundService() çağrısından sonra gerekli; yoksa Android 11 uygulamayı kapatır. */
    private void goForeground() {
        Notification n = new Notification.Builder(this, "quiz")
            .setContentTitle("Dil Öğretici")
            .setContentText("Kelime quiz'i açık")
            .setSmallIcon(android.R.drawable.ic_menu_info_details)
            .build();
        startForeground(1, n);
    }

    @Override public int onStartCommand(Intent intent, int flags, int startId) {
        goForeground();
        String action = intent != null ? intent.getAction() : null;
        if (!Prefs.enabled(this)) { cancelAlarm(this); stopSelf(); return START_NOT_STICKY; }
        if (ACTION_SHOW_NOW.equals(action)) {
            showQuiz();
            scheduleNext();
        } else if (ACTION_RESCHEDULE.equals(action) || Prefs.nextAt(this) <= System.currentTimeMillis()) {
            scheduleNext();
        } else {
            setAlarm(Prefs.nextAt(this)); // açılıştan / yeniden başlatmadan sonra alarmı geri kur
        }
        return START_STICKY;
    }

    // Zamanlayıcı AlarmManager'da: uygulama süreci TV tarafından kapatılsa bile sıradaki soru gelir.
    private static PendingIntent alarmIntent(Context c, int flags) {
        Intent i = new Intent(c, BootReceiver.class).setAction(ACTION_SHOW_NOW);
        return PendingIntent.getBroadcast(c, 0, i, flags | PendingIntent.FLAG_IMMUTABLE);
    }

    static void cancelAlarm(Context c) {
        PendingIntent pi = alarmIntent(c, PendingIntent.FLAG_NO_CREATE);
        if (pi != null) { c.getSystemService(AlarmManager.class).cancel(pi); pi.cancel(); }
    }

    private void scheduleNext() {
        long at = System.currentTimeMillis() + Prefs.intervalMinutes(this) * 60_000L;
        Prefs.setNextAt(this, at);
        setAlarm(at);
    }

    private void setAlarm(long at) {
        getSystemService(AlarmManager.class).setExactAndAllowWhileIdle(
            AlarmManager.RTC_WAKEUP, at, alarmIntent(this, PendingIntent.FLAG_UPDATE_CURRENT));
    }

    @Override public void onDestroy() {
        handler.removeCallbacksAndMessages(null);
        hideQuiz();
        speaker.shutdown();
        super.onDestroy();
    }

    @Override public IBinder onBind(Intent intent) { return null; }

    // ---- Oynatma kontrolü (Netflix, YouTube, Prime… medya tuşlarını dinler) ----

    private void mediaKey(int code) {
        long now = SystemClock.uptimeMillis();
        audio.dispatchMediaKeyEvent(new KeyEvent(now, now, KeyEvent.ACTION_DOWN, code, 0));
        audio.dispatchMediaKeyEvent(new KeyEvent(now, now, KeyEvent.ACTION_UP, code, 0));
    }

    private void pausePlayback() {
        pausedPlayback = Prefs.pause(this) && audio.isMusicActive();
        if (pausedPlayback) mediaKey(KeyEvent.KEYCODE_MEDIA_PAUSE);
    }

    private void resumePlayback() {
        if (!pausedPlayback) return;
        pausedPlayback = false;
        // Kart kapanıp odak filme dönsün, sonra devam ettir.
        handler.postDelayed(() -> mediaKey(KeyEvent.KEYCODE_MEDIA_PLAY), 400);
    }

    // ---- Tam ekran soru ----

    private int dp(float v) {
        return Math.round(TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, v, getResources().getDisplayMetrics()));
    }

    private GradientDrawable rounded(int color, int strokeColor) {
        GradientDrawable g = new GradientDrawable();
        g.setColor(color);
        g.setCornerRadius(dp(16));
        g.setStroke(dp(3), strokeColor);
        return g;
    }

    private static final int BTN = 0xFF1F2937, BTN_LINE = 0xFF374151;
    private static final int FOCUS = 0xFF312E81, FOCUS_LINE = 0xFFA5B4FC;
    private static final int OK = 0xFF065F46, OK_LINE = 0xFF34D399;
    private static final int BAD = 0xFF7F1D1D, BAD_LINE = 0xFFF87171;

    private Button bigButton(String text, float size) {
        Button b = new Button(this);
        b.setText(text);
        b.setAllCaps(false);
        b.setTextSize(size);
        b.setTextColor(Color.WHITE);
        b.setGravity(Gravity.CENTER);
        b.setPadding(dp(20), dp(14), dp(20), dp(14));
        b.setBackground(rounded(BTN, BTN_LINE));
        b.setOnFocusChangeListener((v, has) -> {
            if (v.getTag() == null) v.setBackground(rounded(has ? FOCUS : BTN, has ? FOCUS_LINE : BTN_LINE));
        });
        return b;
    }

    private TextView text(String s, float size, int color, boolean bold) {
        TextView t = new TextView(this);
        t.setText(s);
        t.setTextSize(size);
        t.setTextColor(color);
        t.setGravity(Gravity.CENTER);
        if (bold) t.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
        return t;
    }

    // ---- 5 soruluk tur ----

    static final int ROUND = 5;

    private TextView progress, word, result, example;
    private Button listen, action;
    private final Button[] options = new Button[2];
    private Words.Question current;
    private int index, score;
    private boolean answered;
    private final java.util.Set<String> asked = new java.util.HashSet<>();
    private final Runnable autoNext = this::onAction;

    private void showQuiz() {
        if (!Settings.canDrawOverlays(this)) return;
        if (card != null) return; // zaten açık
        pausePlayback();

        LinearLayout root = new LinearLayout(this) {
            @Override public boolean dispatchKeyEvent(KeyEvent e) {
                if (e.getKeyCode() == KeyEvent.KEYCODE_BACK) {
                    if (e.getAction() == KeyEvent.ACTION_UP) hideQuiz();
                    return true;
                }
                return super.dispatchKeyEvent(e);
            }
        };
        root.setOrientation(LinearLayout.VERTICAL);
        root.setGravity(Gravity.CENTER);
        root.setBackgroundColor(0xFF0B1020);
        root.setPadding(dp(60), dp(30), dp(60), dp(30));

        progress = text("", 20, 0xFF9CA3AF, false);
        root.addView(progress);

        word = text("", 64, Color.WHITE, true);
        word.setPadding(0, dp(6), 0, dp(6));
        root.addView(word);

        listen = bigButton("🔊  Dinle", 16);
        listen.setOnClickListener(v -> {
            // Sadece basınca okur: önce kelime, cevaptan sonra örnek cümle de.
            speaker.say(current.word.english, Speaker.EN);
            if (answered) speaker.then(current.word.example, Speaker.EN);
        });
        LinearLayout.LayoutParams llp = new LinearLayout.LayoutParams(LinearLayout.LayoutParams.WRAP_CONTENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        llp.bottomMargin = dp(24);
        root.addView(listen, llp);

        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER);
        for (int i = 0; i < 2; i++) {
            Button b = bigButton("", 26);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(dp(400), dp(96));
            lp.leftMargin = lp.rightMargin = dp(12);
            row.addView(b, lp);
            options[i] = b;
            final int idx = i;
            b.setOnClickListener(v -> { if (!answered) answer(idx); });
        }
        root.addView(row);

        result = text("", 24, Color.WHITE, true);
        result.setPadding(0, dp(24), 0, dp(4));
        root.addView(result);

        example = text("", 20, 0xFFD1D5DB, false);
        root.addView(example);

        action = bigButton("", 18);
        action.setOnClickListener(v -> onAction());
        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(LinearLayout.LayoutParams.WRAP_CONTENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        blp.topMargin = dp(20);
        root.addView(action, blp);

        WindowManager.LayoutParams p = new WindowManager.LayoutParams(
            WindowManager.LayoutParams.MATCH_PARENT, WindowManager.LayoutParams.MATCH_PARENT,
            WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY,
            WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN | WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON,
            PixelFormat.TRANSLUCENT);
        try {
            wm.addView(root, p);
            card = root;
            index = 0;
            score = 0;
            asked.clear();
            loadQuestion();
        } catch (Exception e) {
            resumePlayback();
        }
    }

    private void loadQuestion() {
        handler.removeCallbacks(autoNext);
        speaker.stop();
        Words.Question q;
        int tries = 0;
        do { q = Words.next(this); } while (asked.contains(q.word.english) && ++tries < 20);
        asked.add(q.word.english);
        current = q;
        answered = false;

        boolean sentence = "cumle".equals(q.word.kind);
        progress.setText("Soru " + (index + 1) + " / " + ROUND + "  ·  " + (sentence ? "Bu cümle ne demek?" : "Bu ne demek?"));
        int len = q.word.english.length();
        word.setTextSize(len > 30 ? 36 : len > 18 ? 46 : 64);
        word.setText(q.word.english);
        int longest = Math.max(q.options[0].length(), q.options[1].length());
        for (int i = 0; i < 2; i++) {
            options[i].setTag(null);
            options[i].setTextSize(longest > 34 ? 16 : longest > 22 ? 19 : 26);
            options[i].setText(q.options[i]);
            options[i].setBackground(rounded(BTN, BTN_LINE));
            options[i].setVisibility(View.VISIBLE);
        }
        listen.setVisibility(View.VISIBLE);
        result.setVisibility(View.GONE);
        example.setVisibility(View.GONE);
        action.setVisibility(View.GONE);
        options[0].requestFocus();
    }

    private void answer(int idx) {
        Words.Question q = current;
        answered = true;
        boolean ok = idx == q.correctIndex;
        if (ok) score++;
        Prefs.record(this, ok);
        for (Button b : options) b.setTag("answered");
        options[q.correctIndex].setBackground(rounded(OK, OK_LINE));
        options[1 - q.correctIndex].setBackground(rounded(ok ? BTN : BAD, ok ? BTN_LINE : BAD_LINE));

        String wrongOpt = q.options[1 - q.correctIndex];
        String gloss = "\nÖbür şık: " + wrongOpt + " = " + q.wrongEnglish;
        result.setText((ok ? "✓ Doğru!" : "✗ Doğrusu: " + q.word.turkish) + gloss);
        result.setTextColor(ok ? 0xFF6EE7B7 : 0xFFFCA5A5);
        result.setVisibility(View.VISIBLE);
        if (!q.word.example.isEmpty()) {
            String ex = "“" + q.word.example + "”";
            if (!q.word.exampleTR.isEmpty()) ex += "\n" + q.word.exampleTR;
            example.setText(ex);
            example.setVisibility(View.VISIBLE);
        }
        boolean last = index + 1 >= ROUND;
        action.setText(last ? "Sonucu gör" : "Sonraki soru  ▶");
        action.setVisibility(View.VISIBLE);
        action.requestFocus();
        // Sıradaki soruya otomatik geçmez; "Sonraki soru"ya basmak gerekir.
    }

    /** "Sonraki soru" / "Sonucu gör" / "Filme dön" düğmesi (ya da süre dolunca). */
    private void onAction() {
        handler.removeCallbacks(autoNext);
        if (card == null) return;
        if (index < 0) { hideQuiz(); return; }      // özet ekranındaydık
        if (index + 1 < ROUND) { index++; loadQuestion(); return; }
        showSummary();
    }

    private void showSummary() {
        speaker.stop();
        index = -1;
        progress.setText("Tur bitti");
        word.setTextSize(64);
        word.setText(score + " / " + ROUND + " doğru");
        for (Button b : options) b.setVisibility(View.GONE);
        listen.setVisibility(View.GONE);
        result.setText(score == ROUND ? "Harika! Hepsi doğru." : score >= 3 ? "Güzel gidiyorsun." : "Bir sonraki turda daha iyi olacak.");
        result.setTextColor(score >= 3 ? 0xFF6EE7B7 : 0xFFFCD34D);
        example.setText("Toplam seri: " + Prefs.streak(this) + "   ·   Doğru: " + Prefs.correct(this) + "   Yanlış: " + Prefs.wrong(this));
        example.setVisibility(View.VISIBLE);
        action.setText("▶  Filme dön");
        action.requestFocus();
        // Kendiliğinden kapanmaz; "Filme dön" ya da Geri tuşu bekler.
    }

    private void hideQuiz() {
        handler.removeCallbacks(close);
        handler.removeCallbacks(autoNext);
        speaker.stop();
        if (card != null) {
            try { wm.removeView(card); } catch (Exception ignored) { }
            card = null;
            resumePlayback();
        }
    }
}
