import Foundation

/// Bir öğenin türü: tek kelime, kalıp (deyim, phrasal verb, kalıp ifade) ya da tam cümle.
/// Tür listede ayrıca yazılmaz: İngilizcesinden tahmin edilir, tahminin tutmadığı öğeler
/// `overridesText` içinde elle belirtilir. (TV listesi de aynı kuralla üretilir: export_words.py)
enum WordKind: String, Codable, CaseIterable, Identifiable {
    case word = "kelime", phrase = "kalip", sentence = "cumle"

    var id: String { rawValue }

    var title: String {
        switch self {
        case .word: return "Kelime"
        case .phrase: return "Kalıp"
        case .sentence: return "Cümle"
        }
    }

    static func of(_ english: String) -> WordKind {
        let key = normalize(english)
        return overrides[key] ?? guess(key)
    }

    static func normalize(_ english: String) -> String {
        english.replacingOccurrences(of: "\u{2019}", with: "'")
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .lowercased()
    }

    /// Kural: tek kelime → kelime; . ? ! ile biten → cümle; "I'm …" ya da özneyle başlayan
    /// 3+ kelime → cümle; "don't …" / "let's …" ile başlayan 3+ kelime → cümle; gerisi kalıp.
    static func guess(_ key: String) -> WordKind {
        let parts = key.split(separator: " ").map(String.init)
        guard parts.count > 1 else { return .word }
        if let last = key.last, ".?!".contains(last) { return .sentence }
        let first = parts[0]
        if first == "i'm" { return .sentence }
        if parts.count >= 3, first == "don't" || first == "let's" || subjects.contains(first) { return .sentence }
        return .phrase
    }

    private static let subjects: Set<String> = [
        "i", "i'll", "i've", "i'd", "you", "you're", "you've", "you'll", "it", "it's", "that", "that's",
        "this", "we", "we're", "they", "he", "she", "there's", "what's", "how's", "what", "how", "who",
        "where", "why", "can", "could", "do", "did", "is", "are", "was", "would", "will",
    ]

    static let overrides: [String: WordKind] = {
        var map: [String: WordKind] = [:]
        for line in overridesText.split(separator: "\n") {
            let parts = line.split(separator: "|").map { $0.trimmingCharacters(in: .whitespaces) }
            guard parts.count == 2, let kind = WordKind(rawValue: parts[1]) else { continue }
            map[normalize(parts[0])] = kind
        }
        return map
    }()

    /// Kuralın yanlış tahmin ettiği öğeler: `ingilizce | kelime/kalip/cumle`
    static let overridesText = """
    patch notes | kelime
    boss fight | kelime
    side quest | kelime
    save point | kelime
    spawn camping | kelime
    low HP | kelime
    due date | kelime
    free trial | kelime
    rush hour | kelime
    day off | kelime
    weekend plans | kelime
    terms and conditions | kelime
    right? | kalip
    Shut up! | kalip
    what the hell | kalip
    you got it | kalip
    I'm sorry? | kalip
    come again? | kalip
    how should I put it | kalip
    what goes around comes around | kalip
    do the dishes | kalip
    mind your own business | cumle
    none of your business | cumle
    make yourself at home | cumle
    leave me alone | cumle
    the ball is in your court | cumle
    servers are down | cumle
    sounds good | cumle
    sounds like a plan | cumle
    """
}

/// Quiz'de hangi türden soru gelsin. Uygulama, widget'lar ve Mac aynı ayarı okur.
enum QuizMode: String, CaseIterable, Identifiable {
    case mixed = "karisik", word = "kelime", phrase = "kalip", sentence = "cumle"

    var id: String { rawValue }

    var title: String {
        switch self {
        case .mixed: return "Karışık"
        case .word: return "Kelime"
        case .phrase: return "Kalıp"
        case .sentence: return "Cümle"
        }
    }

    var icon: String {
        switch self {
        case .mixed: return "shuffle"
        case .word: return "textformat.abc"
        case .phrase: return "text.quote"
        case .sentence: return "text.bubble"
        }
    }

    var kind: WordKind? {
        switch self {
        case .mixed: return nil
        case .word: return .word
        case .phrase: return .phrase
        case .sentence: return .sentence
        }
    }

    private static let key = "quizMode.v1"

    static var current: QuizMode {
        get { AppGroup.defaults.string(forKey: key).flatMap(QuizMode.init(rawValue:)) ?? .mixed }
        set { AppGroup.defaults.set(newValue.rawValue, forKey: key) }
    }

    /// Bu türdeki öğeler. Listede bu türden hiç yoksa (ör. kullanıcının kendi listesi) tüm liste.
    func filter(_ words: [Word]) -> [Word] {
        guard let kind else { return words }
        let matching = words.filter { $0.kind == kind }
        return matching.isEmpty ? words : matching
    }

    func includes(_ word: Word) -> Bool {
        guard let kind, word.kind != kind else { return true }
        return !WordList.all.contains { $0.kind == kind } // bu türden hiç yoksa her şey olur
    }
}

extension Word {
    var kind: WordKind { WordKind.of(english) }
}
