import SwiftUI
import WidgetKit

struct WordWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: "WordWidget", provider: WordProvider()) { entry in
            WordWidgetView(entry: entry)
        }
        .configurationDisplayName("Günün Kelimesi")
        .description("Her bakışta yeni bir İngilizce kalıp ve Türkçesi.")
        .supportedFamilies([.accessoryRectangular, .accessoryInline, .accessoryCircular, .systemSmall])
        // Kenar boşlukları da düğmenin içinde kalsın; yoksa kenara dokunmak uygulamayı açar.
        .contentMarginsDisabled()
    }
}

struct WordWidgetView: View {
    @Environment(\.widgetFamily) private var family
    let entry: WordEntry

    var body: some View {
        content.containerBackground(for: .widget) { Theme.hero }
    }

    @ViewBuilder private var content: some View {
        switch family {
        case .accessoryInline:
            // iOS tek satırlık widget'ta düğmeye izin vermez.
            Text("\(entry.word.english) = \(entry.word.turkish)")
        case .accessoryCircular:
            nextButton {
                ZStack {
                    AccessoryWidgetBackground()
                    Text(entry.word.english)
                        .font(.system(size: 13, weight: .bold, design: .rounded))
                        .multilineTextAlignment(.center)
                        .minimumScaleFactor(0.4)
                        .lineLimit(3)
                        .padding(4)
                }
            }
        case .accessoryRectangular:
            nextButton {
                VStack(alignment: .leading, spacing: 3) {
                    Text(entry.word.english)
                        .font(.system(size: 17, weight: .heavy, design: .rounded))
                        .widgetAccentable()
                        .lineLimit(1)
                        .minimumScaleFactor(0.6)
                    Rectangle()
                        .frame(width: 22, height: 1.5)
                        .opacity(0.5)
                    Text(entry.word.turkish)
                        .font(.system(size: 14, weight: .regular, design: .rounded))
                        .opacity(0.85)
                        .lineLimit(2)
                        .minimumScaleFactor(0.6)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
            }
        default:
            nextButton {
                VStack(alignment: .leading, spacing: 5) {
                    CapsLabel("Dil Öğretici", color: .white.opacity(0.65), size: 9)
                    Spacer(minLength: 0)
                    Text(entry.word.english)
                        .font(.system(size: 25, weight: .heavy, design: .rounded))
                        .heroTextStyle()
                        .lineLimit(2)
                        .minimumScaleFactor(0.5)
                    Text(entry.word.turkish)
                        .font(.system(size: 14, weight: .semibold, design: .rounded))
                        .foregroundStyle(.white.opacity(0.85))
                        .lineLimit(2)
                        .minimumScaleFactor(0.7)
                    Spacer(minLength: 0)
                    if !entry.word.example.isEmpty {
                        // Çeviri sığarsa göster, sığmazsa sadece İngilizce cümle.
                        ViewThatFits(in: .vertical) {
                            exampleBubble(withTranslation: true)
                            exampleBubble(withTranslation: false)
                        }
                    }
                }
                .padding(14)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            }
        }
    }

    private func exampleBubble(withTranslation: Bool) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(entry.word.example)
                .font(.system(size: 10, weight: .medium, design: .rounded))
                .foregroundStyle(.white.opacity(0.9))
                .lineLimit(2)
                .minimumScaleFactor(0.8)
            if withTranslation, let tr = entry.word.exampleTR, !tr.isEmpty {
                Text(tr)
                    .font(.system(size: 9, weight: .regular, design: .rounded))
                    .foregroundStyle(.white.opacity(0.7))
                    .lineLimit(2)
                    .minimumScaleFactor(0.85)
            }
        }
        .fixedSize(horizontal: false, vertical: true)
        .padding(.horizontal, 7)
        .padding(.vertical, 5)
        .background(
            UnevenRoundedRectangle(topLeadingRadius: 9, bottomLeadingRadius: 2,
                                   bottomTrailingRadius: 9, topTrailingRadius: 9, style: .continuous)
                .fill(.white.opacity(0.18))
        )
    }

    /// Bütün widget alanını kaplayan "sonraki kelime" düğmesi.
    private func nextButton<Label: View>(@ViewBuilder _ label: () -> Label) -> some View {
        Button(intent: NextWordIntent()) {
            label()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}
