import Foundation

/// Kelime listesinin metin biçimi (AI'ya verip geri almak için):
/// her satır `ingilizce | türkçe | örnek cümle | cümlenin türkçesi` (son iki bölüm isteğe bağlı). # ile başlayan satırlar ve boş satırlar atlanır.
/// AI'ların eklediği ``` blokları, "- " / "1." / "1)" gibi baştaki işaretler ve fazla boşluklar tolere edilir.
enum WordListParser {
    struct LineError: Equatable {
        let line: Int
        let text: String
        let reason: String
    }

    struct Result {
        var words: [Word] = []
        var errors: [LineError] = []
        /// Aynı İngilizce ikinci kez geldiyse ilki tutulur; atlanan satır sayısı.
        var duplicates: [String] = []
    }

    static func parse(_ text: String) -> Result {
        var result = Result()
        var seen = Set<String>()
        let lines = text.replacingOccurrences(of: "\r\n", with: "\n").components(separatedBy: "\n")
        for (index, rawLine) in lines.enumerated() {
            var line = rawLine.trimmingCharacters(in: .whitespacesAndNewlines)
            if line.isEmpty || line.hasPrefix("#") || line.hasPrefix("```") { continue }
            line = stripListMarker(line)
            // Markdown tablo satırı ihtimali: baş ve sondaki | işaretlerini at.
            if line.hasPrefix("|") { line.removeFirst() }
            if line.hasSuffix("|") { line.removeLast() }
            let parts = line.components(separatedBy: "|").map {
                $0.trimmingCharacters(in: .whitespacesAndNewlines).trimmingCharacters(in: CharacterSet(charactersIn: "`*"))
            }
            if parts.allSatisfy({ $0.allSatisfy { "-: ".contains($0) } }) { continue } // tablo ayırıcı satırı
            guard parts.count >= 2 else {
                result.errors.append(LineError(line: index + 1, text: rawLine, reason: parts.count == 1 && !line.contains("|") ? "| işareti yok (açıklama satırı olabilir, atlandı)" : "| ile ayrılmış en az 2 bölüm yok"))
                continue
            }
            guard parts.count <= 4 else {
                result.errors.append(LineError(line: index + 1, text: rawLine, reason: "4'ten fazla bölüm var"))
                continue
            }
            let english = collapseSpaces(parts[0])
            let turkish = collapseSpaces(parts[1])
            let example = parts.count >= 3 ? collapseSpaces(parts[2]) : ""
            let exampleTR = parts.count >= 4 ? collapseSpaces(parts[3]) : ""
            if english.isEmpty || turkish.isEmpty {
                result.errors.append(LineError(line: index + 1, text: rawLine, reason: "İngilizce ya da Türkçe boş"))
                continue
            }
            if english.lowercased() == "ingilizce" || english.lowercased() == "english" { continue } // başlık satırı
            let key = english.lowercased()
            if seen.contains(key) {
                result.duplicates.append(english)
                continue
            }
            seen.insert(key)
            result.words.append(Word(english: english, turkish: turkish, example: example,
                                     exampleTR: exampleTR.isEmpty || example.isEmpty ? nil : exampleTR))
        }
        return result
    }

    static func format(_ words: [Word]) -> String {
        words.map { w in
            if w.example.isEmpty { return "\(w.english) | \(w.turkish)" }
            if let tr = w.exampleTR, !tr.isEmpty { return "\(w.english) | \(w.turkish) | \(w.example) | \(tr)" }
            return "\(w.english) | \(w.turkish) | \(w.example)"
        }.joined(separator: "\n")
    }

