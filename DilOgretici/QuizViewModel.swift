import SwiftUI
import UIKit
import WidgetKit

/// Oyunun mantığı: hata yapılan kelimelere ağırlık vererek kelime seç, bazen ters yönde sor,
/// bir doğru bir yanlış seçenek hazırla, cevabı kontrol et ve istatistiğe yaz.
@MainActor
final class QuizViewModel: ObservableObject {
    @Published private(set) var question: QuizQuestion
    @Published private(set) var selected: Int?

    // Puanlar telefonda saklanır (UserDefaults).
    @Published var score = UserDefaults.standard.integer(forKey: "score") {
        didSet { UserDefaults.standard.set(score, forKey: "score") }
    }
    @Published var streak = UserDefaults.standard.integer(forKey: "streak") {
        didSet { UserDefaults.standard.set(streak, forKey: "streak") }
    }
    @Published var bestStreak = UserDefaults.standard.integer(forKey: "bestStreak") {
        didSet { UserDefaults.standard.set(bestStreak, forKey: "bestStreak") }
    }

    /// Bugün verilen cevap sayısı (widget'tan verilenler dahil) ve günlük hedef.
    @Published private(set) var todayCount = DailyProgress.today
    @Published private(set) var dailyGoal = DailyProgress.goal

    /// Soru türü (Karışık / Kelime / Kalıp / Cümle). Widget'lar da aynı ayarı kullanır.
    @Published private(set) var mode = QuizMode.current

    /// Seviye (Karışık ya da Elementary A2 … Advanced C1). Widget'lar da aynı ayarı kullanır.
    @Published private(set) var level = QuizLevel.current

    init() {
        question = QuizQuestion.next()
    }

    func setMode(_ newMode: QuizMode) {
        guard newMode != mode else { return }
        mode = newMode
        QuizMode.current = newMode
        UISelectionFeedbackGenerator().selectionChanged()
        next()
        WidgetCenter.shared.reloadAllTimelines()
    }

    func setLevel(_ newLevel: QuizLevel) {
        guard newLevel != level else { return }
        level = newLevel
        QuizLevel.current = newLevel
        UISelectionFeedbackGenerator().selectionChanged()
        next()
        WidgetCenter.shared.reloadAllTimelines()
    }

    func refreshDaily() {
        todayCount = DailyProgress.today
        dailyGoal = DailyProgress.goal
    }

    var current: Word { question.word }
    var options: [String] { question.options }
    var isAnswered: Bool { selected != nil }
    var isCorrect: Bool { selected == question.correctOption }

    func choose(_ index: Int) {
        guard selected == nil else { return }
        selected = index
        let correct = index == question.correctOption
        WordStats.record(question.word, correct: correct)
        refreshDaily()
        Reminder.reschedule()
        if correct {
            score += 1
            streak += 1
            bestStreak = max(bestStreak, streak)
            UINotificationFeedbackGenerator().notificationOccurred(.success)
        } else {
            streak = 0
            UINotificationFeedbackGenerator().notificationOccurred(.error)
        }
    }

    func next() {
        question = QuizQuestion.next()
        selected = nil
    }
}
