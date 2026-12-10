import Foundation

/// Bir kelimenin doğru/yanlış sayısı ve aralıklı tekrar (Leitner kutusu) durumu.
struct WordStat: Codable, Equatable {
    var correct = 0
    var wrong = 0
    var lastSeen: Date?
    /// Leitner kutusu 0...5. Eski kayıtlarda yok: 0 sayılır.
    var box: Int?
    /// Bir sonraki tekrar zamanı. Eski kayıtlarda yok: hemen tekrar edilebilir sayılır.
    var due: Date?

    var total: Int { correct + wrong }
    var level: Int { box ?? 0 }
    var isLearned: Bool { level >= 4 }
    func isDue(at date: Date = Date()) -> Bool { (due ?? .distantPast) <= date }

    /// Kutu başına bekleme süresi: hemen, 1, 3, 7, 14, 30 gün.
    static let intervals: [TimeInterval] = [0, 1, 3, 7, 14, 30].map { Double($0) * 86_400 }
}

/// Kelime bazında istatistikler. Hem uygulama hem widget'lar buraya yazar (App Group).
enum WordStats {
    private static let key = "wordStats.v1"
    private static let recentKey = "recentWords.v1"
    private static let recentLimit = 10

    static func all() -> [String: WordStat] {
        guard let data = AppGroup.defaults.data(forKey: key),
              let stats = try? JSONDecoder().decode([String: WordStat].self, from: data) else { return [:] }
        return stats
    }

    private static func save(_ stats: [String: WordStat]) {
        if let data = try? JSONEncoder().encode(stats) { AppGroup.defaults.set(data, forKey: key) }
    }

    static func record(_ word: Word, correct: Bool) {
        var stats = all()
        var stat = stats[word.english] ?? WordStat()
        let now = Date()
        if correct {
            stat.correct += 1
            let box = min(stat.level + 1, WordStat.intervals.count - 1)
            stat.box = box
            stat.due = now.addingTimeInterval(WordStat.intervals[box])
        } else {
            stat.wrong += 1
            stat.box = 0
            stat.due = now
        }
        stat.lastSeen = now
        stats[word.english] = stat
        save(stats)
        DailyProgress.recordAnswer()
    }

    static func reset() {
        AppGroup.defaults.removeObject(forKey: key)
        AppGroup.defaults.removeObject(forKey: recentKey)
    }

    /// Son gösterilen kelimeler (hemen tekrar gelmesinler diye).
    static var recent: [String] { AppGroup.defaults.stringArray(forKey: recentKey) ?? [] }

    static func markShown(_ word: Word) {
        var list = recent.filter { $0 != word.english }
        list.append(word.english)
        if list.count > recentLimit { list.removeFirst(list.count - recentLimit) }
        AppGroup.defaults.set(list, forKey: recentKey)
    }
}
