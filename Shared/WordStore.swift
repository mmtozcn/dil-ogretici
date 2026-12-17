import Foundation

/// Kelime listeleri. "Genel" liste uygulamayla gelir (istenirse yapıştırılan bir sürümle değiştirilebilir);
/// kullanıcı ayrıca kendi adlı listelerini (ör. "Mesleki İngilizce") oluşturabilir. Hepsi App Group'ta saklanır.
/// Quiz, kilit ekranı ve widget'lar her zaman *seçili* listeden okur. Seçili listede henüz
/// `minimumCount` kelime yoksa, dolana kadar Genel liste kullanılır.
enum WordStore {
    static let minimumCount = 10
    static let generalID = "genel"

    struct ListInfo: Identifiable, Codable, Hashable {
        let id: String
        var name: String
        var isGeneral: Bool { id == WordStore.generalID }
    }

    /// Genel listenin yapıştırılmış sürümü (eski anahtar, geriye uyumlu).
    private static let generalKey = "wordList.custom.v1"
    private static let previousKey = "wordList.previous.v1"
    private static let previousListKey = "wordList.previousList.v2"
    private static let versionKey = "wordList.version.v1"
    private static let listsKey = "wordList.lists.v2"
    private static let activeKey = "wordList.active.v2"
    private static let generalInfo = ListInfo(id: generalID, name: "Genel")

    private struct Cache {
        let version: Int
        let words: [Word]
        let activeWords: [Word]
        let index: [String: Word]
    }

    private static let lock = NSLock()
    private static var cache: Cache?

    // MARK: Okuma

    /// Quiz'in kullandığı kelimeler (seçili liste; yeterince dolu değilse Genel).
    static var current: [Word] { snapshot().words }

    /// Seçili listenin kendi içeriği (yeni oluşturulmuş listede boş olabilir).
    static var activeWords: [Word] { snapshot().activeWords }

    static func word(english: String) -> Word? {
        let snap = snapshot()
        return snap.index[english] ?? snap.index[english.lowercased()]
    }

    /// Genel liste + kullanıcının listeleri (oluşturma sırasıyla).
    static var lists: [ListInfo] { [generalInfo] + userLists }

    static var activeID: String {
        let id = AppGroup.defaults.string(forKey: activeKey) ?? generalID
        return lists.contains { $0.id == id } ? id : generalID
    }

    static var active: ListInfo { lists.first { $0.id == activeID } ?? generalInfo }

    /// Seçili listede quiz için yeterli kelime var mı?
    static var activeIsUsable: Bool { activeWords.count >= minimumCount }

    static func count(of id: String) -> Int {
        if id == generalID { return words(of: id)?.count ?? WordList.builtIn.count }
        return words(of: id)?.count ?? 0
    }

    /// Genel liste yapıştırılmış bir sürümle değiştirildi mi?
    static var isCustom: Bool { activeID == generalID && AppGroup.defaults.data(forKey: generalKey) != nil }

    static var canUndo: Bool {
        AppGroup.defaults.object(forKey: previousKey) != nil
            && (AppGroup.defaults.string(forKey: previousListKey) ?? generalID) == activeID
    }

    // MARK: Liste yönetimi

    static func setActive(_ id: String) {
        guard lists.contains(where: { $0.id == id }), id != activeID else { return }
        AppGroup.defaults.set(id, forKey: activeKey)
        bumpVersion()
    }

    /// Yeni boş liste oluşturur ve seçer. İçerik "Yapıştır" ile eklenir.
    @discardableResult
    static func create(name: String) -> ListInfo {
        let info = ListInfo(id: UUID().uuidString, name: cleanName(name, fallback: "Yeni liste"))
        saveUserLists(userLists + [info])
        AppGroup.defaults.set(info.id, forKey: activeKey)
        bumpVersion()
        return info
    }

    static func rename(_ id: String, to name: String) {
        guard id != generalID else { return }
        var all = userLists
        guard let i = all.firstIndex(where: { $0.id == id }) else { return }
        all[i].name = cleanName(name, fallback: all[i].name)
        saveUserLists(all)
        bumpVersion()
    }

