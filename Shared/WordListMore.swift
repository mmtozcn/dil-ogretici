import Foundation

/// Varsayılan listenin ek kalıpları, uygulamadaki "Liste" ile aynı metin biçiminde:
/// `ingilizce | türkçe | örnek cümle`
extension WordList {
    static let moreText = """
    # Tepkiler ve kısa cevaplar
    I'm on it | hemen hallediyorum | Don't worry, I'm on it.
    you're kidding | şaka yapıyorsun | You're kidding! She said yes?
    are you serious? | ciddi misin? | Are you serious? That's amazing.
    no kidding | yok artık / ne diyorsun | No kidding? You quit your job?
    screw it | boş ver, siktir et | Screw it, let's just order pizza.
    what the hell | ne oluyor ya / boş ver | What the hell is going on here?
    give me a break | yapma ya, insaf | Give me a break, I just got here.
    cut me some slack | biraz anlayış göster | Cut me some slack, it's my first day.
    hang in there | dayan, pes etme | Hang in there, it'll get better.
    keep it down | sesini alçalt | Keep it down, the baby's sleeping.
    spill it | anlat hadi, dök içini | Okay, spill it. What happened?
    oh my god | aman tanrım | Oh my God, look at that!
    big time | fena halde, çok | I messed up big time.
    for sure | kesinlikle | I'll be there for sure.
    sure thing | tabii, ne demek | Sure thing, I'll call you later.
    no problem | sorun değil | No problem, happy to help.
    you got it | tamamdır, anlaştık | You got it, boss.
    got it | anladım | Got it, thanks.
    fair enough | haklısın, mantıklı | Fair enough, let's do it your way.
    good call | iyi fikir, isabetli karar | Taking an umbrella was a good call.
    my pleasure | rica ederim, ne demek | Thanks! My pleasure.
    no worries | dert etme | No worries, it happens.
    all set | her şey hazır | We're all set, let's go.
    I'm good | gerek yok, iyiyim | More coffee? No, I'm good.
    beats me | hiç bilmiyorum | Where's Tom? Beats me.
    who cares | kimin umurunda | Who cares what they think?
    so what | ne olmuş yani | So what if I'm late?
    big deal | ne var bunda | You won a game. Big deal.
    no big deal | önemli değil | Don't worry, it's no big deal.
    good for you | aferin sana, sevindim | You got the job? Good for you!
    tell me about it | bana mı anlatıyorsun | This traffic is terrible. Tell me about it.
    you wish | hayal et sen | You think I'll pay? You wish.
    whatever you say | sen nasıl istersen | Fine, whatever you say.
    I'm all ears | dinliyorum, anlat | Go ahead, I'm all ears.
    my treat | benden, ben ısmarlıyorum | Put your wallet away, my treat.
    it's on me | bu benden | Dinner's on me tonight.
    I'm sorry? | efendim? pardon? | I'm sorry? I didn't catch that.
    come again? | ne dedin? | Come again? You did what?
    sounds good | olur, iyi fikir | Pizza at eight? Sounds good.
    deal with it | kabullen, idare et | It's not fair, but deal with it.
    I get it | anlıyorum | I get it, you're busy.
    way to go | helal olsun | Way to go, champ!
    nice try | iyi denemeydi (yemezler) | Nice try, but I'm not falling for it.
    get real | gerçekçi ol | Get real, we can't afford that.
    I doubt it | sanmıyorum | Will he come? I doubt it.
    that's it | bu kadar, tamam işte | That's it, I'm leaving.
    here we go | başlıyoruz / yine başladık | Here we go again.
    there you go | işte oldu / buyrun | There you go, all fixed.
    you never know | belli olmaz | Buy a ticket, you never know.
    shoot | hay aksi / sor bakalım | Shoot, I forgot my keys.
    yikes | eyvah, of | Yikes, that looks painful.
    oops | hay aksi | Oops, I spilled it.
    ouch | ah, acıdı | Ouch! That hurt.
    phew | oh be, oh | Phew, that was close.
    duh | tabii ki, belli değil mi | Is water wet? Duh.
    # Konuşma dolguları
    sort of | bir nevi, biraz | I sort of like him.
    kind of | biraz, bir bakıma | I'm kind of tired.
    like | yani, şey (dolgu) | It was, like, really weird.
    well | şey, peki | Well, I don't know.
    so | eee, yani | So, what are we doing tonight?
    okay so | tamam bak | Okay so, here's the plan.
    right? | değil mi? | It's crazy, right?
    or something | falan | Let's grab a drink or something.
    and stuff | falan filan | We talked about work and stuff.
    I guess | sanırım | I guess you're right.
    I suppose | herhalde | I suppose we could try.
    to be honest | açıkçası | To be honest, I don't like it.
    no offense | alınma ama | No offense, but that's a bad idea.
    just saying | öylesine söylüyorum | It's a bit expensive. Just saying.
    by the way | bu arada | By the way, your mom called.
    speaking of | demişken | Speaking of food, I'm starving.
    as a matter of fact | aslına bakarsan | As a matter of fact, I was there.
    the thing is | mesele şu ki | The thing is, I'm broke.
    at the end of the day | sonuçta | At the end of the day, it's your call.
    after all | ne de olsa | He's your brother, after all.
    in a way | bir bakıma | In a way, she's right.
    more or less | aşağı yukarı | It's more or less finished.
    let me think | dur bir düşüneyim | Hmm, let me think.
    how should I put it | nasıl desem | He's, how should I put it, different.
    # Deyimler
    piece of cake | çocuk oyuncağı | The test was a piece of cake.
    out of the blue | birdenbire, durup dururken | She called me out of the blue.
    break the ice | buzları eritmek | He told a joke to break the ice.
    hit the road | yola koyulmak | It's late, let's hit the road.
    hit the sack | yatmak, uyumak | I'm beat, I'm gonna hit the sack.
    call it a day | bugünlük bu kadar demek | We're done, let's call it a day.
    on the same page | aynı fikirde olmak | Let's make sure we're on the same page.
    under the weather | keyifsiz, hasta | I'm a bit under the weather today.
    once in a blue moon | kırk yılda bir | We go out once in a blue moon.
    cost an arm and a leg | servete mal olmak | That car cost an arm and a leg.
    a piece of work | tam bir baş belası | Your boss is a real piece of work.
    bite the bullet | dişini sıkmak | Just bite the bullet and tell her.
    get cold feet | son anda korkmak | He got cold feet before the wedding.
    let the cat out of the bag | ağzından kaçırmak | Who let the cat out of the bag?
    the last straw | bardağı taşıran son damla | That was the last straw.
    spill the beans | ağzındaki baklayı çıkarmak | Come on, spill the beans!
    no hard feelings | kırgınlık yok | We're cool, no hard feelings.
    my lips are sealed | ağzım sıkıdır | Don't worry, my lips are sealed.
    break a leg | bol şans (sahne) | Break a leg tonight!
    in hot water | başı dertte | He's in hot water with his boss.
    pull someone's leg | biriyle dalga geçmek | Relax, I'm just pulling your leg.
    keep an eye on | göz kulak olmak | Can you keep an eye on my bag?
    a long shot | zayıf ihtimal | It's a long shot, but let's try.
    by the book | kurallara göre | We do everything by the book.
    on thin ice | ince buz üstünde, riskte | You're on thin ice, buddy.
    the elephant in the room | herkesin bildiği ama konuşmadığı konu | Let's talk about the elephant in the room.
    up in the air | belirsiz, havada | Our plans are still up in the air.
    get the hang of | alışmak, kapmak | You'll get the hang of it.
    in the middle of nowhere | ıssız bir yerde | We broke down in the middle of nowhere.
    out of my mind | aklımı kaçırmak | I'm going out of my mind with worry.
    sleep on it | bir gece düşünmek | Don't decide now, sleep on it.
    it's not rocket science | o kadar da zor değil | Come on, it's not rocket science.
    a no-brainer | düşünmeye gerek yok | Free pizza? That's a no-brainer.
    what goes around comes around | ne ekersen onu biçersin | Be nice. What goes around comes around.
    better late than never | geç olsun güç olmasın | You came! Better late than never.
    long story short | uzun lafın kısası | Long story short, we got married.
    back to square one | başa döndük | The plan failed, back to square one.
    the ball is in your court | top sende | I've done my part. The ball's in your court.
    # Phrasal verb'ler
    figure it out | çözmek, halletmek | Don't worry, we'll figure it out.
    find out | öğrenmek, ortaya çıkarmak | I need to find out who did this.
    hang up | telefonu kapatmak | Don't hang up on me!
    pass out | bayılmak, sızmak | He passed out after the party.
    throw up | kusmak | I think I'm gonna throw up.
    break up | ayrılmak | They broke up last month.
    make out | öpüşmek | They were making out in the car.
    ask out | çıkma teklif etmek | He finally asked her out.
    show off | hava atmak | Stop showing off.
    back off | geri çekil, bulaşma | Back off, this is none of your business.
    turn down | reddetmek / sesi kısmak | She turned down the offer.
    look up | araştırmak / bakmak | I'll look it up online.
    look out | dikkat et | Look out! A car!
    watch out | dikkat et | Watch out for that guy.
    check out | göz atmak / incelemek | Check out this video.
    hang around | takılmak, oyalanmak | We just hung around all day.
    chill out | sakinleşmek | Chill out, it's not a big deal.
    cheer up | neşelen | Cheer up, it's Friday!
    hurry up | acele et | Hurry up, we're late!
    shut up | kes sesini / yok artık | Shut up, that's not true!
    sit down | otur | Sit down and relax.
    stick around | biraz daha kal | Stick around, the fun's just starting.
    run out of | tükenmek, bitmek | We ran out of milk.
    put up with | katlanmak | I can't put up with this anymore.
    come up with | (fikir) bulmak | She came up with a great idea.
    catch up | arayı kapatmak, hasret gidermek | Let's catch up over coffee.
    get along | iyi geçinmek | Do you get along with your sister?
    fall for | aşık olmak / kanmak | I can't believe you fell for that.
    go through | yaşamak, atlatmak | She's going through a hard time.
    let down | hayal kırıklığına uğratmak | Don't let me down.
    figure on | hesaba katmak | I didn't figure on rain.
    drop by | uğramak | I'll drop by after work.
    swing by | uğramak (kısa) | Can you swing by the store?
    end up | sonunda bir yere varmak | We ended up staying all night.
    turn out | ortaya çıkmak, sonuçlanmak | It turned out he was lying.
    mess with | bulaşmak, kafa bulmak | Don't mess with me.
    kick out | kapı dışarı etmek | They kicked him out of the bar.
    knock out | bayıltmak / çok yormak | That movie knocked me out.
    wrap up | toparlamak, bitirmek | Let's wrap this up.
    cover for | birinin yerine idare etmek | Can you cover for me tomorrow?
    count on | güvenmek | You can count on me.
    take it easy | rahat ol, sakin ol | Take it easy, man.
    hold up | bekle bir dakika | Hold up, what did you say?
    move on | geride bırakmak | It's time to move on.
    get away with | yanına kâr kalmak | You won't get away with this.
    look after | bakmak, ilgilenmek | Can you look after my dog?
    pull over | kenara çekmek | Pull over, I need to get out.
    zone out | dalıp gitmek | Sorry, I zoned out for a second.
    sell out | satılmak, tükenmek | The tickets sold out in minutes.
    # Günlük kalıplar
    let's get out of here | hadi gidelim buradan | This party sucks. Let's get out of here.
    what's going on? | neler oluyor? | Hey, what's going on?
    how's it going? | nasıl gidiyor? | Hey man, how's it going?
    what's the matter? | sorun ne? | What's the matter? You look sad.
    what are you up to? | ne yapıyorsun, ne işler? | What are you up to this weekend?
    long time no see | görüşmeyeli uzun zaman oldu | Long time no see! How are you?
    see you around | görüşürüz | See you around, buddy.
    take care | kendine iyi bak | Bye, take care!
    catch you later | sonra görüşürüz | Gotta run, catch you later.
    I gotta go | gitmem lazım | Sorry, I gotta go.
    I'm off | ben kaçtım | I'm off, see you tomorrow.
    I'm done | bitirdim / bıktım | I'm done with this job.
    I'm starving | açlıktan ölüyorum | Let's eat, I'm starving.
    I'm beat | çok yorgunum | I'm beat, I'm going to bed.
    I'm broke | meteliğe kurşun atıyorum | I can't go, I'm broke.
    I'm stuffed | patlayacağım, çok doydum | No dessert for me, I'm stuffed.
    I'm in trouble | başım belada | If Mom finds out, I'm in trouble.
    I can't help it | elimde değil | I can't help it, I love chocolate.
    I can't stand it | dayanamıyorum | I can't stand this noise.
    I don't buy it | yemem, inanmıyorum | He says he's sick. I don't buy it.
    I have no idea | hiçbir fikrim yok | I have no idea where he is.
    I didn't mean it | öyle demek istemedim | I'm sorry, I didn't mean it.
    I'll be right back | hemen dönerim | Wait here, I'll be right back.
    I'm just looking | sadece bakıyorum | Can I help you? I'm just looking.
    it's not a big deal | büyütecek bir şey değil | Relax, it's not a big deal.
    it's not your fault | senin suçun değil | Don't cry, it's not your fault.
    it's about time | tam zamanı, nihayet | You're here! It's about time.
    it's a deal | anlaştık | Okay, it's a deal.
    it doesn't matter | fark etmez | It doesn't matter, forget it.
    it's no use | faydası yok | It's no use, the door's locked.
    it's been a while | epey zaman oldu | Wow, it's been a while.
    that makes sense | mantıklı | Oh, that makes sense now.
    that's the spirit | işte bu! | You'll try again? That's the spirit!
    that's not the point | mesele o değil | That's not the point.
    that was close | kıl payı kurtulduk | Phew, that was close.
    that's what I'm saying | ben de onu diyorum | Exactly, that's what I'm saying.
    you look great | harika görünüyorsun | Wow, you look great!
    you made my day | günümü güzelleştirdin | Thanks, you made my day.
    you don't say | yok canım (alaycı) | It's cold in winter? You don't say.
    you're right | haklısın | You're right, I'm sorry.
    you've got a point | haklılık payın var | Okay, you've got a point.
    you scared me | ödümü kopardın | Don't do that, you scared me!
    you're welcome | rica ederim | Thanks! You're welcome.
    mind your own business | kendi işine bak | Mind your own business.
    none of your business | seni ilgilendirmez | Where was I? None of your business.
    don't get me wrong | yanlış anlama | Don't get me wrong, I like her.
    don't mention it | lafı bile olmaz | Thanks a lot! Don't mention it.
    don't bother | zahmet etme | Don't bother, I'll do it myself.
    don't push it | zorlama | You got a day off. Don't push it.
    don't worry about it | hiç dert etme | Don't worry about it, I'll pay.
    don't even think about it | aklından bile geçirme | Don't even think about it.
    let me know | haber ver | Let me know if you need anything.
    let's do this | hadi yapalım şunu | Alright, let's do this!
    let it go | boş ver, takma | Just let it go, man.
    leave me alone | beni rahat bırak | Leave me alone!
    get lost | kaybol, defol | Get lost, kid.
    get a life | kendine bir hayat bul | Stop texting me. Get a life.
    get over it | aş artık, unut | It was years ago, get over it.
    give it a shot | bir dene | Just give it a shot.
    make yourself at home | evinde gibi ol | Come in, make yourself at home.
    help yourself | buyur, kendin al | There's pizza in the kitchen, help yourself.
    keep in touch | görüşelim, bağlantıyı koparmayalım | Keep in touch, okay?
    keep it up | böyle devam et | Great work, keep it up!
    take your time | acele etme | Take your time, no rush.
    no rush | acelesi yok | Finish it tomorrow, no rush.
    in a sec | bir saniyeye | I'll be there in a sec.
    so far so good | şimdilik iyi | How's the new job? So far so good.
    same here | ben de | I'm tired. Same here.
    me neither | ben de değil | I don't like it. Me neither.
    me too | ben de | I'm hungry. Me too.
    you too | sana da | Have a nice day! You too.
    good luck | bol şans | Good luck with the interview!
    bless you | çok yaşa | Achoo! Bless you.
    cheers | şerefe / sağ ol | Cheers, mate!
    # Argo ve günlük sıfatlar
    hooked | bağımlı, kafayı takmış | I'm totally hooked on this show.
    pissed | çok sinirli | He's pissed at me.
    wasted | sarhoş, kafası güzel | He was totally wasted last night.
    hammered | zil zurna sarhoş | We got hammered at the party.
    loaded | çok zengin | Her dad is loaded.
    lame | sıkıcı, kötü | That joke was so lame.
    epic | efsane | That party was epic.
    sick | (argo) müthiş | That trick was sick!
    legit | gerçek, sağlam | Is this website legit?
    shady | şüpheli, güvenilmez | That guy looks shady.
    clueless | hiçbir şeyden haberi yok | He's totally clueless.
    cheesy | klişe, yapmacık | That movie was so cheesy.
    bummed | moralim bozuk | I'm bummed I missed the show.
    stoked | çok heyecanlı | I'm so stoked for the trip!
    jerk | pislik, kaba herif | Don't be such a jerk.
    loser | ezik | He's such a loser.
    nerd | inek, meraklı | I'm a total movie nerd.
    crush | platonik aşk | I have a crush on her.
    date | buluşma, randevu | I have a date tonight.
    ex | eski sevgili | I ran into my ex yesterday.
    roommate | ev arkadaşı | My roommate is so messy.
    hangover | akşamdan kalmalık | I have a terrible hangover.
    rip-off | kazık | Twenty bucks for this? What a rip-off.
    bucks | dolar (argo) | It costs fifty bucks.
    a couple of | birkaç, iki üç | I'll be back in a couple of minutes.
    a bunch of | bir sürü | We have a bunch of stuff to do.
    a little bit | birazcık | I'm a little bit nervous.
    """
}
