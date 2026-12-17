import Foundation

/// Bir quiz sorusu. Bazen İngilizce → Türkçe, bazen (ters) Türkçe → İngilizce sorulur.
struct QuizQuestion: Codable, Equatable, Hashable {
    /// Sorulan kelime (İngilizcesiyle tanımlanır).
    var english: String
    /// Yanlış seçeneğin geldiği kelime.
    var wrongEnglish: String
    /// true: Türkçe gösterilir, İngilizcesi sorulur.
    var reversed: Bool
    var correctIsFirst: Bool

    static let reverseChance = 0.35

    var word: Word { WordList.word(english: english) ?? WordList.fallback }
    var wrongWord: Word { WordList.word(english: wrongEnglish) ?? WordList.fallback }

    var prompt: String { reversed ? word.turkish : word.english }
    var promptLabel: String {
        let base = reversed ? "İngilizcesi ne?" : (word.kind == .sentence ? "Bu cümle ne demek?" : "Bu ne demek?")
        return word.level.map { "\(base) · \($0.code)" } ?? base
    }
    private var correctText: String { reversed ? word.english : word.turkish }
    private var wrongText: String { reversed ? wrongWord.english : wrongWord.turkish }
    var options: [String] {
        let (c, w) = Self.matchStyle(correctText, wrongText, locale: Locale(identifier: reversed ? "en_US" : "tr_TR"))
        return correctIsFirst ? [c, w] : [w, c]
    }

    /// İki seçenek aynı biçimde görünsün: sondaki nokta atılır, biri büyük harfle başlıyorsa ikisi de
    /// büyük harfle başlar. (Yoksa "ben kaçtım" ile "Benim için çok pahalı." yan yana cevabı ele verir.)
    static func matchStyle(_ a: String, _ b: String, locale: Locale) -> (String, String) {
        func trimDot(_ s: String) -> String { s.hasSuffix(".") && !s.hasSuffix("..") ? String(s.dropLast()) : s }
        func startsUpper(_ s: String) -> Bool { s.first?.isUppercase ?? false }
        func capFirst(_ s: String) -> String {
            guard let first = s.first else { return s }
            return String(first).uppercased(with: locale) + s.dropFirst()
        }
        var x = trimDot(a), y = trimDot(b)
        if startsUpper(x) != startsUpper(y) { x = capFirst(x); y = capFirst(y) }
        return (x, y)
    }
    var correctOption: Int { correctIsFirst ? 0 : 1 }
    var correctAnswer: String { correctText }
    var wrongOption: Int { correctIsFirst ? 1 : 0 }
    /// Yanlış şıkkın öbür dildeki karşılığı (şık Türkçeyse İngilizcesi, İngilizceyse Türkçesi).
    /// Cevaptan sonra gösterilir: yanlış şık da öğrenilsin (ör. "ölüm" ile "ölmek" farkı).
    var wrongGloss: String { reversed ? wrongWord.turkish : wrongWord.english }

    static func make(for word: Word) -> QuizQuestion {
        let reversed = Double.random(in: 0..<1) < reverseChance
        // Yanlış şık aynı türden ve doğru cevaba benzeyen bir öğe olsun (bkz. Distractor), yoksa cevap belli olur.
        let wrong = Distractor.pick(for: word, reversed: reversed, in: WordList.all) ?? WordList.fallback
        return QuizQuestion(english: word.english, wrongEnglish: wrong.english,
                            reversed: reversed, correctIsFirst: Bool.random())
    }

    /// Ağırlıklı seçimle yeni soru.
    static func next() -> QuizQuestion { make(for: WordPicker.next()) }

    var encoded: String {
        (try? JSONEncoder().encode(self)).flatMap { String(data: $0, encoding: .utf8) } ?? ""
    }

    static func decode(_ string: String) -> QuizQuestion? {
        guard let data = string.data(using: .utf8) else { return nil }
        return try? JSONDecoder().decode(QuizQuestion.self, from: data)
    }
}
