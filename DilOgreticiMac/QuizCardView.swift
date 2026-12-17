import SwiftUI

/// Küçük quiz kartı: indigo soru kartı, A/B seçenekleri, cevaptan sonra örnek cümle.
/// Menü panelinde ve kendiliğinden çıkan pencerede aynı görünüm kullanılır.
struct QuizCardView: View {
    @ObservedObject var quiz: MacQuiz
    var showNextButton = true

    var body: some View {
        VStack(spacing: 10) {
            promptCard
            HStack(spacing: 8) {
                ForEach(Array(quiz.question.options.enumerated()), id: \.offset) { index, text in
                    OptionButton(letter: index == 0 ? "A" : "B", text: text,
                                 state: state(for: index)) { quiz.choose(index) }
                        .keyboardShortcut(KeyEquivalent(index == 0 ? "1" : "2"), modifiers: [])
                }
            }
            if quiz.isAnswered { feedback.transition(.opacity.combined(with: .move(edge: .top))) }
        }
        .animation(.spring(response: 0.3, dampingFraction: 0.85), value: quiz.selected)
    }

    private var promptCard: some View {
        VStack(spacing: 6) {
            HStack {
                CapsLabel(quiz.question.promptLabel, color: .white.opacity(0.8), size: 10)
                Spacer()
                if !quiz.question.reversed || quiz.isAnswered {
                    Button { MacSpeaker.shared.speak(quiz.word.english) } label: {
                        Image(systemName: "speaker.wave.2.fill")
                            .font(.system(size: 11, weight: .semibold))
                            .foregroundStyle(.white)
                            .padding(6)
                            .background(Circle().fill(.white.opacity(0.2)))
                    }
                    .buttonStyle(.plain)
                    .help("Telaffuz")
                }
            }
            Text(quiz.question.prompt)
                .font(.system(size: 24, weight: .heavy, design: .rounded))
                .multilineTextAlignment(.center)
                .minimumScaleFactor(0.6)
                .lineLimit(2)
                .heroTextStyle()
                .frame(maxWidth: .infinity)
                .padding(.bottom, 6)
                .id(quiz.question)
                .transition(.push(from: .trailing))
        }
        .padding(12)
        .background(RoundedRectangle(cornerRadius: 16, style: .continuous).fill(Theme.hero))
    }

    private var feedback: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 6) {
                Image(systemName: quiz.isCorrect ? "checkmark.circle.fill" : "xmark.circle.fill")
                    .foregroundStyle(quiz.isCorrect ? Theme.mint : Theme.coral)
                Text(quiz.isCorrect ? "Doğru!" : "Doğrusu: \(quiz.question.correctAnswer)")
                    .font(.system(size: 12, weight: .bold, design: .rounded))
                    .foregroundStyle(Theme.text)
                Spacer()
                if showNextButton {
                    Button("Sonraki") { quiz.next() }
                        .buttonStyle(PillButtonStyle())
                        .keyboardShortcut(.return, modifiers: [])
                }
            }
            Text("\(quiz.word.english) = \(quiz.word.turkish)")
                .font(.system(size: 11, weight: .semibold))
                .foregroundStyle(Theme.primary)
            // Yanlış şıkkın da anlamı, doğrusunun altında aynı biçimde (ör. "ölüm" ile "ölmek").
            let wrong = quiz.question.wrongWord
            Text("\(wrong.english) = \(wrong.turkish)")
                .font(.system(size: 11, weight: .semibold))
                .foregroundStyle(Theme.coral)
            HStack(alignment: .firstTextBaseline, spacing: 6) {
                Text("“\(quiz.word.example)”")
                    .font(.system(size: 11)).italic()
                    .foregroundStyle(Theme.text2)
                Spacer(minLength: 0)
                SpeakSentenceButton(text: quiz.word.example)
            }
            if let tr = quiz.word.exampleTR {
                Text(tr).font(.system(size: 11)).foregroundStyle(Theme.text3)
            }
        }
        .fixedSize(horizontal: false, vertical: true)
        .padding(10)
        .frame(maxWidth: .infinity, alignment: .leading)
        .themedCard(cornerRadius: 12, fill: Theme.cardSoft)
    }

    private func state(for index: Int) -> OptionButton.State {
        guard let selected = quiz.selected else { return .idle }
        if index == quiz.question.correctOption { return .correct }
        return index == selected ? .wrong : .dimmed
    }
}

struct OptionButton: View {
    enum State { case idle, correct, wrong, dimmed }
    let letter: String
    let text: String
    let state: State
    let action: () -> Void
    @SwiftUI.State private var hover = false

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                Text(letter)
                    .font(.system(size: 11, weight: .heavy, design: .rounded))
                    .foregroundStyle(badgeText)
                    .frame(width: 20, height: 20)
                    .background(Circle().fill(badgeFill))
                Text(text)
                    .font(.system(size: 13, weight: .semibold, design: .rounded))
                    .foregroundStyle(Theme.text)
                    .multilineTextAlignment(.leading)
                    .lineLimit(3)
                    .minimumScaleFactor(0.8)
                Spacer(minLength: 0)
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 10)
            .frame(maxWidth: .infinity, minHeight: 48)
            .background(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(fill)
                    .overlay(RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .strokeBorder(border, lineWidth: state == .idle ? 1 : 2))
            )
            .opacity(state == .dimmed ? 0.5 : 1)
            .scaleEffect(hover && state == .idle ? 1.02 : 1)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .onHover { hover = $0 }
        .animation(.easeOut(duration: 0.12), value: hover)
    }

    private var fill: Color {
        switch state {
        case .correct: return Theme.mint.opacity(0.14)
        case .wrong: return Theme.coral.opacity(0.14)
        default: return hover ? Theme.primary.opacity(0.08) : Theme.card
        }
    }
    private var border: Color {
        switch state {
        case .correct: return Theme.mint
        case .wrong: return Theme.coral
        default: return hover ? Theme.primary.opacity(0.5) : Theme.hairline
        }
    }
    private var badgeFill: Color {
        switch state {
        case .correct: return Theme.mint
        case .wrong: return Theme.coral
        default: return Theme.primary.opacity(0.12)
        }
    }
    private var badgeText: Color { state == .correct || state == .wrong ? .white : Theme.primary }
}

/// Küçük gradyan "hap" düğme.
struct PillButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 11, weight: .bold, design: .rounded))
            .foregroundStyle(.white)
            .padding(.horizontal, 10)
            .padding(.vertical, 5)
            .background(Capsule().fill(Theme.hero))
            .opacity(configuration.isPressed ? 0.75 : 1)
    }
}

/// İkincil düğme (kart zeminli).
struct SoftButtonStyle: ButtonStyle {
    var tint: Color = Theme.primary
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 12, weight: .semibold, design: .rounded))
            .foregroundStyle(tint)
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .frame(maxWidth: .infinity)
            .background(RoundedRectangle(cornerRadius: 9, style: .continuous).fill(tint.opacity(configuration.isPressed ? 0.2 : 0.1)))
    }
}
