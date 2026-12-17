import Foundation

/// Quiz widget'ının durumu (widget'a özel; kelime istatistikleri ayrıca App Group'ta tutulur).
struct QuizState: Codable, Equatable {
    var question: QuizQuestion
    /// Seçilen seçenek: 0 ya da 1. Cevaplanmadıysa nil.
    var chosen: Int?
    /// Cevaptan sonra kısa bir gecikmeyle gösterilecek, önceden hazırlanmış sonraki soru.
    var pending: QuizQuestion?
    var advanceAt: Date?
    /// En son cevaplanan soru (aynı soruya ikinci dokunuş iki kez sayılmasın).
    var lastAnswered: QuizQuestion?
    var correctCount = 0
    var answeredCount = 0
    var streak = 0

    static let advanceDelay: TimeInterval = 1.5
    private static let key = "quizWidgetState.v2"

    var isAnswered: Bool { chosen != nil }

    static var sample: QuizState {
        let words = WordList.all
        let a = words.first ?? WordList.fallback
        let b = words.count > 1 ? words[1] : WordList.fallback
        return QuizState(question: QuizQuestion(english: a.english, wrongEnglish: b.english,
                                                reversed: false, correctIsFirst: true))
    }

    static func load() -> QuizState {
        if let data = UserDefaults.standard.data(forKey: key),
           var state = try? JSONDecoder().decode(QuizState.self, from: data) {
            // Soru türü uygulamadan değiştirildiyse cevaplanmamış eski soruyu yenile.
            let mode = QuizMode.current
            if !state.isAnswered, !mode.includes(state.question.word) {
                state.question = QuizQuestion.next()
                state.save()
            }
            if let pending = state.pending, !mode.includes(pending.word) {
                state.pending = QuizQuestion.next()
                state.save()
            }
            return state
        }
        let fresh = QuizState(question: QuizQuestion.next())
        fresh.save()
        return fresh
    }

    func save() {
        if let data = try? JSONEncoder().encode(self) { UserDefaults.standard.set(data, forKey: Self.key) }
    }

    /// Gecikme süresi dolduysa sonraki soruya geçilmiş hâli.
    func resolved(at date: Date) -> QuizState {
        guard isAnswered, let advanceAt, advanceAt <= date else { return self }
        var copy = self
        copy.advance()
        return copy
    }

    mutating func answer(_ option: Int) {
        guard !isAnswered, option == 0 || option == 1 else { return }
        chosen = option
        answeredCount += 1
        let correct = option == question.correctOption
        if correct { correctCount += 1; streak += 1 } else { streak = 0 }
        WordStats.record(question.word, correct: correct)
        lastAnswered = question
        pending = QuizQuestion.next()
        advanceAt = Date().addingTimeInterval(Self.advanceDelay)
    }

    mutating func advance() {
        question = pending ?? QuizQuestion.next()
        chosen = nil
        pending = nil
        advanceAt = nil
    }
}
