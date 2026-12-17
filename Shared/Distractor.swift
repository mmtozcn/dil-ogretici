import Foundation

/// Quiz'deki yanlış şıkkı seçer. Rastgele değil, doğru cevaba en çok benzeyenlerden biri gelir:
/// aynı biçim (soru/düz cümle), benzer uzunluk, ortak kelimeler, aynı fiil eki (-dun mu / -din mi),
/// aynı başlangıç (Did you … / Can you …) ve listede aynı konu bölümü. Böylece "Did you sleep well?"
/// için "hiç dert etme" yerine "Kapıyı kilitledin mi?" gibi bir şık gelir.
/// Doğru cevapla aynı anlama gelen öğeler (eş anlamlılar) asla yanlış şık olmaz.
/// TV uygulamasında aynı kural: DilOgreticiTV/src/.../Words.java
enum Distractor {
    /// En benzer bu kadar aday arasından rastgele seçilir (hep aynı çift gelip ezberlenmesin).
    static let topCount = 3

    static func pick(for word: Word, reversed: Bool, in list: [Word]) -> Word? {
        let all = items(for: list)
        let targetIndex = list.firstIndex { $0.english == word.english } ?? -1
        let target = targetIndex >= 0 ? all[targetIndex] : Item(word, index: -1)
        let kind = target.kind
        var sameKind: [Item] = []
        var others: [Item] = []
        for item in all where item.index != targetIndex && item.word.english != word.english {
            if tooClose(target, item) { continue }
            if item.kind == kind { sameKind.append(item) } else { others.append(item) }
        }
        let pool = sameKind.isEmpty ? others : sameKind
        let ranked = pool.map { (item: $0, score: score(target, $0, reversed: reversed)) }
            .sorted { $0.score > $1.score }
        return ranked.prefix(topCount).randomElement()?.item.word
    }

    /// Hazırlanmış öğeler, liste değişene kadar saklanır (widget'ta her soruda yeniden hesaplanmasın).
    private static var cache: (list: [Word], items: [Item])?
    private static let lock = NSLock()

    private static func items(for list: [Word]) -> [Item] {
        lock.lock(); defer { lock.unlock() }
        if let cache, cache.list == list { return cache.items }
        let items = list.enumerated().map { Item($0.element, index: $0.offset) }
        cache = (list, items)
        return items
    }

    // MARK: - Puan

    static func score(_ t: Item, _ c: Item, reversed: Bool) -> Double {
        let shownT = reversed ? t.en : t.tr, shownC = reversed ? c.en : c.tr
        let otherT = reversed ? t.tr : t.en, otherC = reversed ? c.tr : c.en
        var s = 0.0
        s += t.isQuestion == c.isQuestion ? 3 : -3
        s -= 0.6 * Double(abs(shownT.count - shownC.count))
        s += 1.5 * Double(Set(shownT).intersection(shownC).count)
        s += 1.0 * Double(Set(otherT).intersection(otherC).count)
        s += 0.5 * Double(min(4, commonSuffix(t.trVerb, c.trVerb)))
        if let a = t.en.first, a == c.en.first { s += 1.5 }
        if t.en.count > 1, c.en.count > 1, t.en[1] == c.en[1] { s += 0.5 }
        let distance = abs(t.index - c.index)
        s += distance <= 10 ? 2.5 : (distance <= 30 ? 1 : 0)
        s += 3 * jaccard(reversed ? t.enGrams : t.trGrams, reversed ? c.enGrams : c.trGrams)
        return s
    }

    /// İkisi de doğru sayılabilecek kadar yakınsa (eş anlamlı) yanlış şık olamaz.
    static func tooClose(_ t: Item, _ c: Item) -> Bool {
        if !t.senses.isDisjoint(with: c.senses) { return true }
        let a = t.tr.joined(separator: " "), b = c.tr.joined(separator: " ")
        if a == b || a.contains(b) || b.contains(a) { return true }
        if jaccard(t.trGrams, c.trGrams) > 0.55 { return true }
        if t.en == c.en { return true }
        if let g = synonymGroup[t.key], g == synonymGroup[c.key] { return true }
        if t.kind != .sentence {
            // Kısa öğelerde ortak bir Türkçe kelime çoğu zaman aynı anlam demek (takılmak / takılmak, oyalanmak).
            if !t.trLong.isDisjoint(with: c.trLong) { return true }
            let x = " " + t.en.joined(separator: " ") + " ", y = " " + c.en.joined(separator: " ") + " "
            if x.contains(y) || y.contains(x) { return true }   // hang out / hang out later
            if t.en.count > 1, c.en.count > 1, t.en.first == c.en.first, t.en.last == c.en.last { return true } // figure out / figure it out
        }
        return false
    }

    // MARK: - Hazırlık

    struct Item {
        let word: Word
        let index: Int
        let key: String
        let kind: WordKind
        let en: [String]
        let tr: [String]
        let trLong: Set<String>
        let senses: Set<String>
        let isQuestion: Bool
        let trVerb: String
        let enGrams: Set<String>
        let trGrams: Set<String>

