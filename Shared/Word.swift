import Foundation

/// Bir kelime ya da kalıp: İngilizcesi, Türkçe anlamı ve gerçek kullanımdan kısa bir örnek cümle.
struct Word: Identifiable, Codable, Hashable {
    var id: String { english }
    let english: String
    let turkish: String
    let example: String
    /// Örnek cümlenin Türkçe çevirisi. Eski kayıtlarda ve 3 bölümlü satırlarda yok (nil).
    var exampleTR: String? = nil
}
