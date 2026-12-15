# Dil Öğretici TV (Google TV / Android TV)

Arka planda çalışır ve her N dakikada bir (varsayılan 20) oynayan filmi (Netflix, YouTube, Prime…) duraklatır ve tam ekran arka arkaya 5 soru sorar: bir İngilizce kelime ve 2 Türkçe seçenek. Kumandayla seçilir; cevaptan sonra doğru anlam ve örnek cümle görünür, sıradakine yalnızca "Sonraki soru"ya basınca geçer. 5 sorudan sonra özet çıkar ve beklenir; "Filme dön" ile film kaldığı yerden devam eder. Geri tuşu turu her an bitirir. Sesli okuma yalnızca "Dinle"ye basınca olur. Örnek cümlenin altında Türkçesi de gösterilir. Duraklatma ve sesli okuma TV'deki uygulamadan kapatılabilir.

Kelimeler iPhone uygulamasıyla aynı listeden gelir: `assets/words.txt`, `Shared/` klasöründen `python3 DilOgreticiTV/tools/export_words.py` ile üretilir (repo kökünden çalıştır).

## Derle ve kur
```bash
./build.sh                                   # build/DilOgreticiTV.apk
adb connect 192.168.1.100:5555
adb install -r build/DilOgreticiTV.apk
adb shell appops set com.dilogretici.tv SYSTEM_ALERT_WINDOW allow   # ekran üstü gösterme izni (bir kez)
```
Gerekenler: `brew install android-platform-tools openjdk@17` ve `sdkmanager "platforms;android-34" "build-tools;34.0.0"`.

## Hemen bir soru çıkarmak (test)
```bash
adb shell am broadcast -a com.dilogretici.tv.SHOW_NOW -n com.dilogretici.tv/.BootReceiver
```
TV'de "Dil Öğretici" uygulamasından quiz açılıp kapatılır, sıklık (5–60 dk) değiştirilir ve skor görülür. TV yeniden başlayınca kendiliğinden devam eder.

## TCL TV'lerde arka plan izni
TCL'nin uygulama yöneticisi arka plandaki uygulamaları kapatıyor ve alarmların uygulamayı uyandırmasını engelliyor. Kurulumdan sonra bir kez:
```bash
P=com.dilogretici.tv
adb shell cmd appops set $P APP_AUTO_START allow
adb shell cmd appops set $P APP_ASSOC_START allow
adb shell cmd appops set $P RUN_ANY_IN_BACKGROUND allow
adb shell dumpsys deviceidle whitelist +$P
```
