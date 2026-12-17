import SwiftUI

struct SettingsPane: View {
    @EnvironmentObject var app: MacAppState

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            section("Sorular") {
                Picker("Soru türü", selection: $app.quizMode) {
                    ForEach(QuizMode.allCases) { Text($0.title).tag($0) }
                }
                Picker("Seviye", selection: $app.quizLevel) {
                    ForEach(QuizLevel.allCases) { Text($0.title).tag($0) }
                }
                Text("Quiz, açılır pencere ve menü çubuğundaki kelime bu tür ve seviyeden gelir.")
                    .font(.system(size: 10)).foregroundStyle(Theme.text3)
            }
            section("Menü çubuğu") {
                Picker("Göster", selection: $app.menuBarMode) {
                    ForEach(MacAppState.MenuBarMode.allCases) { Text($0.title).tag($0) }
                }
                Picker("Kelime değişsin", selection: $app.rotateMinutes) {
                    ForEach(MacAppState.rotateOptions, id: \.self) { Text("\($0) dakikada bir").tag($0) }
                }
            }
            section("Kendiliğinden çıkan quiz") {
                Picker("Sıklık", selection: $app.popupMinutes) {
                    ForEach(MacAppState.popupOptions, id: \.self) { m in
                        Text(m == 0 ? "Kapalı" : "\(m) dakikada bir").tag(m)
                    }
                }
                Toggle("Rahatsız etme", isOn: $app.doNotDisturb)
                HStack {
                    Text(nextText).font(.system(size: 11)).foregroundStyle(Theme.text3)
                    Spacer()
                    Button("Şimdi göster") { PopupController.shared.show() }
                        .buttonStyle(.plain).foregroundStyle(Theme.primary)
                        .font(.system(size: 11, weight: .semibold))
                }
                Text("Ekran kilitliyken, uzun süre başında değilken ya da tam ekran (oyun, video, sunum) varken çıkmaz.")
                    .font(.system(size: 10)).foregroundStyle(Theme.text3)
                    .fixedSize(horizontal: false, vertical: true)
            }
            section("Genel") {
                Stepper("Günlük hedef: \(app.dailyGoal) soru",
                        value: Binding(get: { app.dailyGoal }, set: { app.setDailyGoal($0) }),
                        in: DailyProgress.goalRange, step: 5)
                Toggle("Mac açılınca başlat", isOn: Binding(get: { app.launchAtLogin }, set: { app.setLaunchAtLogin($0) }))
                if let err = app.launchAtLoginError {
                    Text(err).font(.system(size: 10)).foregroundStyle(Theme.orange)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        }
        .font(.system(size: 12))
    }

    private var nextText: String {
        guard let next = app.nextPopupAt else { return app.doNotDisturb ? "Rahatsız etme açık" : "Kapalı" }
        let f = DateFormatter(); f.dateFormat = "HH:mm"
        return "Sıradaki: \(f.string(from: next))"
    }

    private func section<Content: View>(_ title: String, @ViewBuilder _ content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            CapsLabel(title, size: 10)
            VStack(alignment: .leading, spacing: 8, content: content)
                .padding(10)
                .frame(maxWidth: .infinity, alignment: .leading)
                .themedCard(cornerRadius: 12)
        }
    }
}
