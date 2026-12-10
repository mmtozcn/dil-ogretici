import SwiftUI
import AppKit

/// Kelime listesi: AI için kopyala → AI'da düzenlet → panodan yapıştır (önizlemeli).
struct ListPane: View {
    @State private var toast: String?
    @State private var preview: Preview?
    @State private var confirmReset = false
    @State private var refresh = 0

    struct Preview {
        let result: WordListParser.Result
        let diff: WordListParser.Diff
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            let _ = refresh
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("\(WordList.all.count) kelime")
                        .font(.system(size: 16, weight: .heavy, design: .rounded)).foregroundStyle(Theme.text)
                    Text(WordStore.isCustom ? "Kendi listen kullanılıyor" : "Hazır liste kullanılıyor")
                        .font(.system(size: 11)).foregroundStyle(Theme.text2)
                }
                Spacer()
            }

            if let preview { previewCard(preview) } else { actions }

            if let toast {
                Text(toast).font(.system(size: 11, weight: .semibold)).foregroundStyle(Theme.mint)
            }
        }
    }

    private var actions: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("1. Listeyi kopyala ve bir AI'ya yapıştır (“şunları ekle, bunları çıkar” de).\n2. AI'ın cevabını kopyala, buraya yapıştır.")
                .font(.system(size: 11)).foregroundStyle(Theme.text2)
                .fixedSize(horizontal: false, vertical: true)
            HStack(spacing: 6) {
                Button { copy(WordListParser.aiPrompt(for: WordList.all), "AI isteğiyle birlikte kopyalandı") } label: {
                    Label("AI için kopyala", systemImage: "sparkles")
                }
                Button { copy(WordListParser.format(WordList.all), "Liste kopyalandı") } label: {
                    Label("Sadece liste", systemImage: "doc.on.doc")
                }
            }
            .buttonStyle(SoftButtonStyle())
            Button(action: pasteFromClipboard) {
                Label("Panodan yapıştır", systemImage: "doc.on.clipboard.fill")
            }
            .buttonStyle(PillButtonStyle())
            HStack(spacing: 12) {
                if WordStore.canUndo {
                    Button("Geri al") { WordStore.undo(); done("Önceki liste geri geldi") }
                }
                if WordStore.isCustom {
                    if confirmReset {
                        Button("Evet, hazır listeye dön") { WordStore.resetToDefault(); confirmReset = false; done("Hazır listeye dönüldü") }
                            .foregroundStyle(Theme.coral)
                        Button("Vazgeç") { confirmReset = false }
                    } else {
                        Button("Hazır listeye dön") { confirmReset = true }
                    }
                }
            }
            .buttonStyle(.plain)
            .font(.system(size: 11, weight: .semibold))
            .foregroundStyle(Theme.primary)
        }
    }

    private func previewCard(_ p: Preview) -> some View {
        let canApply = p.result.words.count >= WordStore.minimumCount
        let missingTR = p.result.words.filter { ($0.exampleTR ?? "").isEmpty }.count
        return VStack(alignment: .leading, spacing: 6) {
            CapsLabel("Önizleme", size: 10)
            Text("\(p.result.words.count) geçerli satır")
                .font(.system(size: 14, weight: .bold)).foregroundStyle(Theme.text)
            HStack(spacing: 10) {
                stat("+\(p.diff.added.count)", "yeni", Theme.mint)
                stat("~\(p.diff.changed.count)", "değişen", Theme.orange)
                stat("−\(p.diff.removed.count)", "çıkan", Theme.coral)
                stat("\(p.diff.unchanged)", "aynı", Theme.text3)
            }
            if !p.diff.added.isEmpty {
                Text("Yeni: " + p.diff.added.prefix(8).map(\.english).joined(separator: ", ") + (p.diff.added.count > 8 ? "…" : ""))
                    .font(.system(size: 11)).foregroundStyle(Theme.text2).lineLimit(3)
            }
            if !p.result.errors.isEmpty {
                Text("\(p.result.errors.count) satır atlandı. İlki: satır \(p.result.errors[0].line) – \(p.result.errors[0].reason)")
                    .font(.system(size: 11)).foregroundStyle(Theme.orange).lineLimit(3)
            }
            if missingTR > 0 {
                Text("\(missingTR) kelimenin örnek cümlesinde Türkçe çeviri yok.")
                    .font(.system(size: 11)).foregroundStyle(Theme.text3)
            }
            if !canApply {
                Text("Uygulamak için en az \(WordStore.minimumCount) geçerli satır gerekli (ingilizce | türkçe | örnek cümle).")
                    .font(.system(size: 11)).foregroundStyle(Theme.coral)
                    .fixedSize(horizontal: false, vertical: true)
            }
            HStack(spacing: 8) {
                Button("Vazgeç") { preview = nil }.buttonStyle(SoftButtonStyle(tint: Theme.text2))
                Button("Uygula") {
                    WordStore.apply(p.result.words)
                    preview = nil
                    done("Yeni liste uygulandı (\(WordList.all.count) kelime)")
                }
                .buttonStyle(SoftButtonStyle(tint: Theme.mint))
                .disabled(!canApply)
                .opacity(canApply ? 1 : 0.4)
            }
        }
        .padding(10)
        .themedCard(cornerRadius: 12)
    }

    private func stat(_ value: String, _ label: String, _ color: Color) -> some View {
        VStack(spacing: 0) {
            Text(value).font(.system(size: 13, weight: .heavy, design: .rounded)).foregroundStyle(color)
            Text(label).font(.system(size: 9)).foregroundStyle(Theme.text3)
        }
    }

    private func copy(_ text: String, _ message: String) {
        NSPasteboard.general.clearContents()
        NSPasteboard.general.setString(text, forType: .string)
        done(message)
    }

    private func pasteFromClipboard() {
        guard let text = NSPasteboard.general.string(forType: .string), !text.isEmpty else {
            toast = "Panoda metin yok"; return
        }
        let result = WordListParser.parse(text)
        preview = Preview(result: result, diff: WordListParser.diff(from: WordList.all, to: result.words))
        toast = nil
    }

    private func done(_ message: String) {
        toast = message
        refresh += 1
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) { if toast == message { toast = nil } }
    }
}