        init(_ word: Word, index: Int) {
            self.word = word
            self.index = index
            key = WordKind.normalize(word.english)
            kind = word.kind
            en = Distractor.tokens(word.english, turkish: false)
            tr = Distractor.tokens(word.turkish, turkish: true)
            trLong = Set(tr.filter { $0.count >= 4 })
            senses = Distractor.senses(word.turkish)
            isQuestion = word.english.hasSuffix("?") || word.turkish.hasSuffix("?")
                || tr.contains { Distractor.questionParticles.contains($0) }
            trVerb = tr.last { !Distractor.questionParticles.contains($0) } ?? ""
            enGrams = Distractor.grams(en)
            trGrams = Distractor.grams(tr)
        }
    }

    static let questionParticles: Set<String> = [
        "mi", "mı", "mu", "mü", "misin", "mısın", "musun", "müsün", "miyim", "mıyım", "muyum", "müyüm",
        "miyiz", "mıyız", "muyuz", "müyüz", "misiniz", "mısınız", "musunuz", "müsünüz", "mıdır", "midir",
    ]

    private static let trLocale = Locale(identifier: "tr_TR")

    static func tokens(_ s: String, turkish: Bool) -> [String] {
        let lower = turkish ? s.lowercased(with: trLocale) : s.lowercased()
        return lower.replacingOccurrences(of: "\u{2019}", with: "'")
            .split { !($0.isLetter || $0.isNumber || $0 == "'") }
            .map(String.init)
    }

    /// "çözmek, anlamak" → {"çözmek", "anlamak"}; parantez içi atılır.
    static func senses(_ turkish: String) -> Set<String> {
        let noParens = turkish.replacingOccurrences(of: "\\(.*?\\)", with: "", options: .regularExpression)
        let parts = noParens.split { ",/;".contains($0) }
        return Set(parts.map { tokens(String($0), turkish: true).joined(separator: " ") }.filter { !$0.isEmpty })
    }

    static func grams(_ tokens: [String]) -> Set<String> {
        let chars = Array(" " + tokens.joined(separator: " ") + " ")
        guard chars.count >= 3 else { return [] }
        return Set((0...(chars.count - 3)).map { String(chars[$0..<$0 + 3]) })
    }

    static func jaccard(_ a: Set<String>, _ b: Set<String>) -> Double {
        let union = a.union(b).count
        return union == 0 ? 0 : Double(a.intersection(b).count) / Double(union)
    }

    static func commonSuffix(_ a: String, _ b: String) -> Int {
        var n = 0
        var x = a.reversed().makeIterator(), y = b.reversed().makeIterator()
        while let p = x.next(), let q = y.next(), p == q { n += 1 }
        return n
    }

    // MARK: - Eş anlamlılar

    /// İngilizce → grup numarası.
    static let synonymGroup: [String: Int] = {
        var map: [String: Int] = [:]
        for (i, line) in synonymsText.split(separator: "\n").enumerated() {
            for item in line.split(separator: ",") {
                let key = WordKind.normalize(String(item))
                if !key.isEmpty { map[key] = i }
            }
        }
        return map
    }()

    /// Her satır, birbirinin yerine doğru sayılabilecek öğeler. Bunlar birbirine yanlış şık olmaz.
    /// (TV için export_words.py bu bloğu DilOgreticiTV/assets/synonyms.txt olarak yazar.)
    static let synonymsText = """
    no problem, no worries, no big deal, don't worry about it, it's not a big deal, it doesn't matter, never mind
    screw up, mess up, blow it
    knock it off, cut it out, shut up
    take your time, no rush, no rush at all
    mind your own business, none of your business
    I guess, I suppose
    so what, big deal, who cares
    I'm sorry?, come again?, what do you mean?, could you say that again?
    I doubt it, I don't buy it
    for sure, sure thing, you bet, totally, of course
    sounds good, sounds like a plan, deal, it's a deal, you got it, fair enough
    give me a break, cut me some slack
    hang around, stick around, hang out
    let it go, get over it, move on
    deadline, due date
    you're welcome, don't mention it, my pleasure
    long time no see, it's been a while
    I can't believe it., I didn't see that coming., no way, no kidding, you're kidding, are you serious?, for real, you can't be serious., get out of here, seriously, shut up!
    I gotta go, I'm off, I gotta run
    get lost, back off, leave me alone
    calm down, chill out, take it easy, chill, relax
    way to go, good for you, good job, well done
    weird, awkward
    hit the sack, I'm going to bed.
    in a way, sort of, kind of
    basically, long story short
    after all, at the end of the day
    actually, as a matter of fact, to be honest
    I'll be right back, in a sec, hold on, hang on, hold up, wait a minute
    I'll let you know, I'll get back to you on that., get back to you, keep me posted
    figure out, figure it out, work out
    I'm beat, I'm exhausted., I'm so tired.
    I'm done, I'm so tired of this.
    see you around, catch you later, see you later, I'll see you tomorrow.
    dude, buddy, pal, bro
    """
}