    /// AI'ya verilecek hazır istek + liste.
    static func aiPrompt(for words: [Word]) -> String {
        """
        Aşağıdaki liste bir İngilizce öğrenme uygulamasının kelime listesi.
        Format: her satır `ingilizce | türkçe | örnek cümle | örnek cümlenin türkçesi`
        İsteğim: [BURAYA NE İSTEDİĞİNİ YAZ, örn. "50 yeni kalıp ekle" ya da "çok kolay olanları çıkar"]
        Kurallar:
        - Sadece bu formatta, açıklama yazmadan, listenin TAMAMINI döndür (değişmeyen satırlar dahil).
        - Her satırda tam olarak üç | işareti olsun; cümlelerin içinde | kullanma.
        - Son bölüm, örnek cümlenin doğal Türkçe çevirisi olsun (kelimesi kelimesine değil, günlük konuşma diliyle).
        - Çevirisi eksik olan satırların çevirisini de ekle.
        - Günlük hayatta, oyunlarda, internette ve iş/okul belgelerinde sık geçen, gerçek kullanımdan kelime ve kalıplar seç; sözlük tarzı nadir kelimeler değil.
        - Türkçe anlam doğal ve konuşma dilinde olsun; örnek cümle kısa ve doğal olsun.
        - Aynı İngilizce kelimeyi iki kez yazma.

        \(format(words))
        """
    }

    /// Boş (yeni oluşturulmuş) bir liste için AI'dan sıfırdan liste isteyen hazır metin.
    static func aiPromptNew(listName: String) -> String {
        """
        Bir İngilizce öğrenme uygulaması için "\(listName)" adlı yeni bir kelime listesi hazırla.
        Format: her satır `ingilizce | türkçe | örnek cümle | örnek cümlenin türkçesi`
        İsteğim: [BURAYA NE İSTEDİĞİNİ YAZ, örn. "yazılımcı olarak iş yerinde en çok kullanılan 200 kelime, kalıp ve cümle"]
        Kurallar:
        - Sadece bu formatta, açıklama yazmadan, satırları döndür.
        - Her satırda tam olarak üç | işareti olsun; cümlelerin içinde | kullanma.
        - Tek kelimeler, kısa kalıplar (2-4 kelime) ve tam cümleler karışık olsun; cümleler nokta ya da soru işaretiyle bitsin.
        - Çok basit (A1 seviyesi) kelimeleri ekleme.
        - Gerçek kullanımda sık geçen ifadeler seç; Türkçe anlam doğal ve konuşma dilinde olsun.
        - Son bölüm, örnek cümlenin doğal Türkçe çevirisi olsun.
        - Aynı İngilizce kelimeyi iki kez yazma. En az 50 satır olsun.
        """
    }

    private static func stripListMarker(_ line: String) -> String {
        var s = Substring(line)
        if s.hasPrefix("- ") || s.hasPrefix("* ") || s.hasPrefix("• ") { s = s.dropFirst(2) }
        // "12. " ya da "12) "
        let digits = s.prefix(while: { $0.isNumber })
        if !digits.isEmpty, digits.count <= 4 {
            let rest = s.dropFirst(digits.count)
            if let first = rest.first, first == "." || first == ")" {
                s = rest.dropFirst()
            }
        }
        return s.trimmingCharacters(in: .whitespaces)
    }

    private static func collapseSpaces(_ s: String) -> String {
        s.split(whereSeparator: { $0 == " " || $0 == "\t" }).joined(separator: " ")
    }

    struct Diff {
        var added: [Word] = []
        var removed: [Word] = []
        var changed: [(old: Word, new: Word)] = []
        var unchanged = 0
    }

    static func diff(from old: [Word], to new: [Word]) -> Diff {
        var diff = Diff()
        let oldByKey = Dictionary(old.map { ($0.english.lowercased(), $0) }, uniquingKeysWith: { a, _ in a })
        let newKeys = Set(new.map { $0.english.lowercased() })
        for word in new {
            if let previous = oldByKey[word.english.lowercased()] {
                if previous == word { diff.unchanged += 1 } else { diff.changed.append((previous, word)) }
            } else {
                diff.added.append(word)
            }
        }
        diff.removed = old.filter { !newKeys.contains($0.english.lowercased()) }
        return diff
    }
}
