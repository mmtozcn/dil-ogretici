import SwiftUI
import WidgetKit

@main
struct DilOgreticiApp: App {
    @Environment(\.scenePhase) private var scenePhase

    var body: some Scene {
        WindowGroup {
            TabView {
                QuizView()
                    .tabItem { Label("Quiz", systemImage: "bolt.fill") }
                WordListView()
                    .tabItem { Label("Liste", systemImage: "list.bullet.rectangle") }
                StatsView()
                    .tabItem { Label("İstatistik", systemImage: "chart.bar.fill") }
            }
            .tint(Theme.primary)
            .task {
                // Hatırlatıcı varsayılan olarak açık: ilk açılışta bildirim izni istenir.
                if Reminder.isEnabled { _ = await Reminder.requestPermission() }
                Reminder.reschedule()
            }
        }
        .onChange(of: scenePhase) { _, phase in
            // Uygulamadan çıkınca widget'lar yeni bir kelime listesi alsın.
            if phase == .background {
                Reminder.reschedule()
                WidgetCenter.shared.reloadAllTimelines()
            }
        }
    }
}
