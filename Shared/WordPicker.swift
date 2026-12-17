import Foundation

/// Kelime seçici: çok yanlış yapılan kelimeler daha sık, iyi bilinenler daha seyrek gelir.
enum WordPicker {
    /// Ağırlık: hiç görülmemiş = 2; tekrar zamanı gelmiş = (yanlış + 1) * 3 / (doğru + 1);
    /// tekrar zamanı henüz gelmemiş = 0.05 (başka kelime kalmadıkça neredeyse hiç gelmez).
    static func weight(of word: Word, stats: [String: WordStat], now: Date = Date()) -> Double {
        guard let s = stats[word.english], s.total > 0 else { return 2 }
        guard s.isDue(at: now) else { return 0.05 }
        return Double(s.wrong + 1) * 3 / Double(s.correct + 1)
    }

    /// Seçilen soru türüne (QuizMode) ve seviyeye (QuizLevel) uyan öğeler.
    static func pool() -> [Word] { QuizFilter.pool(WordList.all) }

    static func pick<G: RandomNumberGenerator>(from words: [Word], stats: [String: WordStat], avoiding recent: [String],
                                               using rng: inout G) -> Word {
        guard !words.isEmpty else { return WordList.fallback }
        let avoid = Set(recent.suffix(min(10, words.count / 2)))
        var pool = words.filter { !avoid.contains($0.english) }
        if pool.isEmpty { pool = words }
        let now = Date()
        let weights = pool.map { weight(of: $0, stats: stats, now: now) }
        let total = weights.reduce(0, +)
        guard total > 0 else { return pool[Int.random(in: 0..<pool.count, using: &rng)] }
        var r = Double.random(in: 0..<total, using: &rng)
        for (word, w) in zip(pool, weights) {
            if r < w { return word }
            r -= w
        }
        return pool[pool.count - 1]
    }

    /// Uygulama ve quiz widget'ı için: rastgele seç ve "son gösterilenler"e ekle.
    static func next() -> Word {
        var rng = SystemRandomNumberGenerator()
        let word = pick(from: pool(), stats: WordStats.all(), avoiding: WordStats.recent, using: &rng)
        WordStats.markShown(word)
        return word
    }

    /// Kilit ekranı widget'ı için: aynı tohumdan hep aynı sıra (çizimler tutarlı olsun).
    static func sequence(count: Int, seed: UInt64) -> [Word] {
        var rng = SplitMix64(seed: seed)
        let stats = WordStats.all()
        let words = pool()
        var recent: [String] = []
        var result: [Word] = []
        result.reserveCapacity(count)
        for _ in 0..<max(0, count) {
            let word = pick(from: words, stats: stats, avoiding: recent, using: &rng)
            result.append(word)
            recent.append(word.english)
        }
        return result
    }
}

/// Basit, tohumlanabilir rastgele sayı üreteci.
struct SplitMix64: RandomNumberGenerator {
    private var state: UInt64
    init(seed: UInt64) { state = seed }
    mutating func next() -> UInt64 {
        state &+= 0x9E3779B97F4A7C15
        var z = state
        z = (z ^ (z >> 30)) &* 0xBF58476D1CE4E5B9
        z = (z ^ (z >> 27)) &* 0x94D049BB133111EB
        return z ^ (z >> 31)
    }
}
