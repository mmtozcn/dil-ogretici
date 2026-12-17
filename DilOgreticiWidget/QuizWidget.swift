import SwiftUI
import WidgetKit

struct QuizEntry: TimelineEntry {
    let date: Date
    let state: QuizState
}

/// Tek giriş, kendiliğinden yenilenmez: sadece dokununca değişir (çizim yükü çok hafif).
struct QuizProvider: TimelineProvider {
    func placeholder(in context: Context) -> QuizEntry {
        QuizEntry(date: Date(), state: .sample)
    }

    func getSnapshot(in context: Context, completion: @escaping (QuizEntry) -> Void) {
        completion(context.isPreview ? placeholder(in: context) : QuizEntry(date: Date(), state: QuizState.load()))
    }

    /// Cevaplandıysa iki giriş: cevaplı hâli şimdi, sonraki soru 3 sn sonra (yanlış şıkkın anlamı da okunsun). Yoksa tek giriş.
    func getTimeline(in context: Context, completion: @escaping (Timeline<QuizEntry>) -> Void) {
        let now = Date()
        let stored = QuizState.load()
        var entries: [QuizEntry]
        if stored.isAnswered, let advanceAt = stored.advanceAt, advanceAt > now {
            entries = [QuizEntry(date: now, state: stored),
                       QuizEntry(date: advanceAt, state: stored.resolved(at: advanceAt))]
        } else {
            let current = stored.resolved(at: now)
            if current != stored { current.save() }
            entries = [QuizEntry(date: now, state: current)]
        }
        completion(Timeline(entries: entries, policy: .never))
    }
}

struct QuizWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: "QuizWidget", provider: QuizProvider()) { entry in
            QuizWidgetView(state: entry.state)
        }
        .configurationDisplayName("Kelime Quiz")
        .description("Ana ekrandan çık: kelimeyi gör, doğru Türkçesini seç.")
        .supportedFamilies([.systemSmall, .systemMedium])
        .contentMarginsDisabled()
    }
}

struct QuizWidgetView: View {
    @Environment(\.widgetFamily) private var family
    let state: QuizState

    var body: some View {
        Group {
            if family == .systemMedium { medium } else { small }
        }
        .containerBackground(for: .widget) { Theme.hero }
    }

    // MARK: Küçük: kelime + alt alta iki seçenek

    private var small: some View {
        VStack(spacing: 0) {
            tapArea(action: 2) {
                VStack(spacing: 3) {
                    CapsLabel(state.question.promptLabel, color: .white.opacity(0.75), size: 8)
                    Text(state.question.prompt)
                        .font(.system(size: 19, weight: .heavy, design: .rounded))
                        .heroTextStyle()
                        .lineLimit(2)
                        .minimumScaleFactor(0.5)
                        .multilineTextAlignment(.center)
                }
                .padding(.horizontal, 10)
                .padding(.top, 10)
                .padding(.bottom, 4)
            }
            VStack(spacing: 0) {
                optionButton(0, fontSize: 12, badge: 18).padding(.horizontal, 8).padding(.vertical, 3)
                optionButton(1, fontSize: 12, badge: 18).padding(.horizontal, 8).padding(.top, 3).padding(.bottom, 8)
            }
        }
    }

    // MARK: Orta: kelime üstte, seçenekler yan yana, altta puan ve "Sonraki"

