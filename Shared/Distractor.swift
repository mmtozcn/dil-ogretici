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
        if let a = t.level, a == c.level { s += 1.5 }   // aynı seviyeden şık: ileri seviyede kolay şık gelmesin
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
        let level: WordLevel?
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
            level = word.level
            en = Distractor.tokens(word.english, turkish: false)
            tr = Distractor.tokens(word.turkish, turkish: true)
            trLong = Set(tr.filter { $0.count >= 4 && !Distractor.helperWords.contains($0) })
            senses = Distractor.senses(word.turkish)
            isQuestion = word.english.hasSuffix("?") || word.turkish.hasSuffix("?")
                || tr.contains { Distractor.questionParticles.contains($0) }
            trVerb = tr.last { !Distractor.questionParticles.contains($0) } ?? ""
            enGrams = Distractor.grams(en)
            trGrams = Distractor.grams(tr)
        }
    }

    /// Ortak olması anlamın aynı olduğunu göstermeyen yardımcı kelimeler ("tamir etmek" / "davet etmek").
    static let helperWords: Set<String> = [
        "etmek", "olmak", "yapmak", "vermek", "edilmek", "olan", "eden", "için", "gibi", "kadar", "daha",
        "bir", "şey", "şeyi", "şeyler",
    ]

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
    huge, enormous, massive, vast, giant
    tiny, little
    awful, terrible, horrible
    amazing, incredible, fantastic, brilliant, excellent, awesome, That's amazing!, That sounds great!
    scared, afraid, frighten, terrified, be afraid of
    angry, mad, get angry
    worried, anxious, nervous, stressed, be worried about, I'm so stressed out.
    embarrassed, ashamed
    joy, happiness, delight, pleasure
    upset, disappointed
    weird, strange, odd, unusual, rare
    common, usual, regular, ordinary, normal, typical
    smart, clever, wise, bright
    silly, stupid, crazy
    important, essential, vital, crucial, significant, necessary
    suitable, appropriate, proper, convenient
    correct, right, accurate, exact, You're right.
    whole, entire, complete, total
    complicated, complex
    obvious, clear, apparent
    certain, sure
    quiet, silent
    quick, rapid, fast
    rich, wealthy
    sick, ill, get sick, I think I'm getting sick., I don't feel well., under the weather
    illness, disease
    pain, ache, hurt, sore
    injure, injury, wound
    medicine, drug, pill
    maybe, perhaps, possibly, probably
    definitely, certainly, absolutely, for sure, of course, sure thing, surely
    usually, generally, normally, typically, mostly, mainly, largely
    often, frequently
    nearly, almost
    hardly, barely
    especially, particularly, specifically
    totally, completely, entirely, fully
    really, truly, indeed
    quite, fairly, pretty, rather, somewhat
    recently, lately
    finally, at last, eventually, in the end, ultimately
    quickly, rapidly
    immediately, as soon as possible
    however, though, although, nevertheless, even though, despite
    therefore, thus
    furthermore, moreover, in addition, besides, plus, as well
    instead, instead of, rather than
    shop, store
    customer, client
    boss, manager
    employee, staff
    salary, wage, income
    cost, price
    fee, fare
    exam, test
    trip, journey, tour, travel
    vacation, holiday, on vacation
    film, movie
    story, tale
    prize, award, reward
    gift, present
    fix, repair
    choose, select, pick
    persuade, convince, talk into
    admire, look up to
    aim, goal, target, objective, purpose
    error, mistake, bug, fault, make a mistake
    opinion, view, in my opinion
    chance, opportunity
    danger, risk, threat
    result, outcome, consequence
    neighborhood, district, area, region, zone
    road, route, path, street
    guest, visitor
    argue, fight, quarrel, argument
    shout, scream
    calm down, take it easy, relax, calm, Don't worry about it.
    hurry up, hurry, rush, in a hurry, I'm in a hurry.
    get up, wake up
    come back, go back, get back, return
    look for, search, seek, hunt
    find out, discover, figure out
    put off, delay
    call off, cancel
    give up, quit
    throw away, get rid of
    take care of, look after, deal with, handle, sort out
    fill out, fill
    sign up, register
    get on, get in
    get off, get out
    run into, come across, encounter
    pass away, die
    get better, recover, heal, improve
    keep going, carry on, continue, go on
    watch out, look out
    make sure, ensure
    count on, rely, trust
    put up with, stand, can't stand
    tidy up, clean up, tidy
    I don't mind., It doesn't matter., It's up to you., up to you
    It's not a big deal., no worries, no problem, never mind, It's not worth it.
    Don't mention it., you're welcome, It's my pleasure.
    I have no idea., no idea, have no idea
    Are you serious?, Are you kidding me?, no way, I can't believe it!
    Sounds good., That's a good idea., fair enough
    Good for you!, Well done!
    I'm so tired., tired, exhausted
    I'm starving., hungry
    I'll be right back., hold on
    I'm on my way., on the way
    I'm running late., run late, We're going to be late.
    I'll get back to you., I'll let you know., get back to, Keep me posted.
    Could you say that again?, I didn't get that.
    I think so., I agree with you.
    bye, See you tomorrow., see you later, take care, Take care of yourself.
    How have you been?, How's it going?, What's new?, what's up, What have you been up to?
    long time no see, It's been a long time.
    """
}
