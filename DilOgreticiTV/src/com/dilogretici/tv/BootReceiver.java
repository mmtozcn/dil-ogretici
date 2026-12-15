package com.dilogretici.tv;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;

public class BootReceiver extends BroadcastReceiver {
    @Override
    public void onReceive(Context context, Intent intent) {
        if (!Prefs.enabled(context)) return;
        // adb ile test: adb shell am broadcast -a com.dilogretici.tv.SHOW_NOW -n com.dilogretici.tv/.BootReceiver
        if (QuizService.ACTION_SHOW_NOW.equals(intent.getAction())) QuizService.send(context, QuizService.ACTION_SHOW_NOW);
        else QuizService.start(context);
    }
}
