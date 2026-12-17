import SwiftUI
import AppKit

/// Menü çubuğundaki simgeye tıklayınca açılan panel.
struct MenuPanelView: View {
    @EnvironmentObject var app: MacAppState
    @StateObject private var quiz = MacQuiz()
    @State private var page: Page = .home

    enum Page: String, CaseIterable, Identifiable {
        case home = "Quiz", stats = "İstatistik", list = "Liste", settings = "Ayarlar"
        var id: String { rawValue }
        var icon: String {
            switch self {
            case .home: return "bolt.fill"
            case .stats: return "chart.bar.fill"
            case .list: return "list.bullet.rectangle"
            case .settings: return "gearshape.fill"
            }
        }
    }

    var body: some View {
        VStack(spacing: 0) {
            header
                .padding(.horizontal, 14)
                .padding(.top, 12)
                .padding(.bottom, 10)
            Divider().overlay(Theme.hairline)
            Group {
                switch page {
                case .home: home
                case .stats: StatsPane()
                case .list: ListPane()
                case .settings: SettingsPane()
                }
            }
            .padding(14)
            .frame(maxWidth: .infinity, alignment: .top)
            Divider().overlay(Theme.hairline)
            footer
        }
        .frame(width: 360)
        .background(Theme.background)
        .onAppear { app.refreshDaily(); macLog.notice("panel opened") }
    }

    private var header: some View {
        HStack(spacing: 10) {
            ZStack {
                ProgressRing(progress: Double(app.todayCount) / Double(max(app.dailyGoal, 1)), lineWidth: 4)
                Image(systemName: "target").font(.system(size: 11, weight: .bold)).foregroundStyle(Theme.orange)
            }
            .frame(width: 30, height: 30)
            VStack(alignment: .leading, spacing: 1) {
                Text("Dil Öğretici").font(.system(size: 14, weight: .heavy, design: .rounded)).foregroundStyle(Theme.text)
                Text("Bugün \(app.todayCount)/\(app.dailyGoal)")
                    .font(.system(size: 11, weight: .medium)).foregroundStyle(Theme.text2)
            }
            Spacer()
            chip("flame.fill", "\(app.dayStreak) gün", Theme.orange)
            chip("star.fill", "\(quiz.streak)", Theme.violet)
        }
    }

    private func chip(_ icon: String, _ text: String, _ color: Color) -> some View {
        HStack(spacing: 3) {
            Image(systemName: icon).font(.system(size: 10, weight: .bold))
            Text(text).font(.system(size: 11, weight: .bold, design: .rounded))
        }
        .foregroundStyle(color)
        .padding(.horizontal, 7).padding(.vertical, 4)
        .background(Capsule().fill(color.opacity(0.12)))
    }

    private var home: some View {
        VStack(spacing: 12) {
            currentWordCard
            modePicker
            levelPicker
            QuizCardView(quiz: quiz)
        }
        .onChange(of: app.quizMode) { _, _ in quiz.next() }
        .onChange(of: app.quizLevel) { _, _ in quiz.next() }
    }

    /// Soru türü seçimi: Karışık / Kelime / Kalıp / Cümle.
    private var modePicker: some View {
        HStack(spacing: 4) {
            ForEach(QuizMode.allCases) { mode in
                let selected = app.quizMode == mode
                Button { app.quizMode = mode } label: {
                    HStack(spacing: 3) {
                        Image(systemName: mode.icon).font(.system(size: 9, weight: .bold))
                        Text(mode.title).font(.system(size: 11, weight: .bold, design: .rounded))
                    }
                    .foregroundStyle(selected ? Color.white : Theme.text2)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 6)
                    .background(Capsule().fill(selected ? AnyShapeStyle(Theme.hero) : AnyShapeStyle(Theme.card)))
                    .overlay(Capsule().strokeBorder(selected ? Color.clear : Theme.hairline))
                    .contentShape(Capsule())
                }
                .buttonStyle(.plain)
                .help("\(mode.title) soruları")
            }
        }
    }

    /// Seviye seçimi: Karışık ya da Elementary (A2) … Advanced (C1).
    private var levelPicker: some View {
        HStack(spacing: 4) {
            ForEach(QuizLevel.allCases) { level in
                let selected = app.quizLevel == level
                Button { app.quizLevel = level } label: {
                    Text(level.shortTitle)
                        .font(.system(size: 11, weight: .bold, design: .rounded))
                        .foregroundStyle(selected ? Color.white : Theme.text2)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 5)
                        .background(Capsule().fill(selected ? AnyShapeStyle(Theme.hero) : AnyShapeStyle(Theme.card)))
                        .overlay(Capsule().strokeBorder(selected ? Color.clear : Theme.hairline))
                        .contentShape(Capsule())
                }
                .buttonStyle(.plain)
                .help(level.title)
            }
        }
    }

    /// Menü çubuğundaki kelimenin ayrıntısı (kilit ekranı widget'ının Mac karşılığı).
    private var currentWordCard: some View {
        let w = app.menuWord
        return VStack(alignment: .leading, spacing: 4) {
            HStack {
                CapsLabel("Menü çubuğundaki \(w.kind.title.lowercased())", size: 9)
                Spacer()
                Button { MacSpeaker.shared.speak(w.english) } label: { Image(systemName: "speaker.wave.2.fill") }
                    .buttonStyle(.plain).foregroundStyle(Theme.primary).help("Telaffuz")
                Button { app.nextMenuWord() } label: { Image(systemName: "arrow.triangle.2.circlepath") }
                    .buttonStyle(.plain).foregroundStyle(Theme.primary).help("Yeni kelime")
            }
            HStack(alignment: .firstTextBaseline, spacing: 6) {
                Text(w.english).font(.system(size: 17, weight: .heavy, design: .rounded)).foregroundStyle(Theme.text)
                Text(w.turkish).font(.system(size: 13, weight: .medium)).foregroundStyle(Theme.text2).lineLimit(2)
            }
            HStack(alignment: .firstTextBaseline, spacing: 6) {
                Text("“\(w.example)”").font(.system(size: 11)).italic().foregroundStyle(Theme.text2)
                Spacer(minLength: 0)
                SpeakSentenceButton(text: w.example)
            }
            if let tr = w.exampleTR { Text(tr).font(.system(size: 11)).foregroundStyle(Theme.text3) }
        }
        .fixedSize(horizontal: false, vertical: true)
        .padding(10)
        .frame(maxWidth: .infinity, alignment: .leading)
        .themedCard(cornerRadius: 12)
    }

    private var footer: some View {
        HStack(spacing: 2) {
            ForEach(Page.allCases) { p in
                Button { page = p } label: {
                    VStack(spacing: 2) {
                        Image(systemName: p.icon).font(.system(size: 12, weight: .semibold))
                        Text(p.rawValue).font(.system(size: 9, weight: .semibold))
                    }
                    .foregroundStyle(page == p ? Theme.primary : Theme.text3)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 6)
                    .background(RoundedRectangle(cornerRadius: 8).fill(page == p ? Theme.primary.opacity(0.1) : .clear))
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
            }
            Button { NSApp.terminate(nil) } label: {
                VStack(spacing: 2) {
                    Image(systemName: "power").font(.system(size: 12, weight: .semibold))
                    Text("Çıkış").font(.system(size: 9, weight: .semibold))
                }
                .foregroundStyle(Theme.text3)
                .frame(width: 44)
                .padding(.vertical, 6)
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .help("Dil Öğretici'den çık")
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 6)
    }
}
