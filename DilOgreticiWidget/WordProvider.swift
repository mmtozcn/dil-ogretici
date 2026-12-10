import WidgetKit

struct WordEntry: TimelineEntry {
    let date: Date
    let word: Word
}

/// iOS bir widget'ı her ekran açılışında yenilemeye izin vermez. Bunun yerine
/// her dakika yeni kelime gösteren 1 saatlik bir zaman çizelgesi hazırlanır.
/// Kelimeler WordPicker ile seçilir: çok yanlış yapılanlar daha sık gelir.
/// Widget'a dokununca (NextWordIntent) hemen yeni bir sıra hazırlanır.
struct WordProvider: TimelineProvider {
    static let slotLength: TimeInterval = 60
    /// Her yenilemede iOS tüm girişleri önceden çizer; 240 giriş çizimi zaman aşımına uğrayıp
    /// widget'ı boş bırakıyordu. 60 giriş (1 saat) hızlı çiziliyor ve günlük yenileme hakkına sığıyor.
    static let entryCount = 60

    static let sample = WordList.fallback

    private static func seed(for slot: UInt64) -> UInt64 {
        let offset = UserDefaults.standard.integer(forKey: NextWordIntent.offsetKey)
        return slot &* 0x9E3779B97F4A7C15 &+ UInt64(bitPattern: Int64(offset))
    }

    private static func slot(of date: Date) -> UInt64 {
        UInt64(max(0, date.timeIntervalSince1970 / slotLength))
    }

    func placeholder(in context: Context) -> WordEntry {
        WordEntry(date: Date(), word: Self.sample)
    }

    func getSnapshot(in context: Context, completion: @escaping (WordEntry) -> Void) {
        let now = Date()
        let word = context.isPreview ? Self.sample
            : (WordPicker.sequence(count: 1, seed: Self.seed(for: Self.slot(of: now))).first ?? Self.sample)
        completion(WordEntry(date: now, word: word))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<WordEntry>) -> Void) {
        let now = Date()
        let slot = Self.slot(of: now)
        let start = Date(timeIntervalSince1970: Double(slot) * Self.slotLength)
        var words = WordPicker.sequence(count: Self.entryCount, seed: Self.seed(for: slot))
        if words.isEmpty { words = [Self.sample] }
        var entries = [WordEntry(date: now, word: words[0])]
        for i in 1..<words.count {
            entries.append(WordEntry(date: start.addingTimeInterval(Double(i) * Self.slotLength), word: words[i]))
        }
        completion(Timeline(entries: entries, policy: .atEnd))
    }
}