    private var medium: some View {
        VStack(spacing: 0) {
            tapArea(action: 2) {
                VStack(spacing: 3) {
                    HStack(spacing: 6) {
                        CapsLabel("Dil Öğretici", color: .white.opacity(0.6), size: 8)
                        Spacer(minLength: 0)
                        CapsLabel(state.question.promptLabel, color: .white.opacity(0.85), size: 8)
                    }
                    Text(state.question.prompt)
                        .font(.system(size: 26, weight: .heavy, design: .rounded))
                        .heroTextStyle()
                        .lineLimit(2)
                        .multilineTextAlignment(.center)
                        .minimumScaleFactor(0.5)
                }
                .padding(.horizontal, 14)
                .padding(.top, 11)
                .padding(.bottom, 5)
            }
            HStack(spacing: 0) {
                optionButton(0, fontSize: 14, badge: 22).padding(.leading, 12).padding(.trailing, 4).padding(.vertical, 4)
                optionButton(1, fontSize: 14, badge: 22).padding(.leading, 4).padding(.trailing, 12).padding(.vertical, 4)
            }
            HStack(spacing: 0) {
                tapArea(action: 2) {
                    HStack(spacing: 10) {
                        stat("checkmark", "\(state.correctCount)/\(state.answeredCount)", .white)
                        stat("flame.fill", "\(state.streak)", Theme.orange)
                        stat("target", "\(DailyProgress.today)/\(DailyProgress.goal)", .white.opacity(0.8))
                    }
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.leading, 14)
                }
                tapArea(action: 3) {
                    HStack(spacing: 3) {
                        Text("Sonraki")
                        Image(systemName: "arrow.right")
                    }
                    .font(.system(size: 11, weight: .bold, design: .rounded))
                    .foregroundStyle(Theme.primary)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(Capsule().fill(Color.white))
                    .padding(.horizontal, 12)
                }
                .fixedSize(horizontal: true, vertical: false)
            }
            .frame(height: 32)
            .padding(.bottom, 4)
        }
    }

    // MARK: Parçalar

    private func stat(_ icon: String, _ text: String, _ color: Color) -> some View {
        HStack(spacing: 3) {
            Image(systemName: icon).font(.system(size: 9, weight: .bold))
            Text(text).font(.system(size: 11, weight: .bold, design: .rounded)).monospacedDigit()
        }
        .foregroundStyle(color)
    }

    private func optionButton(_ index: Int, fontSize: CGFloat, badge: CGFloat) -> some View {
        let options = state.question.options
        let text = index < options.count ? options[index] : ""
        let look = look(for: index)
        return Button(intent: QuizIntent(action: index, question: state.question)) {
            HStack(spacing: 7) {
                ZStack {
                    Circle().fill(look.badgeFill)
                    if look.icon.isEmpty {
                        Text(index == 0 ? "A" : "B")
                            .font(.system(size: badge * 0.5, weight: .heavy, design: .rounded))
                            .foregroundStyle(look.badgeText)
                    } else {
                        Image(systemName: look.icon)
                            .font(.system(size: badge * 0.45, weight: .heavy))
                            .foregroundStyle(look.badgeText)
                    }
                }
                .frame(width: badge, height: badge)
                VStack(alignment: .leading, spacing: 1) {
                    Text(text.isEmpty ? "—" : text)
                        .font(.system(size: fontSize, weight: .semibold, design: .rounded))
                        .foregroundStyle(look.text)
                        .lineLimit(2)
                        .minimumScaleFactor(0.5)
                    // Cevaptan sonra yanlış şıkkın anlamı (şık Türkçeyse İngilizcesi, İngilizceyse Türkçesi).
                    if state.chosen != nil && index == state.question.wrongOption {
                        Text("= \(state.question.wrongGloss)")
                            .font(.system(size: fontSize * 0.8, weight: .medium, design: .rounded))
                            .foregroundStyle(look.text.opacity(0.85))
                            .lineLimit(1)
                            .minimumScaleFactor(0.6)
                    }
                }
                .multilineTextAlignment(.leading)
                Spacer(minLength: 0)
            }
            .padding(.horizontal, 7)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(look.fill)
                    .overlay(RoundedRectangle(cornerRadius: 14, style: .continuous).strokeBorder(look.border, lineWidth: 1))
            )
            .opacity(look.dimmed ? 0.7 : 1)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }

    private struct Look {
        var fill = Color.white.opacity(0.20)
        var border = Color.white.opacity(0.18)
        var text = Color.white
        var badgeFill = Color.white
        var badgeText = Theme.primary
        var icon = ""
        var dimmed = false
    }

    private func look(for index: Int) -> Look {
        guard let chosen = state.chosen else { return Look() }
        if index == state.question.correctOption {
            return Look(fill: Theme.mint, border: Color.white.opacity(0.5), badgeFill: .white,
                        badgeText: Theme.mint, icon: "checkmark")
        }
        if index == chosen {
            return Look(fill: Theme.coral, border: Color.white.opacity(0.5), badgeFill: .white,
                        badgeText: Theme.coral, icon: "xmark")
        }
        return Look(dimmed: true)
    }

    /// Bir alanın tamamını kaplayan, boşluğa dokununca da uygulama açılmasın diye konan düğme.
    private func tapArea<Label: View>(action: Int, @ViewBuilder _ label: () -> Label) -> some View {
        Button(intent: QuizIntent(action: action, question: state.question)) {
            label()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}
