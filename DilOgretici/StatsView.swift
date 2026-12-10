import SwiftUI

/// Kelime bazında doğru/yanlış istatistikleri.
struct StatsView: View {
    @State private var stats: [String: WordStat] = [:]
    @State private var confirmReset = false
    @State private var goal = DailyProgress.goal
    @State private var todayCount = DailyProgress.today
    @State private var dayStreak = DailyProgress.dayStreak
    @State private var reminderOn = Reminder.isEnabled
    @State private var reminderTime = StatsView.date(fromMinutes: Reminder.minuteOfDay)

    private var rows: [(word: Word, stat: WordStat)] {
        WordList.all.map { ($0, stats[$0.english] ?? WordStat()) }
            .sorted {
                if $0.stat.wrong != $1.stat.wrong { return $0.stat.wrong > $1.stat.wrong }
                if $0.stat.correct != $1.stat.correct { return $0.stat.correct < $1.stat.correct }
                return $0.word.english < $1.word.english
            }
    }

    private var hardest: [(word: Word, stat: WordStat)] {
        Array(rows.filter { $0.stat.wrong > 0 }.prefix(10))
    }

    private var learnedCount: Int { stats.values.filter { $0.total > 0 && $0.isLearned }.count }
    private var dueCount: Int { stats.values.filter { $0.total > 0 && !$0.isLearned && $0.isDue() }.count }
    private var newCount: Int { WordList.all.filter { (stats[$0.english]?.total ?? 0) == 0 }.count }
    private var waitingCount: Int { WordList.all.count - learnedCount - dueCount - newCount }

