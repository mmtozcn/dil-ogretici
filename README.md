# Dil Öğretici

Günlük konuşmada, filmlerde, oyunlarda ve internette sık geçen İngilizce kelime ve kalıpları, gün içinde küçük quiz'lerle öğreten bir uygulama ailesi. Mantık her yerde aynı: ekrana bir İngilizce kelime gelir, altında iki Türkçe seçenek olur, doğruyu seçersin. Cevaptan sonra gerçek kullanımdan bir örnek cümle ve Türkçesi gösterilir.

| Uygulama | Nerede | Ne yapar |
|---|---|---|
| **iPhone** | `DilOgretici/` | Quiz, istatistikler, günlük hedef, akşam hatırlatıcısı, kendi kelime listeni yükleme |
| **Widget'lar** | `DilOgreticiWidget/` | Kilit ekranında her açılışta yeni kelime; ana ekranda uygulamayı açmadan quiz |
| **Mac** | `DilOgreticiMac/` | Menü çubuğunda dönen kelime, tıklayınca quiz paneli, ara ara sağ üstte beliren quiz |
| **TV** (Google TV / Android TV) | `DilOgreticiTV/` | Film izlerken belirli aralıklarla filmi duraklatıp tam ekran 5 soruluk tur |

Hepsi aynı sözlüğü kullanır: 2.392 öğe (1.901 kelime, 321 kalıp, 170 cümle), her biri seviyesi, örnek cümlesi ve cümlenin Türkçesiyle (`Shared/Sozluk/`).

**Seviye:** Karışık ya da tek seviye seçilebilir: Elementary (A2), Pre-intermediate (B1), Intermediate (B1+), Upper-intermediate (B2), Advanced (C1). Soru türü seçimiyle birlikte çalışır (ör. sadece B2 kalıplar). A1 öğe yok. iPhone'da quiz ekranındaki "Seviye" düğmesinden, Mac'te paneldeki seviye düğmelerinden ya da Ayarlar'dan, TV'de ayar ekranındaki "Seviye" düğmesinden değiştirilir.

**Soru türü:** Karışık, Kelime, Kalıp ya da Cümle seçilebilir; sorular (ve kilit ekranı/menü çubuğu kelimesi) seçilen türden gelir. iPhone'da quiz ekranının üstünden (widget'lar da aynı ayarı kullanır), Mac'te panelden ya da Ayarlar'dan, TV'de ayar ekranındaki "Soru türü" düğmesinden değiştirilir.

## Ekran görüntüleri

| Mac menü paneli | Mac açılır quiz | TV quiz | TV tur sonu |
|---|---|---|---|
| ![](screenshots/panel-light.png) | ![](screenshots/popup-answered-light.png) | ![](screenshots/tv-quiz-fullscreen.png) | ![](screenshots/tv-quiz-summary.png) |

## iPhone uygulaması ve widget'lar

