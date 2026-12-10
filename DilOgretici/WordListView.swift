import SwiftUI
import UIKit
import WidgetKit

/// "Liste" sekmesi: kelime listesini kopyala → bir AI'da düzenlet → geri yapıştır.
struct WordListView: View {
    @State private var words: [Word] = WordList.all
    @State private var isCustom = WordStore.isCustom
    @State private var canUndo = WordStore.canUndo
    @State private var search = ""
    @State private var preview: ListPreview?
    @State private var toast: String?
    @State private var confirmReset = false

    private var filtered: [Word] {
        let q = search.trimmingCharacters(in: .whitespaces)
        guard !q.isEmpty else { return words }
        return words.filter {
            $0.english.localizedCaseInsensitiveContains(q) || $0.turkish.localizedCaseInsensitiveContains(q)
        }
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    LabeledContent("Kelime sayısı", value: "\(words.count)")
                    LabeledContent("Kaynak", value: isCustom ? "Senin listen" : "Varsayılan liste")
                    Button {
                        UIPasteboard.general.string = WordListParser.aiPrompt(for: words)
                        show("İstek ve liste kopyalandı. AI'ya yapıştır, isteğini yaz.")
                    } label: {
                        Label("Listeyi AI için kopyala", systemImage: "doc.on.doc")
                    }
                    Button {
                        UIPasteboard.general.string = WordListParser.format(words)
                        show("Liste kopyalandı.")
                    } label: {
                        Label("Sadece listeyi kopyala", systemImage: "list.bullet.clipboard")
                    }
                    PasteButton(payloadType: String.self) { strings in
                        let text = strings.joined(separator: "\n")
                        DispatchQueue.main.async { makePreview(from: text) }
                    }
                    .labelStyle(.titleAndIcon)
                } header: {
                    SectionHeader("Listeyi düzenle")
                } footer: {
                    Text("1) \"Listeyi AI için kopyala\"ya bas. 2) ChatGPT, Claude gibi bir AI'ya yapıştır, köşeli parantezli yere ne istediğini yaz (\"50 yeni kalıp ekle\" gibi). 3) AI'nın cevabını kopyala ve \"Yapıştır\"a bas. Uygulamadan önce neyin değişeceğini görürsün.")
                }
                .listRowBackground(Theme.card)

                if canUndo || isCustom {
                    Section {
                        if canUndo {
                            Button {
                                WordStore.undo()
                                listChanged("Önceki liste geri getirildi.")
                            } label: {
                                Label("Son değişikliği geri al", systemImage: "arrow.uturn.backward")
                            }
                        }
                        if isCustom {
                            Button(role: .destructive) {
                                confirmReset = true
                            } label: {
                                Label("Varsayılan listeye dön", systemImage: "arrow.counterclockwise")
                            }
                        }
                    }
                .listRowBackground(Theme.card)
                }

                Section(header: SectionHeader(search.isEmpty ? "Kelimeler" : "Arama sonuçları (\(filtered.count))")) {
                    ForEach(filtered, id: \.english) { word in
                        VStack(alignment: .leading, spacing: 2) {
                            Text(word.english)
                                .font(.system(size: 17, weight: .bold, design: .rounded))
                                .foregroundStyle(Theme.primary)
                            Text(word.turkish)
                                .font(.system(size: 15, weight: .medium, design: .rounded))
                                .foregroundStyle(Theme.text)
                            if !word.example.isEmpty {
                                Text("— \(word.example)").font(.caption.italic()).foregroundStyle(Theme.text3)
                                if let tr = word.exampleTR, !tr.isEmpty {
                                    Text(tr).font(.caption2).foregroundStyle(Theme.text3)
                                }
                            }
                        }
                    }
                }
                .listRowBackground(Theme.card)
            }
            .navigationTitle("Liste")
            .themedList()
            .searchable(text: $search, prompt: "Kelime ara")
            .onAppear(perform: reload)
            .sheet(item: $preview) { item in
                ListPreviewView(preview: item) {
                    WordStore.apply(item.result.words)
                    preview = nil
                    listChanged("Yeni liste uygulandı: \(item.result.words.count) kelime.")
                } onCancel: {
                    preview = nil
                }
            }
            .confirmationDialog("Varsayılan listeye dönülsün mü?", isPresented: $confirmReset, titleVisibility: .visible) {
                Button("Varsayılana dön", role: .destructive) {
                    WordStore.resetToDefault()
                    listChanged("Varsayılan listeye dönüldü.")
                }
                Button("Vazgeç", role: .cancel) {}
            } message: {
                Text("Senin listen silinir; istersen \"Son değişikliği geri al\" ile geri getirebilirsin. İstatistiklerin kaybolmaz.")
            }
            .overlay(alignment: .bottom) {
                if let toast {
                    Text(toast)
                        .font(.footnote.weight(.medium))
                        .padding(.horizontal, 14)
                        .padding(.vertical, 10)
                        .background(.thinMaterial, in: Capsule())
                        .padding(.bottom, 12)
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                }
            }
        }
    }

    private func makePreview(from text: String) {
        let result = WordListParser.parse(text)
        let diff = WordListParser.diff(from: words, to: result.words)
        preview = ListPreview(result: result, diff: diff)
    }

    private func reload() {
        words = WordList.all
        isCustom = WordStore.isCustom
        canUndo = WordStore.canUndo
    }

    private func listChanged(_ message: String) {
        reload()
        WidgetCenter.shared.reloadAllTimelines()
        show(message)
    }

    private func show(_ message: String) {
        withAnimation { toast = message }
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
            withAnimation { if toast == message { toast = nil } }
        }
    }
}

