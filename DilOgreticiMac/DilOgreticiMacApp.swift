import SwiftUI

/// Mac sürümü: Dock'ta görünmez, menü çubuğunda yaşar. Menü çubuğunda dönen bir kelime,
/// tıklayınca küçük bir panel (kelime + quiz), ara ara da sağ üstte kendiliğinden çıkan bir quiz.
@main
struct DilOgreticiMacApp: App {
    @StateObject private var app = MacAppState.shared

    var body: some Scene {
        MenuBarExtra {
            MenuPanelView()
                .environmentObject(app)
        } label: {
            MenuBarLabel(app: app)
        }
        .menuBarExtraStyle(.window)
    }
}

/// Menü çubuğundaki görünüm: simge + (ayara göre) kelime ve Türkçesi.
struct MenuBarLabel: View {
    @ObservedObject var app: MacAppState

    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: "character.bubble")
            if let text = app.menuBarText {
                Text(text)
            }
        }
    }
}
