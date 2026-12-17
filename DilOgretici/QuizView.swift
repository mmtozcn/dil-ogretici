import SwiftUI

struct QuizView: View {
    @StateObject private var model = QuizViewModel()
    @State private var shakes: CGFloat = 0

    @Environment(\.scenePhase) private var scenePhase

    var body: some View {
        ZStack {
            Theme.background.ignoresSafeArea()

            // Ekrana sığarsa eskisi gibi ortalanır, sığmazsa kaydırılabilir. "Sonraki" düğmesi hep altta görünür.
            GeometryReader { geo in
                ScrollView(.vertical) {
                    VStack(spacing: 0) {
                        header
                            .padding(.bottom, 16)

                        VStack(spacing: 10) {
                            modePicker
                            levelPicker
                        }

                        Spacer(minLength: 24)

                        VStack(spacing: 16) {
                            screenCard
                            options
                        }
                        .id(model.question)
                        .transition(.asymmetric(insertion: .push(from: .trailing), removal: .push(from: .trailing)))

                        feedback
                            .frame(minHeight: 96, alignment: .top)
                            .padding(.top, 22)

                        Spacer(minLength: 16)
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 12)
                    .frame(minHeight: geo.size.height)
                }
                .scrollBounceBehavior(.basedOnSize)
            }
            .safeAreaInset(edge: .bottom) {
                nextButton
                    .padding(.horizontal, 20)
                    .padding(.top, 10)
                    .padding(.bottom, 12)
                    .background(Theme.background.opacity(0.95).ignoresSafeArea(edges: .bottom))
            }
        }
        .onAppear { model.refreshDaily() }
        .onChange(of: scenePhase) { _, phase in
            if phase == .active { model.refreshDaily() }
        }
    }

    // MARK: Üst bilgi: günlük hedef halkası, seri ve puan

    private var header: some View {
        HStack(spacing: 12) {
            HStack(spacing: 10) {
                ZStack {
                    ProgressRing(progress: Double(model.todayCount) / Double(max(model.dailyGoal, 1)),
                                 color: model.todayCount >= model.dailyGoal ? Theme.mint : Theme.orange,
                                 lineWidth: 5)
                    if model.todayCount >= model.dailyGoal {
                        Image(systemName: "checkmark")
                            .font(.system(size: 14, weight: .heavy))
                            .foregroundStyle(Theme.mint)
                    } else {
                        Text("\(model.todayCount)")
                            .font(.system(size: 13, weight: .bold, design: .rounded))
                            .foregroundStyle(Theme.text)
                            .monospacedDigit()
                    }
                }
                .frame(width: 42, height: 42)
                VStack(alignment: .leading, spacing: 1) {
                    CapsLabel("Bugün", color: Theme.text3, size: 10)
                    Text("\(model.todayCount)/\(model.dailyGoal) soru")
                        .font(.system(size: 15, weight: .semibold, design: .rounded))
                        .foregroundStyle(Theme.text)
                        .monospacedDigit()
                }
            }
            Spacer()
            chip(icon: "flame.fill", text: "\(model.streak)",
                 color: model.streak > 0 ? Theme.orange : Theme.text3)
            chip(icon: "star.fill", text: "\(model.score)", color: Theme.primary)
            chip(icon: "trophy.fill", text: "\(model.bestStreak)", color: Theme.text2)
        }
    }

    private func chip(icon: String, text: String, color: Color) -> some View {
        HStack(spacing: 4) {
            Image(systemName: icon).font(.system(size: 12, weight: .bold))
            Text(text).font(.system(size: 14, weight: .bold, design: .rounded)).monospacedDigit()
        }
        .foregroundStyle(color)
        .padding(.horizontal, 10)
        .padding(.vertical, 7)
        .background(Capsule().fill(Theme.card))
        .overlay(Capsule().strokeBorder(Theme.hairline))
        .shadow(color: Theme.shadow, radius: 6, y: 2)
    }

    // MARK: Soru türü seçimi

