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
    var promptLabel: String { reversed ? "İngilizcesi ne?" : "Bu ne demek?" }
    private var correctText: String { reversed ? word.english : word.turkish }
    private var wrongText: String { reversed ? wrongWord.english : wrongWord.turkish }
    var options: [String] { correctIsFirst ? [correctText, wrongText] : [wrongText, correctText] }
    var correctOption: Int { correctIsFirst ? 0 : 1 }
    var correctAnswer: String { correctText }

    static func make(for word: Word) -> QuizQuestion {
        let reversed = Double.random(in: 0..<1) < reverseChance
        let candidates = WordList.all.filter {
            $0.english != word.english && (reversed ? $0.english != word.english : $0.turkish != word.turkish)
        }
        let wrong = candidates.randomElement() ?? WordList.fallback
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
