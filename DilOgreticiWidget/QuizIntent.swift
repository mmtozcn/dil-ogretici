import AppIntents
import WidgetKit

/// Quiz widget'ındaki bütün dokunuşlar. Uygulamayı açmaz, sadece widget'ı günceller.
/// action: 0 ya da 1 = o seçeneği seç, 2 = cevaplandıysa sonraki soru, 3 = her durumda sonraki soru.
/// question: dokunulan anda ekranda görünen soru; cevap her zaman o soruya göre değerlendirilir.
struct QuizIntent: AppIntent {
    static var title: LocalizedStringResource = "Quiz cevabı"
    static var openAppWhenRun: Bool = false
    static var isDiscoverable: Bool = false

    @Parameter(title: "Eylem")
    var action: Int

    @Parameter(title: "Soru")
    var question: String

    init() {
        action = 3
        question = ""
    }

    init(action: Int, question: QuizQuestion) {
        self.action = action
        self.question = question.encoded
    }

    func perform() async throws -> some IntentResult {
        var state = QuizState.load().resolved(at: Date())
        let shown = QuizQuestion.decode(question)

        switch action {
        case 0, 1:
            if let shown, shown != state.question {
                // Ekranda başka bir soru görünüyordu.
                if shown == state.lastAnswered {
                    // Zaten cevaplanmış soru: tekrar sayma (sonraki soru zaten hazır).
                } else {
                    state.question = shown
                    state.chosen = nil
                    state.answer(action)
                }
            } else if state.isAnswered {
                state.advance()
            } else {
                state.answer(action)
            }
        case 2:
            if state.isAnswered { state.advance() }
        default:
            state.advance()
        }
        state.save()
        // Hedef tuttuysa bugünkü hatırlatma kalksın, değilse kalan soru sayısı güncellensin.
        Reminder.reschedule()
        return .result()
    }
}
