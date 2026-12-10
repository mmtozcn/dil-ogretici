import AppIntents
import WidgetKit

/// Widget'a dokununca hemen bir sonraki kelimeye geçer.
struct NextWordIntent: AppIntent {
    static var title: LocalizedStringResource = "Sonraki kelime"
    static var description = IntentDescription("Widget'taki kelimeyi değiştirir.")

    static let offsetKey = "wordOffset"
    /// Dokununca uygulama açılmasın, sadece kelime değişsin.
    static var openAppWhenRun: Bool = false
    static var isDiscoverable: Bool = false

    func perform() async throws -> some IntentResult {
        let defaults = UserDefaults.standard
        defaults.set(defaults.integer(forKey: Self.offsetKey) &+ 1, forKey: Self.offsetKey)
        return .result()
    }
}
