import Foundation

/// Etkin kelime listesi. Kullanıcı kendi listesini yapıştırdıysa o (App Group'ta saklanır),
/// yoksa uygulamayla gelen varsayılan liste. Uygulama ve widget'lar hep buradan okur.
enum WordStore {
    static let minimumCount = 10

    private static let listKey = "wordList.custom.v1"
    private static let previousKey = "wordList.previous.v1"
    private static let versionKey = "wordList.version.v1"

    private struct Cache {
        let version: Int
        let words: [Word]
        let index: [String: Word]
    }

    private static let lock = NSLock()
    private static var cache: Cache?

    static var current: [Word] { snapshot().words }

    static func word(english: String) -> Word? {
        let snap = snapshot()
        return snap.index[english] ?? snap.index[english.lowercased()]
    }

    static var isCustom: Bool { AppGroup.defaults.data(forKey: listKey) != nil }
    static var canUndo: Bool { AppGroup.defaults.object(forKey: previousKey) != nil }

    /// Yeni listeyi kaydeder; önceki liste bir adım geri alma için saklanır.
    static func apply(_ words: [Word]) {
        guard words.count >= minimumCount else { return }
        storePrevious()
        AppGroup.defaults.set(encode(words), forKey: listKey)
        bumpVersion()
    }

    static func resetToDefault() {
        guard isCustom else { return }
        storePrevious()
        AppGroup.defaults.removeObject(forKey: listKey)
        bumpVersion()
    }

    static func undo() {
        guard let previous = AppGroup.defaults.object(forKey: previousKey) else { return }
        if let data = previous as? Data, !data.isEmpty {
            AppGroup.defaults.set(data, forKey: listKey)
        } else {
            AppGroup.defaults.removeObject(forKey: listKey) // önceki = varsayılan liste
        }
        AppGroup.defaults.removeObject(forKey: previousKey)
        bumpVersion()
    }

    // MARK: İç işler

    private static func storePrevious() {
        // Boş Data = "önceki liste varsayılandı".
        AppGroup.defaults.set(AppGroup.defaults.data(forKey: listKey) ?? Data(), forKey: previousKey)
    }

    private static func bumpVersion() {
        AppGroup.defaults.set(AppGroup.defaults.integer(forKey: versionKey) + 1, forKey: versionKey)
    }

    private static func encode(_ words: [Word]) -> Data {
        (try? JSONEncoder().encode(words)) ?? Data()
    }

    private static func snapshot() -> Cache {
        let version = AppGroup.defaults.integer(forKey: versionKey)
        lock.lock()
        defer { lock.unlock() }
        if let cache, cache.version == version { return cache }
        var words = WordList.builtIn
        if let data = AppGroup.defaults.data(forKey: listKey),
           let custom = try? JSONDecoder().decode([Word].self, from: data),
           custom.count >= minimumCount {
            // Çevirisi olmayan kelimeye, örnek cümlesi varsayılan listedekiyle aynıysa oradaki çeviriyi koy.
            let builtInByKey = Dictionary(WordList.builtIn.map { ($0.english.lowercased(), $0) }, uniquingKeysWith: { a, _ in a })
            words = custom.map { word in
                guard word.exampleTR == nil, let base = builtInByKey[word.english.lowercased()],
                      base.example == word.example else { return word }
                var filled = word
                filled.exampleTR = base.exampleTR
                return filled
            }
        }
        var index: [String: Word] = [:]
        // Listeden çıkarılmış ama ekranda/geçmişte kalan kelimeler de bulunabilsin.
        for word in WordList.builtIn { index[word.english] = word; index[word.english.lowercased()] = word }
        for word in words { index[word.english] = word; index[word.english.lowercased()] = word }
        let fresh = Cache(version: version, words: words, index: index)
        cache = fresh
        return fresh
    }
}
