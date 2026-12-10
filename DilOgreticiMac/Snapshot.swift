import SwiftUI
import AppKit

/// Geliştirme için: `--snapshot <klasör>` ile panelin ve açılır quiz'in görüntülerini PNG olarak kaydeder.
@MainActor
enum Snapshot {
    static func runIfRequested() {
        let args = CommandLine.arguments
        guard let i = args.firstIndex(of: "--snapshot"), i + 1 < args.count else { return }
        let dir = URL(fileURLWithPath: args[i + 1])
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            for scheme in [ColorScheme.light, .dark] {
                let suffix = scheme == .dark ? "dark" : "light"
                let quiz = MacQuiz()
                save(PopupView(quiz: quiz, onClose: {}, onHover: { _ in }), scheme, dir.appendingPathComponent("popup-\(suffix).png"))
                quiz.previewSelect(1 - quiz.question.correctOption)
                save(PopupView(quiz: quiz, onClose: {}, onHover: { _ in }), scheme, dir.appendingPathComponent("popup-answered-\(suffix).png"))
                save(MenuPanelView().environmentObject(MacAppState.shared), scheme, dir.appendingPathComponent("panel-\(suffix).png"))
            }
            NSApp.terminate(nil)
        }
    }

    private static func save<V: View>(_ view: V, _ scheme: ColorScheme, _ url: URL) {
        let appearance = NSAppearance(named: scheme == .dark ? .darkAqua : .aqua)
        appearance?.performAsCurrentDrawingAppearance {
            let renderer = ImageRenderer(content: view.environment(\.colorScheme, scheme))
            renderer.scale = 2
            guard let image = renderer.nsImage, let tiff = image.tiffRepresentation,
                  let rep = NSBitmapImageRep(data: tiff),
                  let png = rep.representation(using: .png, properties: [:]) else { return }
            try? png.write(to: url)
        }
    }
}
