# Dil Öğretici (ilk sürüm)

Ana ekranda bir İngilizce kelime/kalıp çıkar, altında iki Türkçe seçenek olur. Doğruyu seçince yeşil, yanlışta kırmızı gösterir ve filmlerde duyulabilecek bir örnek cümle verir. Puan, seri ve en iyi seri telefonda saklanır.

## Açmak
1. `DilOgretici.xcodeproj` dosyasına çift tıkla (Xcode 16 veya üstü gerekir).
2. Sol üstte DilOgretici hedefini seç, Signing & Capabilities'te kendi Apple hesabını (Team) seç.
3. Bir iPhone simülatörü ya da kabloyla bağlı iPhone'unu seçip ▶︎ (Cmd+R).

## Dosyalar
- `WordList.swift`: 80 konuşma dili kelime/kalıp (gonna, figure out, freak out, my bad…). Yeni kelime eklemek için buraya satır ekle.
- `QuizViewModel.swift`: oyun mantığı (rastgele kelime, 1 doğru + 1 yanlış seçenek, puan).
- `QuizView.swift`: ekran tasarımı.

## Sonraki adımlar
- Kilit ekranı widget'ı (WidgetKit, App Group ile aynı kelime listesini paylaşır).
- Yanlış bilinen kelimelerin daha sık sorulması.
