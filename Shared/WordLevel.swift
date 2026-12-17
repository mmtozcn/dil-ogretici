import Foundation

/// Bir öğenin seviyesi. CEFR'e göre; A1 sözlükte yok (çok temel olduğu için).
/// Seviye listesi: Shared/Sozluk/Seviyeler.swift (TV için export_words.py aynı listeyi kullanır).
enum WordLevel: String, Codable, CaseIterable, Identifiable, Comparable {
    case a2 = "A2", b1 = "B1", b1plus = "B1+", b2 = "B2", c1 = "C1"

    var id: String { rawValue }
    var code: String { rawValue }

    var title: String {
        switch self {
        case .a2: return "Elementary"
        case .b1: return "Pre-intermediate"
        case .b1plus: return "Intermediate"
        case .b2: return "Upper-intermediate"
        case .c1: return "Advanced"
        }
    }

    /// "Upper-intermediate (B2)"
    var longTitle: String { "\(title) (\(code))" }

    private var order: Int { Self.allCases.firstIndex(of: self) ?? 0 }
    static func < (a: WordLevel, b: WordLevel) -> Bool { a.order < b.order }

    static func of(_ english: String) -> WordLevel? { table[WordKind.normalize(english)] }

    static let table: [String: WordLevel] = {
        var map: [String: WordLevel] = [:]
        for line in levelsText.split(separator: "\n") {
            let parts = line.split(separator: "|").map { $0.trimmingCharacters(in: .whitespaces) }
            guard parts.count == 2, let level = WordLevel(rawValue: parts[1]) else { continue }
            map[WordKind.normalize(parts[0])] = level
        }
        return map
    }()
}

/// Quiz'de hangi seviyeden soru gelsin: Karışık ya da tek seviye. Uygulama, widget'lar ve Mac aynı ayarı okur.
enum QuizLevel: String, CaseIterable, Identifiable {
    case mixed = "karisik", a2 = "A2", b1 = "B1", b1plus = "B1+", b2 = "B2", c1 = "C1"

    var id: String { rawValue }
    var level: WordLevel? { WordLevel(rawValue: rawValue) }

    var title: String { level?.longTitle ?? "Karışık seviye" }
    /// Dar yerler için: "Karışık", "B2".
    var shortTitle: String { level?.code ?? "Karışık" }

    private static let key = "quizLevel.v1"

    static var current: QuizLevel {
        get { AppGroup.defaults.string(forKey: key).flatMap(QuizLevel.init(rawValue:)) ?? .mixed }
        set { AppGroup.defaults.set(newValue.rawValue, forKey: key) }
    }
}

/// Soru türü (QuizMode) ve seviye (QuizLevel) birlikte. Seçilen ikisine uyan öğe yoksa önce seviye,
/// sonra tür gevşetilir (ör. kullanıcının kendi listesinde seviye bilgisi yoksa).
enum QuizFilter {
    static func pool(_ words: [Word], mode: QuizMode = .current, level: QuizLevel = .current) -> [Word] {
        let byKind = mode.filter(words)
        guard let wanted = level.level else { return byKind }
        let both = byKind.filter { $0.level == wanted }
        if !both.isEmpty { return both }
        let byLevel = words.filter { $0.level == wanted }
        return byLevel.isEmpty ? byKind : byLevel
    }

    /// Öğe şu anki seçime uyuyor mu (widget'ta eski soruyu yenilemek için).
    static func includes(_ word: Word) -> Bool {
        let pool = pool(WordList.all)
        return pool.contains { $0.english == word.english }
    }
}

extension Word {
    var level: WordLevel? { WordLevel.of(english) }
}
