import Foundation

/// Uygulama ile widget'ların ortak kullandığı depolama (App Group).
enum AppGroup {
    static let id = "group.com.mehmet.dilogretici.az9u5c"
    #if os(macOS)
    /// Mac'te imzasız (yerel) çalıştığı için App Group yok; uygulamanın kendi ayarları.
    static let defaults: UserDefaults = .standard
    #else
    static let defaults: UserDefaults = UserDefaults(suiteName: id) ?? .standard
    #endif
}

extension WordList {
    static func word(english: String) -> Word? { WordStore.word(english: english) }
    static let fallback = Word(english: "figure out", turkish: "çözmek, anlamak", example: "We'll figure it out.")
}