    /// Kullanıcı listesini siler (Genel silinemez). Seçiliyse Genel'e dönülür. İstatistikler silinmez.
    static func delete(_ id: String) {
        guard id != generalID else { return }
        saveUserLists(userLists.filter { $0.id != id })
        AppGroup.defaults.removeObject(forKey: key(for: id))
        if AppGroup.defaults.string(forKey: previousListKey) == id {
            AppGroup.defaults.removeObject(forKey: previousKey)
            AppGroup.defaults.removeObject(forKey: previousListKey)
        }
        if AppGroup.defaults.string(forKey: activeKey) == id {
            AppGroup.defaults.set(generalID, forKey: activeKey)
        }
        bumpVersion()
    }

    // MARK: Seçili listenin içeriği

    /// Seçili listenin içeriğini değiştirir; önceki içerik bir adım geri alma için saklanır.
    static func apply(_ words: [Word]) {
        guard words.count >= minimumCount else { return }
        storePrevious()
        AppGroup.defaults.set(encode(words), forKey: key(for: activeID))
        bumpVersion()
    }

    /// Genel listeyi uygulamayla gelen haline döndürür.
    static func resetToDefault() {
        guard isCustom else { return }
        storePrevious()
        AppGroup.defaults.removeObject(forKey: generalKey)
        bumpVersion()
    }

    static func undo() {
        guard canUndo, let previous = AppGroup.defaults.object(forKey: previousKey) else { return }
        let listKey = key(for: activeID)
        if let data = previous as? Data, !data.isEmpty {
            AppGroup.defaults.set(data, forKey: listKey)
        } else {
            AppGroup.defaults.removeObject(forKey: listKey) // önceki = varsayılan / boş
        }
        AppGroup.defaults.removeObject(forKey: previousKey)
        AppGroup.defaults.removeObject(forKey: previousListKey)
        bumpVersion()
    }

    // MARK: İç işler

    private static var userLists: [ListInfo] {
        guard let data = AppGroup.defaults.data(forKey: listsKey),
              let lists = try? JSONDecoder().decode([ListInfo].self, from: data) else { return [] }
        return lists
    }

    private static func saveUserLists(_ lists: [ListInfo]) {
        AppGroup.defaults.set((try? JSONEncoder().encode(lists)) ?? Data(), forKey: listsKey)
    }

    private static func key(for id: String) -> String {
        id == generalID ? generalKey : "wordList.items.\(id).v2"
    }

    private static func words(of id: String) -> [Word]? {
        guard let data = AppGroup.defaults.data(forKey: key(for: id)) else { return nil }
        return try? JSONDecoder().decode([Word].self, from: data)
    }

    private static func cleanName(_ name: String, fallback: String) -> String {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.isEmpty ? fallback : String(trimmed.prefix(40))
    }

    private static func storePrevious() {
        // Boş Data = "önceki içerik varsayılan (Genel) ya da boştu".
        AppGroup.defaults.set(AppGroup.defaults.data(forKey: key(for: activeID)) ?? Data(), forKey: previousKey)
        AppGroup.defaults.set(activeID, forKey: previousListKey)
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
        if let cache, cache.version == version { lock.unlock(); return cache }
        lock.unlock()

        let id = activeID
        var generalWords = WordList.builtIn
        if let custom = words(of: generalID), custom.count >= minimumCount {
            generalWords = fillTranslations(custom)
        }
        let activeWords = id == generalID ? generalWords : fillTranslations(words(of: id) ?? [])
        let quizWords = activeWords.count >= minimumCount ? activeWords : generalWords

        var index: [String: Word] = [:]
        // Listeden çıkarılmış ama ekranda/geçmişte kalan kelimeler de bulunabilsin.
        for word in WordList.builtIn { index[word.english] = word; index[word.english.lowercased()] = word }
        for word in quizWords { index[word.english] = word; index[word.english.lowercased()] = word }
        let fresh = Cache(version: version, words: quizWords, activeWords: activeWords, index: index)
        lock.lock()
        cache = fresh
        lock.unlock()
        return fresh
    }

    private static let builtInByKey: [String: Word] =
        Dictionary(WordList.builtIn.map { ($0.english.lowercased(), $0) }, uniquingKeysWith: { a, _ in a })

    /// Çevirisi olmayan kelimeye, örnek cümlesi varsayılan listedekiyle aynıysa oradaki çeviriyi koy.
    private static func fillTranslations(_ words: [Word]) -> [Word] {
        words.map { word in
            guard word.exampleTR == nil, let base = builtInByKey[word.english.lowercased()],
                  base.example == word.example else { return word }
            var filled = word
            filled.exampleTR = base.exampleTR
            return filled
        }
    }
}
