import SwiftUI
import AppKit

/// Kelime listesi: AI için kopyala → AI'da düzenlet → panodan yapıştır (önizlemeli).
struct ListPane: View {
    @State private var toast: String?
    @State private var preview: Preview?
    @State private var confirmReset = false
    @State private var refresh = 0
    @State private var newName: String?
    @State private var renameText: String?
    @State private var confirmDelete = false

    struct Preview {
        let result: WordListParser.Result
        let diff: WordListParser.Diff
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            let _ = refresh
            listSwitcher
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("\(WordStore.activeWords.count) kelime")
                        .font(.system(size: 16, weight: .heavy, design: .rounded)).foregroundStyle(Theme.text)
                    Text(statusText)
                        .font(.system(size: 11)).foregroundStyle(WordStore.activeIsUsable ? Theme.text2 : Theme.orange)
                        .fixedSize(horizontal: false, vertical: true)
                }
                Spacer()
            }

            if let preview { previewCard(preview) } else { actions }

            if let toast {
                Text(toast).font(.system(size: 11, weight: .semibold)).foregroundStyle(Theme.mint)
            }
        }
    }

    private var statusText: String {
        let active = WordStore.active
        if !WordStore.activeIsUsable {
            return WordStore.activeWords.isEmpty
                ? "Liste boş: AI ile doldurana kadar Genel listeden sorulur"
                : "En az \(WordStore.minimumCount) kelime olana kadar Genel listeden sorulur"
        }
        if active.isGeneral { return WordStore.isCustom ? "Genel liste (senin düzenlemen)" : "Genel liste (hazır)" }
        return "\(active.name) listesi kullanılıyor"
    }

    /// Liste seçimi + yeni / yeniden adlandır / sil.
    private var listSwitcher: some View {
        VStack(alignment: .leading, spacing: 6) {
            CapsLabel("Listeler", size: 10)
            FlowRow(spacing: 6) {
                ForEach(WordStore.lists) { list in
                    let selected = list.id == WordStore.activeID
                    Button {
                        WordStore.setActive(list.id)
                        newName = nil; renameText = nil; confirmDelete = false
                        done("\(list.name) seçildi")
                    } label: {
                        Text("\(list.name) · \(WordStore.count(of: list.id))")
                            .font(.system(size: 11, weight: .semibold))
                            .padding(.horizontal, 9).padding(.vertical, 4)
                            .background(selected ? Theme.primary : Theme.primary.opacity(0.12), in: Capsule())
                            .foregroundStyle(selected ? Color.white : Theme.primary)
                    }
                    .buttonStyle(.plain)
                }
                Button { newName = ""; renameText = nil; confirmDelete = false } label: {
                    Label("Yeni", systemImage: "plus")
                        .font(.system(size: 11, weight: .semibold))
                        .padding(.horizontal, 9).padding(.vertical, 4)
                        .overlay(Capsule().stroke(Theme.primary.opacity(0.5)))
                        .foregroundStyle(Theme.primary)
                }
                .buttonStyle(.plain)
            }
            if let name = newName {
                HStack(spacing: 6) {
                    TextField("Liste adı (ör. Mesleki İngilizce)", text: Binding(get: { name }, set: { newName = $0 }))
                        .textFieldStyle(.roundedBorder).font(.system(size: 12))
                        .onSubmit(createList)
                    Button("Oluştur", action: createList)
                    Button("Vazgeç") { newName = nil }
                }
                .font(.system(size: 11, weight: .semibold))
            } else if let text = renameText {
                HStack(spacing: 6) {
                    TextField("Liste adı", text: Binding(get: { text }, set: { renameText = $0 }))
                        .textFieldStyle(.roundedBorder).font(.system(size: 12))
                        .onSubmit(renameList)
                    Button("Kaydet", action: renameList)
                    Button("Vazgeç") { renameText = nil }
                }
                .font(.system(size: 11, weight: .semibold))
            } else if !WordStore.active.isGeneral {
                HStack(spacing: 12) {
                    Button("Adını değiştir") { renameText = WordStore.active.name; confirmDelete = false }
                    if confirmDelete {
                        Button("Evet, listeyi sil") {
                            WordStore.delete(WordStore.activeID); confirmDelete = false; done("Liste silindi")
                        }
                        .foregroundStyle(Theme.coral)
                        Button("Vazgeç") { confirmDelete = false }
                    } else {
                        Button("Listeyi sil") { confirmDelete = true }
                    }
                }
                .buttonStyle(.plain)
                .font(.system(size: 11, weight: .semibold))
                .foregroundStyle(Theme.primary)
            }
        }
    }

    private func createList() {
        let info = WordStore.create(name: newName ?? "")
        newName = nil
        done("\(info.name) oluşturuldu. AI için kopyala ile doldur")
    }

    private func renameList() {
        WordStore.rename(WordStore.activeID, to: renameText ?? "")
        renameText = nil
        done("Liste adı değişti")
    }

    private var actions: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("1. Listeyi kopyala ve bir AI'ya yapıştır (“şunları ekle, bunları çıkar” de).\n2. AI'ın cevabını kopyala, buraya yapıştır.")
                .font(.system(size: 11)).foregroundStyle(Theme.text2)
                .fixedSize(horizontal: false, vertical: true)
            HStack(spacing: 6) {
                let words = WordStore.activeWords
                Button {
                    if words.isEmpty {
                        copy(WordListParser.aiPromptNew(listName: WordStore.active.name), "İstek kopyalandı, AI'ya yapıştır")
                    } else {
                        copy(WordListParser.aiPrompt(for: words), "AI isteğiyle birlikte kopyalandı")
                    }
                } label: {
                    Label("AI için kopyala", systemImage: "sparkles")
                }
                if !words.isEmpty {
                    Button { copy(WordListParser.format(words), "Liste kopyalandı") } label: {
                        Label("Sadece liste", systemImage: "doc.on.doc")
                    }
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
                        Button("Evet, Genel'i hazır hale döndür") { WordStore.resetToDefault(); confirmReset = false; done("Hazır listeye dönüldü") }
                            .foregroundStyle(Theme.coral)
                        Button("Vazgeç") { confirmReset = false }
                    } else {
                        Button("Genel'i hazır hale döndür") { confirmReset = true }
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
                    done("\(WordStore.active.name) güncellendi (\(WordStore.activeWords.count) kelime)")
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
        preview = Preview(result: result, diff: WordListParser.diff(from: WordStore.activeWords, to: result.words))
        toast = nil
    }

    private func done(_ message: String) {
        toast = message
        refresh += 1
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) { if toast == message { toast = nil } }
    }
}

/// Satıra sığmayan düğmeleri alt satıra geçiren basit akış düzeni.
private struct FlowRow: Layout {
    var spacing: CGFloat = 6

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let width = proposal.width ?? .infinity
        var x: CGFloat = 0, y: CGFloat = 0, rowHeight: CGFloat = 0, maxX: CGFloat = 0
        for view in subviews {
            let size = view.sizeThatFits(.unspecified)
            if x > 0, x + size.width > width { x = 0; y += rowHeight + spacing; rowHeight = 0 }
            x += size.width + spacing
            maxX = max(maxX, x - spacing)
            rowHeight = max(rowHeight, size.height)
        }
        return CGSize(width: proposal.width ?? maxX, height: y + rowHeight)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        var x = bounds.minX, y = bounds.minY, rowHeight: CGFloat = 0
        for view in subviews {
            let size = view.sizeThatFits(.unspecified)
            if x > bounds.minX, x + size.width > bounds.maxX { x = bounds.minX; y += rowHeight + spacing; rowHeight = 0 }
            view.place(at: CGPoint(x: x, y: y), proposal: ProposedViewSize(size))
            x += size.width + spacing
            rowHeight = max(rowHeight, size.height)
        }
    }
}