struct ListPreview: Identifiable {
    let id = UUID()
    let result: WordListParser.Result
    let diff: WordListParser.Diff
}

/// Yapıştırılan listenin uygulanmadan önceki özeti.
private struct ListPreviewView: View {
    let preview: ListPreview
    let onApply: () -> Void
    let onCancel: () -> Void

    private var canApply: Bool { preview.result.words.count >= WordStore.minimumCount }
    /// Örnek cümlesi olup çevirisi olmayan satırlar (hata değil, sadece bilgi).
    private var missingTranslations: Int {
        preview.result.words.filter { !$0.example.isEmpty && ($0.exampleTR ?? "").isEmpty }.count
    }
    private var hasChanges: Bool {
        !preview.diff.added.isEmpty || !preview.diff.removed.isEmpty || !preview.diff.changed.isEmpty
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    LabeledContent("Yeni listedeki kelime", value: "\(preview.result.words.count)")
                    LabeledContent("Eklenecek", value: "\(preview.diff.added.count)")
                    LabeledContent("Çıkarılacak", value: "\(preview.diff.removed.count)")
                    LabeledContent("Değişecek", value: "\(preview.diff.changed.count)")
                    LabeledContent("Aynı kalan", value: "\(preview.diff.unchanged)")
                    if !preview.result.duplicates.isEmpty {
                        LabeledContent("Tekrar eden (birleştirildi)", value: "\(preview.result.duplicates.count)")
                    }
                    if !preview.result.errors.isEmpty {
                        LabeledContent("Okunamayan satır", value: "\(preview.result.errors.count)")
                            .foregroundStyle(.orange)
                    }
                    if missingTranslations > 0 {
                        LabeledContent("Cümle çevirisi olmayan", value: "\(missingTranslations)")
                            .foregroundStyle(Theme.text2)
                    }
                } footer: {
                    if !canApply {
                        Text("Uygulamak için en az \(WordStore.minimumCount) geçerli satır gerekli. Kopyaladığın metnin `ingilizce | türkçe | örnek cümle` biçiminde olduğundan emin ol.")
                            .foregroundStyle(.red)
                    } else if preview.diff.removed.count > 0 {
                        Text("Çıkarılan kelimelerin istatistikleri silinmez; tekrar eklersen kaldığın yerden devam eder.")
                    }
                }
                .listRowBackground(Theme.card)

                if !preview.result.errors.isEmpty {
                    Section(header: SectionHeader("Okunamayan satırlar")) {
                        ForEach(preview.result.errors, id: \.line) { error in
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Satır \(error.line): \(error.reason)").font(.caption.weight(.semibold))
                                Text(error.text).font(.caption.monospaced()).foregroundStyle(.secondary).lineLimit(2)
                            }
                        }
                    }
                .listRowBackground(Theme.card)
                }
                if !preview.diff.added.isEmpty {
                    Section(header: SectionHeader("Eklenecek")) {
                        ForEach(preview.diff.added, id: \.english) { word in
                            Text("\(word.english) — \(word.turkish)").foregroundStyle(.green)
                        }
                    }
                .listRowBackground(Theme.card)
                }
                if !preview.diff.changed.isEmpty {
                    Section(header: SectionHeader("Değişecek")) {
                        ForEach(preview.diff.changed, id: \.new.english) { change in
                            VStack(alignment: .leading, spacing: 2) {
                                Text(change.new.english).font(.body.weight(.semibold))
                                if change.old.turkish != change.new.turkish {
                                    Text("\(change.old.turkish) → \(change.new.turkish)").font(.caption)
                                }
                                if change.old.example != change.new.example {
                                    Text("Örnek cümle değişti").font(.caption).foregroundStyle(.secondary)
                                } else if change.old.exampleTR != change.new.exampleTR {
                                    Text(change.old.exampleTR == nil ? "Cümle çevirisi eklendi" : "Cümle çevirisi değişti")
                                        .font(.caption).foregroundStyle(.secondary)
                                }
                            }
                        }
                    }
                .listRowBackground(Theme.card)
                }
                if !preview.diff.removed.isEmpty {
                    Section(header: SectionHeader("Çıkarılacak")) {
                        ForEach(preview.diff.removed, id: \.english) { word in
                            Text("\(word.english) — \(word.turkish)").foregroundStyle(.red)
                        }
                    }
                .listRowBackground(Theme.card)
                }
            }
            .navigationTitle("Önizleme")
            .themedList()
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Vazgeç", action: onCancel) }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Uygula", action: onApply).disabled(!canApply || !hasChanges)
                }
            }
        }
    }
}
