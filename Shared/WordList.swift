import Foundation

/// Günlük İngilizce sözlüğü. Kaynak: İngilizcede en sık kullanılan kelime listelerinin en güvenilir
/// ikisinin kesişimi: NGSL 1.2 (New General Service List, ~2.800 kelime, 273 milyon kelimelik derlemden)
/// ve Oxford 3000 (Oxford English Corpus sıklığı + öğrenen için önem), ileri seviye için Oxford 5000'in
/// C1 kelimeleri. A1 öğeler (çok temel) ve dil bilgisi kelimeleri (zamir, artikel) yok; A2–C1 kelimeler
/// günlük hayat kategorilerine ayrıldı, kalıplar ve cümleler eklendi. Seviyeler: Sozluk/Seviyeler.swift.
/// Dosyalar Shared/Sozluk/ klasöründe. Her satır `ingilizce | türkçe | örnek | örneğin türkçesi`.
/// Tür (kelime / kalıp / cümle) İngilizcesinden tahmin edilir, bkz. WordKind.swift.
enum WordList {
    /// Etkin liste (kullanıcının yapıştırdığı liste ya da varsayılan). Bkz. WordStore.
    static var all: [Word] { WordStore.current }

    /// Sözlük bölümleri, bu sırayla. Aynı İngilizce iki kez geçerse ilki kalır.
    /// (TV listesi de bu sırayla üretilir: DilOgreticiTV/tools/export_words.py)
    static let sections: [String] = [
        homeText, peopleText, workText, worldText, verbsText, adjectivesText, generalText,
        phrasesText, sentencesText, advancedText, advancedPhrasesText, advancedSentencesText,
    ]

    /// Uygulamayla gelen varsayılan liste.
    static let builtIn: [Word] = {
        var seen = Set<String>()
        return sections.flatMap { WordListParser.parse($0).words }
            .filter { seen.insert($0.english.lowercased()).inserted }
    }()
}