**Özellikler**
- Quiz: bir doğru bir yanlış seçenek. Bazen ters yönde sorar (Türkçe gösterir, İngilizcesini sorar).
- Akıllı tekrar: çok yanlış yaptığın kelimeler daha sık, iyi bildiklerin daha seyrek gelir (`Shared/WordPicker.swift`).
- 🔊 İngilizce telaffuz, puan, seri, günlük hedef halkası ve kelime bazında istatistikler.
- Akşam hatırlatıcısı (varsayılan 20:00); günlük hedef tutunca o günün bildirimi silinir.
- **Liste** sekmesi: listeyi kopyala, bir yapay zekâya düzenlet, geri yapıştır. Biçim her satırda `ingilizce | türkçe | örnek cümle | cümlenin türkçesi`.
- **Birden fazla liste**: hazır "Genel" listenin yanında kendi listelerini (ör. "Mesleki İngilizce") oluşturabilirsin. Yeni liste boş başlar; "AI için istek kopyala" ile bir yapay zekâdan içerik iste, cevabı yapıştır. Quiz ve widget'lar seçili listeden sorar (listede 10 öğe olana kadar Genel'den). Listeler adlandırılabilir ve silinebilir; istatistikler listeler arasında ortaktır. Mac panelinin Liste bölümünde de aynısı var (Mac verisi iPhone'dan ayrı).
- Kilit ekranı widget'ı: iOS widget'ı her ekran açılışında yenilemeye izin vermediği için her dakika yeni kelime gösteren bir zaman çizelgesi kullanır. Dokununca hemen sonraki kelimeye geçer.
- Quiz widget'ı (küçük/orta): uygulamayı açmadan widget içinde cevaplanır.

**Çalıştırma**
1. `DilOgretici.xcodeproj` dosyasını Xcode 16 veya üstüyle aç (iOS 17+).
2. `DilOgretici` hedefinde Signing & Capabilities'ten kendi Apple hesabını (Team) seç. Widget hedefi için de aynısını yap; ikisi App Group ile veri paylaşır (`Entitlements/`).
3. Simülatör ya da kabloyla bağlı iPhone seçip ▶︎ (Cmd+R).

## Mac uygulaması

Dock'ta görünmez, menü çubuğunda yaşar.
- Menü çubuğunda belirli aralıklarla değişen bir kelime (istersen Türkçesiyle).
- Simgeye tıklayınca panel: kelimenin ayrıntısı, quiz, istatistikler, liste ve ayarlar.
- Ara ara sağ üstte beliren küçük quiz penceresi. Odağı çalmaz; tam ekran video, oyun ya da sunum açıkken ve klavye/fare kullanılmıyorken çıkmaz.
- Ayarlar: menü çubuğu görünümü, kelime değişim sıklığı, quiz sıklığı, rahatsız etme, günlük hedef, Mac açılınca başlat.

**Çalıştırma:** Xcode'da `DilOgreticiMac` hedefini seçip ▶︎ (macOS 14+). Hazır DMG ve kurulum notları için `dist/KURULUM.txt` (dist klasörü repoya dahil değildir).

## TV uygulaması (Google TV / Android TV)

Film izlerken belirli aralıklarla (varsayılan 20 dk, 5–60 dk arası seçilebilir) oynayan filmi duraklatır ve tam ekran 5 soruluk bir tur açar. Netflix, YouTube ve Prime Video ile denendi.
- Kumandayla seçilir; cevaptan sonra doğrusu, örnek cümle ve Türkçesi görünür. Sıradaki soruya ve filme dönmek için düğmeye basmak gerekir, kendiliğinden geçmez.
- Tur sonunda kaç doğru yaptığını gösteren özet; "Filme dön" ile film kaldığı yerden devam eder. Geri tuşu turu her an bitirir.
- Sesli okuma yalnızca "🔊 Dinle"ye basınca olur.
- TV'deki **Dil Öğretici** uygulamasından: aç/kapat, sıklık, sesli okuma, film duraklatma, skor.
- TV yeniden başlayınca kendiliğinden devam eder.

Android Studio gerekmez; düz Java ve Android SDK araçlarıyla derlenir. Derleme, kurulum ve TCL TV'lerde gereken arka plan izinleri için: [`DilOgreticiTV/README.md`](DilOgreticiTV/README.md).

## Kelime listesi

- Kaynak: İngilizcede en sık kullanılan kelime listelerinin en güvenilir ikisinin kesişimi, [NGSL 1.2](https://www.newgeneralservicelist.com/) (New General Service List) ve [Oxford 3000](https://www.oxfordlearnersdictionaries.com/about/wordlists/oxford3000-5000). Çok temel A1 kelimeleri ve dil bilgisi kelimeleri (zamir, artikel) çıkarıldı, A2–B2 kelimeler günlük hayat kategorilerine ayrıldı; bu kelimelerle kurulan kalıplar ve hazır cümleler eklendi. İleri seviye (C1) için Oxford 5000'in C1 kelimeleri, deyimler ve cümleler eklendi (`SozlukIleri`).
- `Shared/Sozluk/Seviyeler.swift`: her öğenin seviyesi. Kelimelerde Oxford 3000/5000 seviyesi; B1 kelimeler sıklığa göre B1 ve B1+ olarak ikiye ayrıldı. Kalıp ve cümlelerin seviyesi elle verildi. `Shared/WordLevel.swift`: seviye ve seviye seçimi.
- `Shared/WordList.swift`: bölümlerin sırası ve listeyi birleştiren kod.
- `Shared/Sozluk/`: sözlük dosyaları. `SozlukEv` (ev, yemek, alışveriş, para, giyim), `SozlukInsan` (ilişkiler, duygular, karakter, beden, sağlık), `SozlukIs` (iş, okul, teknoloji, belgeler), `SozlukDunya` (şehir, seyahat, doğa, haberler, eğlence ve spor), `SozlukFiil` (genel fiiller), `SozlukSifat` (sıfat, zarf, bağlaç), `SozlukGenel` (zaman, miktar, soyut isimler), `SozlukKalip` (phrasal verb ve kalıplar), `SozlukCumle` (günlük cümleler). Her satır `ingilizce | türkçe | örnek | örneğin türkçesi`.
- `Shared/WordKind.swift`: tür (kelime / kalıp / cümle) İngilizcesinden tahmin edilir: tek kelime → kelime, `. ? !` ile biten ya da özneyle başlayan → cümle, gerisi kalıp. Tahminin tutmadığı öğeler aynı dosyadaki düzeltme listesindedir. Kendi yapıştırdığın listeye de aynı kural uygulanır.
- TV uygulaması listeyi `DilOgreticiTV/assets/words.txt` dosyasından okur. Liste değişince güncellemek için:
  ```bash
  python3 DilOgreticiTV/tools/export_words.py
  ```

## Klasör yapısı

```
DilOgretici/            iPhone uygulaması (SwiftUI)
DilOgreticiWidget/      Kilit ekranı ve ana ekran widget'ları (WidgetKit)
DilOgreticiMac/         Mac menü çubuğu uygulaması (SwiftUI)
Shared/                 Ortak kod: kelime listesi, seçici, istatistik, tema
Entitlements/           App Group yetkileri
DilOgreticiTV/          Google TV / Android TV uygulaması (Java)
screenshots/            Ekran görüntüleri
```
