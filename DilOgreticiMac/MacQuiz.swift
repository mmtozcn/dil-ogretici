import SwiftUI

/// Mac'teki quiz mantığı (panel ve açılır pencere için ayrı ayrı örnek).
@MainActor
final class MacQuiz: ObservableObject {
    @Published private(set) var question: QuizQuestion
    @Published private(set) var selected: Int?

    /// Cevaptan sonra kendiliğinden sonraki soruya geçilsin mi (saniye; nil = hayır).
    var autoAdvanceAfter: TimeInterval?
    /// Cevap verilince çağrılır (doğru mu?).
    var onAnswer: ((Bool) -> Void)?

    private var advanceWork: DispatchWorkItem?

    @Published var streak = UserDefaults.standard.integer(forKey: "mac.streak") {
        didSet { UserDefaults.standard.set(streak, forKey: "mac.streak") }
    }

    init(autoAdvanceAfter: TimeInterval? = nil) {
        self.autoAdvanceAfter = autoAdvanceAfter
        question = QuizQuestion.next()
    }

    var word: Word { question.word }
    var isAnswered: Bool { selected != nil }
    var isCorrect: Bool { selected == question.correctOption }

    func choose(_ index: Int) {
        guard selected == nil else { return }
        selected = index
        let correct = index == question.correctOption
        WordStats.record(question.word, correct: correct)
        streak = correct ? streak + 1 : 0
        NSSound(named: correct ? "Glass" : "Basso")?.play()
        MacAppState.shared.refreshDaily()
        onAnswer?(correct)
        if let delay = autoAdvanceAfter {
            let work = DispatchWorkItem { [weak self] in self?.next() }
            advanceWork = work
            DispatchQueue.main.asyncAfter(deadline: .now() + delay, execute: work)
        }
    }

    /// Yalnızca görüntü almak için: istatistiğe yazmadan cevaplanmış göster.
    func previewSelect(_ index: Int) { selected = index }

    func next() {
        advanceWork?.cancel()
        advanceWork = nil
        withAnimation(.easeOut(duration: 0.2)) {
            question = QuizQuestion.next()
            selected = nil
        }
    }
}
