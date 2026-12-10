import SwiftUI

struct StatsPane: View {
    @EnvironmentObject var app: MacAppState
    @State private var stats = WordStats.all()
    @State private var confirmReset = false

    private var answered: [WordStat] { Array(stats.values) }
    private var correct: Int { answered.reduce(0) { $0 + $1.correct } }
    private var wrong: Int { answered.reduce(0) { $0 + $1.wrong } }
    private var accuracy: Double { correct + wrong == 0 ? 0 : Double(correct) / Double(correct + wrong) }
    private var learned: Int { answered.filter(\.isLearned).count }
    private var due: Int { answered.filter { $0.total > 0 && $0.isDue() }.count }
    private var hardest: [(String, WordStat)] {
        stats.filter { $0.value.wrong > 0 }
            .sorted { ($0.value.wrong, -$0.value.correct) > ($1.value.wrong, -$1.value.correct) }
            .prefix(6).map { ($0.key, $0.value) }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 14) {
                ZStack {
                    ProgressRing(progress: accuracy, color: Theme.mint, lineWidth: 6)
                    Text("%\(Int((accuracy * 100).rounded()))")
                        .font(.system(size: 14, weight: .heavy, design: .rounded)).foregroundStyle(Theme.text)
                }
                .frame(width: 58, height: 58)
                VStack(alignment: .leading, spacing: 4) {
                    row("checkmark.circle.fill", Theme.mint, "\(correct) doğru · \(wrong) yanlış")
                    row("graduationcap.fill", Theme.primary, "\(learned) kelime öğrenildi")
                    row("clock.arrow.circlepath", Theme.orange, "\(due) kelime tekrar bekliyor")
                    row("books.vertical.fill", Theme.violet, "\(WordList.all.count) kelimelik liste")
                }
            }
            .padding(12)
            .frame(maxWidth: .infinity, alignment: .leading)
            .themedCard(cornerRadius: 14)

            CapsLabel("En çok zorlananlar", size: 10)
            if hardest.isEmpty {
                Text("Henüz yanlış yok. Biraz soru çöz, burası dolsun.")
                    .font(.system(size: 12)).foregroundStyle(Theme.text3)
            } else {
                VStack(spacing: 0) {
                    ForEach(hardest, id: \.0) { english, s in
                        HStack {
                            VStack(alignment: .leading, spacing: 1) {
                                Text(english).font(.system(size: 12, weight: .bold)).foregroundStyle(Theme.text)
                                Text(WordList.word(english: english)?.turkish ?? "")
                                    .font(.system(size: 11)).foregroundStyle(Theme.text2).lineLimit(1)
                            }
                            Spacer()
                            Text("✓\(s.correct)").foregroundStyle(Theme.mint)
                            Text("✗\(s.wrong)").foregroundStyle(Theme.coral)
                        }
                        .font(.system(size: 11, weight: .bold, design: .rounded))
                        .padding(.vertical, 5)
                        if english != hardest.last?.0 { Divider().overlay(Theme.hairline) }
                    }
                }
                .padding(.horizontal, 10).padding(.vertical, 4)
                .themedCard(cornerRadius: 12)
            }

            HStack {
                Text("Mac istatistikleri iPhone'dan ayrı tutulur.")
                    .font(.system(size: 10)).foregroundStyle(Theme.text3)
                Spacer()
                if confirmReset {
                    Button("Vazgeç") { confirmReset = false }.buttonStyle(.plain).foregroundStyle(Theme.text2)
                    Button("Evet, sıfırla") {
                        WordStats.reset(); stats = [:]; confirmReset = false; app.refreshDaily()
                    }
                    .buttonStyle(.plain).foregroundStyle(Theme.coral)
                } else {
                    Button("Sıfırla") { confirmReset = true }.buttonStyle(.plain).foregroundStyle(Theme.coral)
                }
            }
            .font(.system(size: 11, weight: .semibold))
        }
        .onAppear { stats = WordStats.all() }
    }

    private func row(_ icon: String, _ color: Color, _ text: String) -> some View {
        HStack(spacing: 6) {
            Image(systemName: icon).foregroundStyle(color).frame(width: 14)
            Text(text).foregroundStyle(Theme.text)
        }
        .font(.system(size: 12, weight: .medium))
    }
}