    private var totalCorrect: Int { stats.values.reduce(0) { $0 + $1.correct } }
    private var totalAnswered: Int { stats.values.reduce(0) { $0 + $1.total } }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    overviewCard
                }
                .listRowInsets(EdgeInsets())
                .listRowBackground(Color.clear)

                Section(header: SectionHeader("Bugün")) {
                    LabeledContent("Günlük hedef", value: "\(todayCount)/\(goal)" + (todayCount >= goal ? " ✅" : ""))
                    ProgressView(value: Double(min(todayCount, goal)), total: Double(max(goal, 1)))
                        .tint(todayCount >= goal ? Theme.mint : Theme.orange)
                    LabeledContent("Gün serisi", value: dayStreak == 0 ? "—" : "\(dayStreak) gün 🔥")
                }
                .listRowBackground(Theme.card)

                Section {
                    LabeledContent("Öğrenildi", value: "\(learnedCount)")
                    LabeledContent("Tekrar bekliyor", value: "\(dueCount)")
                    LabeledContent("Sırası gelecek", value: "\(max(0, waitingCount))")
                    LabeledContent("Yeni", value: "\(newCount)")
                } header: {
                    SectionHeader("Aralıklı tekrar")
                } footer: {
                    Text("Doğru bildiğin kelime 1, 3, 7, 14 ve 30 gün sonra tekrar sorulur. Yanlış yaptığın kelime hemen geri gelir.")
                }
                .listRowBackground(Theme.card)


                if !hardest.isEmpty {
                    Section {
                        ForEach(hardest, id: \.word.english) { row in
                            WordStatRow(word: row.word, stat: row.stat)
                        }
                    } header: {
                        SectionHeader("En çok zorlandıkların")
                    } footer: {
                        Text("Bu kelimeler quizlerde ve widget'larda daha sık karşına çıkar.")
                    }
                .listRowBackground(Theme.card)
                }

                Section(header: SectionHeader("Bütün kelimeler")) {
                    ForEach(rows, id: \.word.english) { row in
                        WordStatRow(word: row.word, stat: row.stat)
                    }
                }
                .listRowBackground(Theme.card)

                Section {
                    Stepper("Günlük hedef: \(goal) soru", value: $goal, in: DailyProgress.goalRange, step: 5)
                    Toggle("Akşam hatırlatıcısı", isOn: $reminderOn)
                    if reminderOn {
                        DatePicker("Saat", selection: $reminderTime, displayedComponents: .hourAndMinute)
                    }
                } header: {
                    SectionHeader("Ayarlar")
                } footer: {
                    Text("Hedefini tutturduğun gün hatırlatma gelmez.")
                }
                .listRowBackground(Theme.card)

                Section {
                    Button("İstatistikleri sıfırla", role: .destructive) { confirmReset = true }
                }
                .listRowBackground(Theme.card)
            }
            .navigationTitle("İstatistik")
            .themedList()
            .onAppear(perform: reload)
            .onChange(of: goal) { _, value in
                DailyProgress.goal = value
                reload()
                Reminder.reschedule()
            }
            .onChange(of: reminderOn) { _, on in
                Reminder.isEnabled = on
                Task {
                    if on { _ = await Reminder.requestPermission() }
                    Reminder.reschedule()
                }
            }
            .onChange(of: reminderTime) { _, time in
                let c = Calendar.current.dateComponents([.hour, .minute], from: time)
                Reminder.minuteOfDay = (c.hour ?? 20) * 60 + (c.minute ?? 0)
                Reminder.reschedule()
            }
            .refreshable { reload() }
            .confirmationDialog("Bütün kelime istatistikleri silinsin mi?", isPresented: $confirmReset,
                                titleVisibility: .visible) {
                Button("Sıfırla", role: .destructive) {
                    WordStats.reset()
                    reload()
                }
                Button("Vazgeç", role: .cancel) {}
            } message: {
                Text("Bu işlem geri alınamaz.")
            }
        }
    }

    private var accuracy: Double {
        totalAnswered == 0 ? 0 : Double(totalCorrect) / Double(totalAnswered)
    }

    /// Üstte büyük doğruluk halkası ve özet sayılar.
    private var overviewCard: some View {
        HStack(spacing: 20) {
            ZStack {
                ProgressRing(progress: accuracy, color: .white, track: .white.opacity(0.22), lineWidth: 10)
                VStack(spacing: 0) {
                    Text(totalAnswered == 0 ? "—" : "%\(Int((accuracy * 100).rounded()))")
                        .font(.system(size: 26, weight: .heavy, design: .rounded))
                        .foregroundStyle(.white)
                    CapsLabel("Doğruluk", color: .white.opacity(0.75), size: 9)
                }
            }
            .frame(width: 104, height: 104)

            VStack(alignment: .leading, spacing: 10) {
                statLine("Cevaplanan", "\(totalAnswered)", .white)
                statLine("Doğru / Yanlış", "\(totalCorrect) / \(totalAnswered - totalCorrect)", .white)
                statLine("En iyi seri", "\(UserDefaults.standard.integer(forKey: "bestStreak"))", .white)
                statLine("Gün serisi", dayStreak == 0 ? "—" : "\(dayStreak) gün 🔥", .white)
            }
            Spacer(minLength: 0)
        }
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .fill(Theme.hero)
                .shadow(color: Theme.primary.opacity(0.3), radius: 14, y: 8)
        )
    }

    private func statLine(_ title: String, _ value: String, _ color: Color) -> some View {
        VStack(alignment: .leading, spacing: 1) {
            CapsLabel(title, color: .white.opacity(0.7), size: 9)
            Text(value)
                .font(.system(size: 17, weight: .bold, design: .rounded))
                .foregroundStyle(color)
                .monospacedDigit()
        }
    }

    private func reload() {
        stats = WordStats.all()
        todayCount = DailyProgress.today
        dayStreak = DailyProgress.dayStreak
    }

    static func date(fromMinutes minutes: Int) -> Date {
        Calendar.current.date(bySettingHour: minutes / 60, minute: minutes % 60, second: 0, of: Date()) ?? Date()
    }
}

private struct WordStatRow: View {
    let word: Word
    let stat: WordStat

    private static let formatter: RelativeDateTimeFormatter = {
        let f = RelativeDateTimeFormatter()
        f.locale = Locale(identifier: "tr_TR")
        f.unitsStyle = .full
        return f
    }()

    /// Bir sonraki tekrar: "şimdi" ya da "2 gün sonra".
    private var dueText: String {
        guard let due = stat.due, due > Date() else { return "tekrar: şimdi" }
        return "tekrar: " + Self.formatter.localizedString(for: due, relativeTo: Date())
    }

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text(word.english).font(.body.weight(.semibold))
                Text(word.turkish).font(.caption).foregroundStyle(.secondary)
            }
            Spacer()
            if stat.total > 0 {
                Text(dueText)
                    .font(.caption2)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }
            Text("✓ \(stat.correct)").foregroundStyle(Theme.mint).monospacedDigit()
            Text("✗ \(stat.wrong)").foregroundStyle(stat.wrong > 0 ? Theme.coral : Theme.text3).monospacedDigit()
                .frame(minWidth: 36, alignment: .trailing)
        }
        .font(.subheadline)
    }
}
