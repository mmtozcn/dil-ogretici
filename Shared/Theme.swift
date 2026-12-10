import SwiftUI
#if canImport(UIKit)
import UIKit
typealias PlatformColor = UIColor
#else
import AppKit
typealias PlatformColor = NSColor
#endif

/// Uygulamanın görsel kimliği: canlı indigo/mor ana renk, sıcak turuncu vurgu (seri ve hedef),
/// doğru = yeşil, yanlış = mercan. Açık ve koyu modu birlikte destekler.
enum Theme {
    // Ana renkler
    static let primary = Color(hex: 0x5B5BF7)
    static let violet = Color(hex: 0x8B5CF6)
    static let orange = Color(hex: 0xFF9F43)
    static let mint = Color(hex: 0x22C55E)
    static let coral = Color(hex: 0xF43F5E)

    // Zemin ve kartlar (açık / koyu)
    static let background = Color(light: 0xF6F7FB, dark: 0x0F1020)
    static let card = Color(light: 0xFFFFFF, dark: 0x1B1C30)
    static let cardSoft = Color(light: 0xEEF0FA, dark: 0x24263D)
    static let hairline = Color.dynamic(light: PlatformColor.black.withAlphaComponent(0.06),
                                        dark: PlatformColor.white.withAlphaComponent(0.08))
    static let shadow = Color.dynamic(light: PlatformColor(red: 0.2, green: 0.2, blue: 0.45, alpha: 0.10),
                                      dark: PlatformColor.clear)

    // Yazı
    static let text = Color(light: 0x14152B, dark: 0xFFFFFF)
    static let text2 = Color.dynamic(light: PlatformColor(red: 0.08, green: 0.08, blue: 0.17, alpha: 0.60),
                                     dark: PlatformColor.white.withAlphaComponent(0.62))
    static let text3 = Color.dynamic(light: PlatformColor(red: 0.08, green: 0.08, blue: 0.17, alpha: 0.40),
                                     dark: PlatformColor.white.withAlphaComponent(0.40))

    /// Soru kartı ve widget zemini: indigo → mor.
    static let hero = LinearGradient(colors: [primary, violet], startPoint: .topLeading, endPoint: .bottomTrailing)

    private static let turkish = Locale(identifier: "tr_TR")
    /// Türkçe kurallarıyla büyük harf ("İngilizcesi" → "İNGİLİZCESİ").
    static func caps(_ text: String) -> String { text.uppercased(with: turkish) }
}

extension Color {
    init(hex: UInt32, opacity: Double = 1) {
        self.init(.sRGB,
                  red: Double((hex >> 16) & 0xFF) / 255,
                  green: Double((hex >> 8) & 0xFF) / 255,
                  blue: Double(hex & 0xFF) / 255,
                  opacity: opacity)
    }

    /// Açık ve koyu modda farklı renk.
    init(light: UInt32, dark: UInt32) {
        func make(_ hex: UInt32) -> PlatformColor {
            PlatformColor(red: CGFloat((hex >> 16) & 0xFF) / 255,
                          green: CGFloat((hex >> 8) & 0xFF) / 255,
                          blue: CGFloat(hex & 0xFF) / 255,
                          alpha: 1)
        }
        self = Color.dynamic(light: make(light), dark: make(dark))
    }

    /// iOS'ta UIColor, Mac'te NSColor ile görünüme göre değişen renk.
    static func dynamic(light: PlatformColor, dark: PlatformColor) -> Color {
        #if canImport(UIKit)
        return Color(uiColor: UIColor { $0.userInterfaceStyle == .dark ? dark : light })
        #else
        return Color(nsColor: NSColor(name: nil) { appearance in
            appearance.bestMatch(from: [.darkAqua, .aqua]) == .darkAqua ? dark : light
        })
        #endif
    }
}

/// Küçük, aralıklı, büyük harfli etiket ("BU NE DEMEK?").
struct CapsLabel: View {
    let text: String
    var color: Color
    var size: CGFloat

    init(_ text: String, color: Color = Theme.primary, size: CGFloat = 12) {
        self.text = text
        self.color = color
        self.size = size
    }

    var body: some View {
        Text(Theme.caps(text))
            .font(.system(size: size, weight: .bold, design: .rounded))
            .tracking(size * 0.1)
            .foregroundStyle(color)
    }
}

extension View {
    /// Renkli zemin üstünde beyaz, hafif gölgeli büyük yazı.
    func heroTextStyle() -> some View {
        foregroundStyle(.white)
            .shadow(color: .black.opacity(0.18), radius: 6, x: 0, y: 2)
    }

    /// Kart: beyaz (açık) / koyu lacivert (koyu), yumuşak gölge ya da ince kenar.
    func themedCard(cornerRadius: CGFloat = 20, fill: Color = Theme.card) -> some View {
        background(
            RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                .fill(fill)
                .overlay(
                    RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                        .strokeBorder(Theme.hairline, lineWidth: 1)
                )
                .shadow(color: Theme.shadow, radius: 12, y: 4)
        )
    }
}

/// Dairesel ilerleme halkası.
struct ProgressRing: View {
    let progress: Double
    var color: Color = Theme.orange
    var track: Color = Theme.hairline
    var lineWidth: CGFloat = 5

    var body: some View {
        ZStack {
            Circle().stroke(track, lineWidth: lineWidth)
            Circle()
                .trim(from: 0, to: max(0.001, min(progress, 1)))
                .stroke(color, style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
                .rotationEffect(.degrees(-90))
        }
    }
}
