import Foundation

/// Günlük İngilizce: konuşmada, oyunlarda, internette ve belgelerde sık geçen kelime ve kalıplar.
enum WordList {
    /// Etkin liste (kullanıcının yapıştırdığı liste ya da varsayılan). Bkz. WordStore.
    static var all: [Word] { WordStore.current }

    /// Uygulamayla gelen varsayılan liste: ilk 80 kalıp + WordListMore.swift + WordListEveryday.swift + WordListSentences.swift.
    static let builtIn: [Word] = {
        var seen = Set<String>()
        return (starter + WordListParser.parse(moreText).words + WordListParser.parse(everydayText).words
         + WordListParser.parse(sentencesText).words)
            .filter { seen.insert($0.english.lowercased()).inserted }
            .map { word in
                var w = word
                if w.exampleTR == nil { w.exampleTR = exampleTranslations[w.english.lowercased()] }
                return w
            }
    }()

    static let starter: [Word] = [
        Word(english: "gonna", turkish: "-ecek / -acak (going to)", example: "I'm gonna grab some coffee."),
        Word(english: "wanna", turkish: "istemek (want to)", example: "Wanna come with us?"),
        Word(english: "gotta", turkish: "-meli / zorunda olmak", example: "I gotta go, see you later."),
        Word(english: "figure out", turkish: "çözmek, anlamak", example: "We'll figure it out."),
        Word(english: "hang out", turkish: "takılmak, vakit geçirmek", example: "Let's hang out this weekend."),
        Word(english: "freak out", turkish: "panik yapmak, çıldırmak", example: "Don't freak out, it's fine."),
        Word(english: "screw up", turkish: "berbat etmek", example: "I really screwed up this time."),
        Word(english: "mess up", turkish: "batırmak, karıştırmak", example: "Sorry, I messed up your order."),
        Word(english: "come on", turkish: "hadi / yapma ya", example: "Come on, we're gonna be late!"),
        Word(english: "no way", turkish: "olamaz / hayatta olmaz", example: "No way! You met her?"),
        Word(english: "I'm in", turkish: "ben varım", example: "Pizza tonight? I'm in."),
        Word(english: "my bad", turkish: "benim hatam", example: "Oh, my bad. I didn't see you."),
        Word(english: "hold on", turkish: "bekle, bir saniye", example: "Hold on, I'll be right back."),
        Word(english: "get it", turkish: "anlamak", example: "Do you get it now?"),
        Word(english: "hang on", turkish: "dayan / bekle", example: "Hang on, I'm coming!"),
        Word(english: "calm down", turkish: "sakin ol", example: "Calm down, just breathe."),
        Word(english: "knock it off", turkish: "kes şunu", example: "Knock it off, you two!"),
        Word(english: "cut it out", turkish: "kes artık", example: "Cut it out, that's not funny."),
        Word(english: "chill", turkish: "rahat ol, takılmak", example: "Just chill, man."),
        Word(english: "awkward", turkish: "garip, utandırıcı", example: "Well, this is awkward."),
        Word(english: "weird", turkish: "tuhaf", example: "That guy is so weird."),
        Word(english: "creepy", turkish: "ürkütücü", example: "This house is creepy."),
        Word(english: "gross", turkish: "iğrenç", example: "Ew, that's gross!"),
        Word(english: "awesome", turkish: "harika", example: "That was awesome!"),
        Word(english: "dude", turkish: "dostum, kanka", example: "Dude, what are you doing?"),
        Word(english: "buddy", turkish: "ahbap", example: "Thanks, buddy."),
        Word(english: "guy", turkish: "adam, herif", example: "Who's that guy?"),
        Word(english: "kid", turkish: "çocuk / şaka yapmak", example: "Are you kidding me?"),
        Word(english: "deal", turkish: "anlaştık", example: "Fine. Deal."),
        Word(english: "whatever", turkish: "her neyse", example: "Whatever, I don't care."),
        Word(english: "anyway", turkish: "neyse", example: "Anyway, where was I?"),
        Word(english: "seriously", turkish: "cidden", example: "Seriously? Again?"),
        Word(english: "totally", turkish: "kesinlikle, tamamen", example: "You're totally right."),
        Word(english: "pretty", turkish: "oldukça", example: "It's pretty good, actually."),
        Word(english: "actually", turkish: "aslında", example: "Actually, I changed my mind."),
        Word(english: "basically", turkish: "kısacası, temelde", example: "Basically, we're broke."),
        Word(english: "pal", turkish: "arkadaş (bazen tehditkâr)", example: "Back off, pal."),
        Word(english: "get out of here", turkish: "yok artık / defol", example: "Get out of here! Really?"),
        Word(english: "what's up", turkish: "naber", example: "Hey, what's up?"),
        Word(english: "bail", turkish: "ekmek, sözünden caymak", example: "He bailed on us again."),
        Word(english: "broke", turkish: "meteliksiz", example: "I can't, I'm broke."),
        Word(english: "busted", turkish: "yakalandın", example: "You're so busted!"),
        Word(english: "cops", turkish: "polisler", example: "Somebody call the cops!"),
        Word(english: "a big deal", turkish: "büyük mesele", example: "It's not a big deal."),
        Word(english: "give up", turkish: "vazgeçmek", example: "Don't give up now."),
        Word(english: "show up", turkish: "gelmek, ortaya çıkmak", example: "He didn't show up."),
        Word(english: "make up", turkish: "barışmak / uydurmak", example: "You made that up!"),
        Word(english: "pick up", turkish: "almak (birini) / açmak (telefon)", example: "I'll pick you up at eight."),
        Word(english: "run into", turkish: "rastlamak", example: "I ran into your mom yesterday."),
        Word(english: "look forward to", turkish: "sabırsızlanmak", example: "I'm looking forward to it."),
        Word(english: "get over", turkish: "atlatmak", example: "You need to get over her."),
        Word(english: "blow it", turkish: "fırsatı kaçırmak", example: "Don't blow it this time."),
        Word(english: "hit on", turkish: "asılmak, flört etmek", example: "Is he hitting on you?"),
        Word(english: "set up", turkish: "tuzak kurmak / ayarlamak", example: "It was a set up!"),
        Word(english: "take off", turkish: "çıkmak, ayrılmak", example: "I'm gonna take off now."),
        Word(english: "work out", turkish: "işe yaramak / spor yapmak", example: "It'll all work out."),
        Word(english: "you know", turkish: "biliyor musun / işte", example: "It's, you know, complicated."),
        Word(english: "I mean", turkish: "yani", example: "I mean, it's not bad."),
        Word(english: "for real", turkish: "gerçekten mi / cidden", example: "For real? That's crazy."),
        Word(english: "I swear", turkish: "yemin ederim", example: "I swear I didn't do it."),
        Word(english: "never mind", turkish: "boş ver", example: "Never mind, forget it."),
        Word(english: "it's up to you", turkish: "sana kalmış", example: "Pizza or burger? It's up to you."),
        Word(english: "you bet", turkish: "tabii ki", example: "You bet I'm coming!"),
        Word(english: "I owe you", turkish: "sana borçluyum", example: "Thanks, I owe you one."),
        Word(english: "Shut up!", turkish: "Kes sesini! / Yok artık!", example: "Shut up! You got the job?"),
        Word(english: "sketchy", turkish: "şüpheli, güvenilmez", example: "This place looks sketchy."),
        Word(english: "crap", turkish: "saçmalık / kahretsin", example: "Oh crap, I forgot my keys."),
        Word(english: "damn", turkish: "kahretsin", example: "Damn, that was close."),
        Word(english: "scared", turkish: "korkmuş", example: "Are you scared?"),
        Word(english: "sneak", turkish: "gizlice girmek/çıkmak", example: "Let's sneak out after dinner."),
        Word(english: "grab", turkish: "kapmak, almak", example: "Let's grab a bite."),
        Word(english: "a bite", turkish: "bir şeyler yemek", example: "Wanna grab a bite?"),
        Word(english: "stuff", turkish: "şeyler, eşya", example: "Get your stuff, we're leaving."),
        Word(english: "thing is", turkish: "mesele şu ki", example: "Thing is, I like her."),
        Word(english: "hassle", turkish: "zahmet, uğraş", example: "It's too much hassle."),
        Word(english: "nuts", turkish: "deli, kafayı yemiş", example: "Are you nuts?"),
        Word(english: "cool", turkish: "güzel, tamam", example: "Cool, see you tomorrow."),
        Word(english: "sucks", turkish: "berbat, çok kötü", example: "That really sucks."),
        Word(english: "make it", turkish: "yetişmek, başarmak", example: "We made it!"),
        Word(english: "trust me", turkish: "güven bana", example: "Trust me, it'll work."),
    ]
}