    private var modePicker: some View {
        HStack(spacing: 6) {
            ForEach(QuizMode.allCases) { mode in
                let selected = model.mode == mode
                Button {
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) { model.setMode(mode) }
                } label: {
                    HStack(spacing: 4) {
                        Image(systemName: mode.icon).font(.system(size: 11, weight: .bold))
                        Text(mode.title).font(.system(size: 13, weight: .bold, design: .rounded))
                    }
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
                    .foregroundStyle(selected ? .white : Theme.text2)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 9)
                    .background(
                        Capsule().fill(selected ? AnyShapeStyle(Theme.hero) : AnyShapeStyle(Theme.card))
                    )
                    .overlay(Capsule().strokeBorder(selected ? Color.clear : Theme.hairline))
                }
                .buttonStyle(PressScaleStyle())
                .accessibilityAddTraits(selected ? .isSelected : [])
            }
        }
    }

    // MARK: Seviye seçimi

    /// Karışık ya da tek seviye (Elementary A2 … Advanced C1). Soru türü seçimiyle birlikte çalışır.
    private var levelPicker: some View {
        Menu {
            Picker("Seviye", selection: Binding(get: { model.level }, set: { model.setLevel($0) })) {
                ForEach(QuizLevel.allCases) { level in
                    Text(level.title).tag(level)
                }
            }
        } label: {
            HStack(spacing: 6) {
                Image(systemName: "chart.bar.fill").font(.system(size: 11, weight: .bold))
                Text("Seviye: \(model.level.title)")
                    .font(.system(size: 13, weight: .bold, design: .rounded))
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
                Image(systemName: "chevron.up.chevron.down").font(.system(size: 10, weight: .bold))
            }
            .foregroundStyle(model.level == .mixed ? Theme.text2 : .white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 9)
            .background(
                Capsule().fill(model.level == .mixed ? AnyShapeStyle(Theme.card) : AnyShapeStyle(Theme.hero))
            )
            .overlay(Capsule().strokeBorder(model.level == .mixed ? Theme.hairline : Color.clear))
        }
        .accessibilityLabel("Seviye: \(model.level.title)")
    }

    // MARK: Soru kartı

    private var screenCard: some View {
        VStack(spacing: 14) {
            CapsLabel(model.question.promptLabel, color: .white.opacity(0.8), size: 12)
            Text(model.question.prompt)
                .font(.system(.largeTitle, design: .rounded).weight(.heavy))
                .heroTextStyle()
                .multilineTextAlignment(.center)
                .minimumScaleFactor(0.5)
                .lineLimit(3)
            // Ters soruda cevabı ele vermesin: İngilizcesi ancak cevaptan sonra okunur.
            if !model.question.reversed || model.isAnswered {
                speakButton(model.current.english, size: 16)
                    .transition(.scale.combined(with: .opacity))
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 34)
        .frame(maxWidth: .infinity, minHeight: 210)
        .background(
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .fill(Theme.hero)
                .overlay(alignment: .topTrailing) {
                    // Hafif süs: köşede büyük, soluk konuşma balonu.
                    Image(systemName: "bubble.left.and.bubble.right.fill")
                        .font(.system(size: 92))
                        .foregroundStyle(.white.opacity(0.08))
                        .offset(x: 14, y: -10)
                        .clipped()
                }
                .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
                .shadow(color: Theme.primary.opacity(0.35), radius: 18, y: 10)
        )
    }

    // MARK: Seçenekler

    private var options: some View {
        VStack(spacing: 12) {
            ForEach(Array(model.options.enumerated()), id: \.offset) { index, option in
                Button {
                    let wasCorrect = index == model.question.correctOption
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.75)) { model.choose(index) }
                    if !wasCorrect { withAnimation(.linear(duration: 0.45)) { shakes += 1 } }
                } label: {
                    optionLabel(index: index, text: option)
                }
                .buttonStyle(PressScaleStyle())
                .disabled(model.isAnswered)
                .modifier(Shake(animatableData: isWrongPick(index) ? shakes : 0))
            }
        }
    }

    private func optionLabel(index: Int, text: String) -> some View {
        let state = optionState(index)
        return HStack(spacing: 14) {
            ZStack {
                Circle().fill(state.badgeFill)
                if state.icon.isEmpty {
                    Text(index == 0 ? "A" : "B")
                        .font(.system(size: 15, weight: .heavy, design: .rounded))
                        .foregroundStyle(state.badgeText)
                } else {
                    Image(systemName: state.icon)
                        .font(.system(size: 14, weight: .heavy))
                        .foregroundStyle(state.badgeText)
                }
            }
            .frame(width: 32, height: 32)
            Text(text)
                .font(.system(size: 19, weight: .semibold, design: .rounded))
                .foregroundStyle(state.text)
                .multilineTextAlignment(.leading)
                .minimumScaleFactor(0.7)
                .lineLimit(2)
            Spacer(minLength: 0)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 16)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .fill(state.fill)
                .overlay(RoundedRectangle(cornerRadius: 22, style: .continuous).strokeBorder(state.border, lineWidth: 1.5))
                .shadow(color: state.glow == .clear ? Theme.shadow : state.glow, radius: 14, y: state.glow == .clear ? 4 : 0)
        )
        .opacity(state.dimmed ? 0.45 : 1)
    }

    private struct OptionLook {
        var fill = Theme.card
        var border = Theme.hairline
        var glow = Color.clear
        var text = Theme.text
        var badgeFill = Theme.primary.opacity(0.12)
        var badgeText = Theme.primary
        var icon = ""
        var dimmed = false
    }

    private func optionState(_ index: Int) -> OptionLook {
        guard model.isAnswered else { return OptionLook() }
        if index == model.question.correctOption {
            return OptionLook(fill: Theme.mint.opacity(0.14), border: Theme.mint, glow: Theme.mint.opacity(0.45),
                              text: Theme.text, badgeFill: Theme.mint, badgeText: .white, icon: "checkmark")
        }
        if index == model.selected {
            return OptionLook(fill: Theme.coral.opacity(0.14), border: Theme.coral, glow: Theme.coral.opacity(0.35),
                              text: Theme.text, badgeFill: Theme.coral, badgeText: .white, icon: "xmark")
        }
        return OptionLook(dimmed: true)
    }

    private func isWrongPick(_ index: Int) -> Bool {
        model.isAnswered && index == model.selected && index != model.question.correctOption
    }

    // MARK: Sonuç ve örnek cümle (konuşma balonu)

    @ViewBuilder
    private var feedback: some View {
        if model.isAnswered {
            VStack(spacing: 14) {
                HStack(spacing: 6) {
                    Image(systemName: model.isCorrect ? "checkmark.circle.fill" : "xmark.circle.fill")
                    Text(model.isCorrect ? "Doğru!" : "Doğrusu: \(model.question.correctAnswer)")
                }
                .font(.system(size: 16, weight: .bold, design: .rounded))
                .foregroundStyle(model.isCorrect ? Theme.mint : Theme.coral)

                // İki şıkkın da anlamı, aynı biçimde alt alta: önce doğru, sonra yanlış şık.
                VStack(spacing: 6) {
                    meaningLine(model.current, icon: "checkmark", color: Theme.mint)
                    meaningLine(model.question.wrongWord, icon: "xmark", color: Theme.coral)
                }

                if !model.current.example.isEmpty {
                    HStack(alignment: .bottom, spacing: 10) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(model.current.example)
                                .font(.system(size: 16, weight: .medium, design: .rounded))
                                .foregroundStyle(Theme.text)
                            if let tr = model.current.exampleTR, !tr.isEmpty {
                                Text(tr)
                                    .font(.system(size: 13, weight: .regular, design: .rounded))
                                    .foregroundStyle(Theme.text2)
                            }
                        }
                            .multilineTextAlignment(.leading)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 10)
                            .background(
                                UnevenRoundedRectangle(topLeadingRadius: 18, bottomLeadingRadius: 4,
                                                       bottomTrailingRadius: 18, topTrailingRadius: 18,
                                                       style: .continuous)
                                    .fill(Theme.primary.opacity(0.12))
                            )
                        speakButton(model.current.example, size: 13)
                        Spacer(minLength: 0)
                    }
                }
            }
            .transition(.move(edge: .bottom).combined(with: .opacity))
        }
    }

    private func meaningLine(_ word: Word, icon: String, color: Color) -> some View {
        HStack(spacing: 6) {
            Image(systemName: icon)
                .font(.system(size: 11, weight: .heavy))
                .foregroundStyle(color)
            Text("\(word.english) = \(word.turkish)")
                .font(.system(size: 14, weight: .semibold, design: .rounded))
                .foregroundStyle(Theme.text2)
                .lineLimit(2)
                .minimumScaleFactor(0.8)
        }
        .multilineTextAlignment(.center)
    }

    private var nextButton: some View {
        Button {
            withAnimation(.spring(response: 0.45, dampingFraction: 0.85)) { model.next() }
        } label: {
            HStack(spacing: 8) {
                Text(model.isAnswered ? "Sonraki" : "Geç")
                Image(systemName: model.isAnswered ? "arrow.right" : "forward.fill")
            }
            .font(.system(size: 18, weight: .bold, design: .rounded))
            .foregroundStyle(model.isAnswered ? .white : Theme.text2)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 17)
            .background(
                Capsule().fill(model.isAnswered ? AnyShapeStyle(Theme.hero) : AnyShapeStyle(Theme.card))
            )
            .overlay(Capsule().strokeBorder(model.isAnswered ? Color.clear : Theme.hairline))
            .shadow(color: model.isAnswered ? Theme.primary.opacity(0.35) : Theme.shadow, radius: 12, y: 4)
        }
        .buttonStyle(PressScaleStyle())
    }

    private func speakButton(_ text: String, size: CGFloat) -> some View {
        Button {
            Speaker.shared.speak(text)
        } label: {
            Image(systemName: "speaker.wave.2.fill")
                .font(.system(size: size, weight: .semibold))
                .foregroundStyle(Theme.primary)
                .frame(width: size * 2.3, height: size * 2.3)
                .background(Circle().fill(Color.white))
                .overlay(Circle().strokeBorder(Theme.hairline))
        }
        .buttonStyle(PressScaleStyle())
        .accessibilityLabel("Telaffuzu dinle")
    }
}

#Preview {
    QuizView()
}
