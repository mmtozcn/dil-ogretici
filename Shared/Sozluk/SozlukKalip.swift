import Foundation

/// Sözlük 8: kalıplar. Sık kelimelerle kurulan phrasal verb'ler, kalıp ifadeler ve konuşma dili.
/// Kalıplar . ? ! ile bitmez (bitenler cümle sayılır). Kaynak ve kurallar: WordList.swift.
extension WordList {
    static let phrasesText = """
    # Kalıplar: günlük rutin
    wake up | uyanmak | I wake up at seven every day. | Her gün yedide uyanırım.
    get up | kalkmak (yataktan) | I don't want to get up. | Kalkmak istemiyorum.
    get dressed | giyinmek | Get dressed, we're leaving. | Giyin, çıkıyoruz.
    take a shower | duş almak | I'm going to take a shower. | Duş alacağım.
    brush your teeth | dişlerini fırçalamak | Don't forget to brush your teeth. | Dişlerini fırçalamayı unutma.
    have breakfast | kahvaltı yapmak | Let's have breakfast together. | Birlikte kahvaltı yapalım.
    make the bed | yatağı toplamak | Make your bed before school. | Okuldan önce yatağını topla.
    do the dishes | bulaşıkları yıkamak | It's your turn to do the dishes. | Bulaşık sırası sende.
    do the laundry | çamaşır yıkamak | I do the laundry on Sundays. | Çamaşırları pazar günleri yıkarım.
    take out the trash | çöpü çıkarmak | Can you take out the trash? | Çöpü çıkarır mısın?
    clean up | temizlemek, toplamak | Let's clean up this mess. | Hadi bu dağınıklığı toplayalım.
    tidy up | ortalığı toplamak | Tidy up your room. | Odanı topla.
    put away | yerine kaldırmak | Put your toys away. | Oyuncaklarını kaldır.
    turn on | açmak (cihaz) | Turn on the lights. | Işıkları aç.
    turn off | kapatmak (cihaz) | Turn off the TV. | Televizyonu kapat.
    turn up | sesini açmak / gelmek | Turn up the music! | Müziğin sesini aç!
    turn down | sesini kısmak / reddetmek | Turn it down, please. | Sesini kıs lütfen.
    plug in | prize takmak | Plug in the charger. | Şarj aletini prize tak.
    go to bed | yatmak | I usually go to bed at eleven. | Genelde on birde yatarım.
    fall asleep | uykuya dalmak | I fell asleep on the sofa. | Kanepede uyuyakaldım.
    stay up | uyumamak, geç yatmak | We stayed up all night. | Bütün gece uyumadık.
    oversleep | uyuyakalmak | I overslept and missed the bus. | Uyuyakaldım ve otobüsü kaçırdım.
    run late | geç kalmak üzere olmak | Sorry, I'm running late. | Kusura bakma, biraz gecikiyorum.
    on time | zamanında | The train was on time. | Tren zamanındaydı.
    in time | vaktinde, yetişerek | We got there just in time. | Tam vaktinde yetiştik.
    at home | evde | I'm staying at home tonight. | Bu akşam evdeyim.
    day off | izin günü | Tomorrow is my day off. | Yarın izinliyim.

    # Kalıplar: yemek ve alışveriş
    eat out | dışarıda yemek | Let's eat out tonight. | Bu akşam dışarıda yiyelim.
    grab a bite | bir şeyler atıştırmak | Want to grab a bite? | Bir şeyler atıştıralım mı?
    order in | eve yemek söylemek | Let's just order in. | Eve yemek söyleyelim.
    run out of | tükenmek, bitmek | We've run out of milk. | Sütümüz bitti.
    go shopping | alışverişe gitmek | Let's go shopping on Saturday. | Cumartesi alışverişe gidelim.
    try on | denemek (kıyafet) | Can I try this on? | Bunu deneyebilir miyim?
    pay for | -in parasını ödemek | I'll pay for dinner. | Akşam yemeğini ben öderim.
    pay back | borcu geri ödemek | I'll pay you back tomorrow. | Yarın borcumu öderim.
    on sale | indirimde | These jackets are on sale. | Bu ceketler indirimde.
    out of stock | stokta yok | Sorry, it's out of stock. | Kusura bakmayın, stokta yok.
    pick up | almak (bir yerden), kaldırmak | I'll pick you up at eight. | Seni sekizde alırım.
    drop off | bırakmak (bir yere) | Can you drop me off at the station? | Beni istasyonda bırakır mısın?
    split the bill | hesabı bölüşmek | Let's split the bill. | Hesabı bölüşelim.
    my treat | benden, ben ısmarlıyorum | Put your wallet away, it's my treat. | Cüzdanını kaldır, benden.
    for here or to go | burada mı paket mi | For here or to go? | Burada mı paket mi?
    help yourself | buyur, kendin al | Help yourself to some cake. | Buyur, kekten al.
    a waste of money | para israfı | That phone was a waste of money. | O telefon para israfıydı.
    worth it | değer, buna değer | It's expensive, but it's worth it. | Pahalı ama değer.
    rip off | kazık, fahiş fiyat | Twenty dollars for a coffee? What a rip off. | Bir kahveye yirmi dolar mı? Tam kazık.
    save up | para biriktirmek | I'm saving up for a trip. | Bir gezi için para biriktiriyorum.
    make money | para kazanmak | How do you make money online? | İnternetten nasıl para kazanılır?
    make ends meet | geçinmek, iki yakayı bir araya getirmek | It's hard to make ends meet. | Geçinmek zor.

    # Kalıplar: iletişim ve ilişkiler
    get along | iyi anlaşmak | I get along well with my sister. | Kız kardeşimle iyi anlaşırım.
    hang out | takılmak, vakit geçirmek | Let's hang out this weekend. | Bu hafta sonu takılalım.
    catch up | hasret gidermek, yetişmek | Let's meet and catch up. | Buluşup hasret giderelim.
    keep in touch | iletişimi koparmamak | Let's keep in touch. | İletişimi koparmayalım.
    get in touch | iletişime geçmek | I'll get in touch next week. | Gelecek hafta iletişime geçerim.
    call back | geri aramak | I'll call you back later. | Seni sonra geri ararım.
    hang up | telefonu kapatmak | Don't hang up on me! | Telefonu yüzüme kapatma!
    break up | ayrılmak (sevgili) | They broke up last month. | Geçen ay ayrıldılar.
    make up | barışmak / uydurmak | They argued but then made up. | Tartıştılar ama sonra barıştılar.
    fall in love | âşık olmak | They fell in love in Paris. | Paris'te âşık oldular.
    ask out | çıkma teklif etmek | He finally asked her out. | Sonunda ona çıkma teklif etti.
    go out | dışarı çıkmak / çıkmak (sevgili) | Are you going out tonight? | Bu akşam dışarı çıkıyor musun?
    show up | gelmek, ortaya çıkmak | He didn't show up. | Gelmedi.
    look after | bakmak, ilgilenmek | Can you look after my cat? | Kedime bakabilir misin?
    take care of | ilgilenmek, halletmek | Don't worry, I'll take care of it. | Merak etme, ben hallederim.
    look up to | örnek almak | I've always looked up to my dad. | Babamı hep örnek aldım.
    count on | güvenmek, bel bağlamak | You can count on me. | Bana güvenebilirsin.
    let down | hayal kırıklığına uğratmak | Don't let me down. | Beni hayal kırıklığına uğratma.
    stand up for | savunmak, arka çıkmak | Stand up for yourself. | Kendini savun.
    put up with | katlanmak | I can't put up with this noise. | Bu gürültüye katlanamıyorum.
    get on someone's nerves | sinirine dokunmak | He really gets on my nerves. | Gerçekten sinirime dokunuyor.
    tell off | azarlamak | My boss told me off. | Patronum beni azarladı.
    talk into | ikna etmek | She talked me into going. | Gitmem için beni ikna etti.
    bring up | konuyu açmak / büyütmek | Don't bring that up again. | O konuyu yine açma.
    point out | belirtmek, dikkat çekmek | He pointed out a mistake. | Bir hatayı belirtti.
    find out | öğrenmek, ortaya çıkarmak | I found out the truth. | Gerçeği öğrendim.
    figure out | çözmek, anlamak | We'll figure it out. | Bir yolunu buluruz.
    make sense | mantıklı olmak | That makes sense. | Bu mantıklı.
    make sure | emin olmak | Make sure the door is locked. | Kapının kilitli olduğundan emin ol.
    make a decision | karar vermek | I need to make a decision. | Bir karar vermem gerekiyor.
    make a mistake | hata yapmak | Everyone makes mistakes. | Herkes hata yapar.
    make fun of | dalga geçmek | Stop making fun of me. | Benimle dalga geçmeyi bırak.
    make friends | arkadaş edinmek | It's hard to make friends in a new city. | Yeni bir şehirde arkadaş edinmek zor.
    keep a secret | sır tutmak | Can you keep a secret? | Sır tutabilir misin?
    tell the truth | doğruyu söylemek | Just tell the truth. | Sadece doğruyu söyle.
    tell a lie | yalan söylemek | I never tell lies. | Asla yalan söylemem.
    change your mind | fikrini değiştirmek | Call me if you change your mind. | Fikrini değiştirirsen ara.
    pay attention | dikkat etmek | Pay attention to the road. | Yola dikkat et.
    give advice | tavsiye vermek | Can you give me some advice? | Bana biraz tavsiye verebilir misin?
    say goodbye | veda etmek | I didn't get to say goodbye. | Veda etme fırsatım olmadı.
    say hi | selam söylemek | Say hi to your parents. | Annenle babana selam söyle.
    by the way | bu arada | By the way, I saw your brother. | Bu arada, kardeşini gördüm.
    to be honest | dürüst olmak gerekirse | To be honest, I'm tired. | Dürüst olmak gerekirse yorgunum.
    in my opinion | bence | In my opinion, it's a bad idea. | Bence kötü bir fikir.
    as far as I know | bildiğim kadarıyla | As far as I know, he's still in London. | Bildiğim kadarıyla hâlâ Londra'da.
    you know | biliyor musun, hani | It's, you know, complicated. | Hani, biraz karışık.
    I mean | yani, demek istediğim | I mean, it's not that bad. | Yani o kadar da kötü değil.
    kind of | biraz, bir nevi | I'm kind of hungry. | Biraz acıktım.
    sort of | bir bakıma | It's sort of a long story. | Bir bakıma uzun hikâye.
    no way | olamaz, hayatta olmaz | No way! That's amazing! | Olamaz! Bu harika!
    come on | hadi / yapma ya | Come on, we're late! | Hadi, geç kaldık!
    never mind | boş ver | Never mind, it's not important. | Boş ver, önemli değil.
    no worries | dert etme, sorun değil | No worries, I'll do it. | Dert etme, ben yaparım.
    my bad | benim hatam | Oops, my bad. | Pardon, benim hatam.
    fair enough | makul, peki | Fair enough, you win. | Peki, sen kazandın.
    good luck | bol şans | Good luck with your exam! | Sınavında bol şans!
    take care | kendine iyi bak | Bye, take care! | Görüşürüz, kendine iyi bak!
    see you later | sonra görüşürüz | See you later, guys. | Sonra görüşürüz millet.
    long time no see | görüşmeyeli uzun zaman oldu | Hey! Long time no see! | Hey! Görüşmeyeli uzun zaman oldu!
    what's up | naber | Hey, what's up? | Hey, naber?
    how come | nasıl oluyor da, neden | How come you're not ready? | Nasıl oluyor da hazır değilsin?
    so far | şimdiye kadar | So far, so good. | Şimdiye kadar her şey yolunda.
    no idea | hiçbir fikrim yok | No idea, sorry. | Hiçbir fikrim yok, kusura bakma.
    of course | tabii ki | Of course you can come. | Tabii ki gelebilirsin.
    sure thing | tabii, ne demek | Sure thing, I'll send it now. | Tabii, hemen gönderiyorum.
    no problem | sorun değil | No problem at all. | Hiç sorun değil.
    excuse me | afedersiniz, pardon | Excuse me, is this seat taken? | Afedersiniz, bu koltuk dolu mu?
    thanks a lot | çok teşekkürler | Thanks a lot for your help. | Yardımın için çok teşekkürler.
    you're welcome | rica ederim | You're welcome, anytime. | Rica ederim, her zaman.
    after all | ne de olsa, sonuçta | After all, he's your brother. | Ne de olsa o senin kardeşin.
    at least | en azından | At least nobody got hurt. | En azından kimse yaralanmadı.
    at first | ilk başta | At first, I didn't like it. | İlk başta beğenmedim.
    at last | sonunda, nihayet | At last, we're home. | Nihayet evdeyiz.
    in fact | aslında, hatta | In fact, I've never been there. | Aslında oraya hiç gitmedim.
    of all time | tüm zamanların | It's the best movie of all time. | Tüm zamanların en iyi filmi.
    for sure | kesinlikle, kesin | I'll be there for sure. | Kesinlikle orada olacağım.
    for good | temelli, kalıcı olarak | He left the city for good. | Şehirden temelli ayrıldı.
    for a while | bir süre | I lived there for a while. | Bir süre orada yaşadım.
    once in a while | ara sıra | I eat fast food once in a while. | Ara sıra fast food yerim.
    all of a sudden | birdenbire | All of a sudden, it started raining. | Birdenbire yağmur başladı.
    in a hurry | acelesi olan, aceleyle | Sorry, I'm in a hurry. | Kusura bakma, acelem var.
    on purpose | bilerek, kasten | You did that on purpose! | Bunu bilerek yaptın!
    by accident | yanlışlıkla, kazara | I deleted it by accident. | Yanlışlıkla sildim.
    by myself | kendi başıma | I did it all by myself. | Hepsini kendi başıma yaptım.
    as soon as possible | en kısa zamanda | Call me as soon as possible. | Beni en kısa zamanda ara.
    in the end | sonunda | In the end, everything worked out. | Sonunda her şey yoluna girdi.
    on the other hand | öte yandan | On the other hand, it's cheaper. | Öte yandan daha ucuz.
    for example | örneğin | I love fruit, for example apples. | Meyve severim, örneğin elma.
    such as | gibi | I like sports such as tennis. | Tenis gibi sporları severim.
    according to | -e göre | According to the news, it'll snow. | Haberlere göre kar yağacak.
    instead of | yerine | Let's walk instead of taking a taxi. | Taksi yerine yürüyelim.
    because of | yüzünden, sebebiyle | We were late because of the traffic. | Trafik yüzünden geç kaldık.
    thanks to | sayesinde | Thanks to you, I passed. | Senin sayende geçtim.
    in case | olur da, ihtimaline karşı | Take an umbrella in case it rains. | Yağmur yağar diye şemsiye al.
    as well | de, da | I'll have a coffee as well. | Ben de kahve alayım.
    even though | -e rağmen | I went even though I was tired. | Yorgun olmama rağmen gittim.
    as long as | -dığı sürece | You can stay as long as you want. | İstediğin sürece kalabilirsin.
    so that | -sın diye | Speak louder so that everyone can hear. | Herkes duysun diye daha yüksek konuş.
    rather than | -mektense | I'd walk rather than wait. | Beklemektense yürürüm.
    no matter what | ne olursa olsun | I'll be there no matter what. | Ne olursa olsun orada olacağım.
    in addition | ek olarak, ayrıca | In addition, you get free delivery. | Ek olarak ücretsiz teslimat da var.
    in advance | önceden | Book your tickets in advance. | Biletlerini önceden al.
    up to you | sana kalmış | Pizza or pasta? It's up to you. | Pizza mı makarna mı? Sana kalmış.

    # Kalıplar: iş, okul ve teknoloji
    fill out | doldurmak (form) | Fill out this form, please. | Lütfen bu formu doldurun.
    sign up | kaydolmak | I signed up for a yoga class. | Yoga dersine yazıldım.
    log in | giriş yapmak (hesaba) | I can't log in to my account. | Hesabıma giriş yapamıyorum.
    log out | çıkış yapmak (hesaptan) | Don't forget to log out. | Çıkış yapmayı unutma.
    set up | kurmak, ayarlamak | Can you help me set up my new phone? | Yeni telefonumu kurmama yardım eder misin?
    back up | yedeklemek | Back up your files. | Dosyalarını yedekle.
    look up | (sözlükte, internette) bakmak | Look it up online. | İnternetten bak.
    print out | çıktısını almak | Can you print out the ticket? | Biletin çıktısını alabilir misin?
    write down | not almak, yazmak | Write down my number. | Numaramı yaz.
    hand in | teslim etmek | Hand in your homework by Friday. | Ödevini cumaya kadar teslim et.
    go over | gözden geçirmek | Let's go over the plan again. | Planın üzerinden tekrar geçelim.
    carry on | devam etmek | Carry on, I'm listening. | Devam et, dinliyorum.
    work out | çözmek / spor yapmak | It'll work out, don't worry. | Bir şekilde olur, merak etme.
    deal with | ilgilenmek, başa çıkmak | I'll deal with it tomorrow. | Yarın onunla ilgilenirim.
    get back to | geri dönüş yapmak | I'll get back to you on that. | Bu konuda sana dönüş yaparım.
    keep up | yetişmek, ayak uydurmak | Slow down, I can't keep up. | Yavaşla, yetişemiyorum.
    catch up on | (geride kalanı) telafi etmek | I need to catch up on some work. | Biraz iş açığımı kapatmam lazım.
    put off | ertelemek | Stop putting it off. | Ertelemeyi bırak.
    call off | iptal etmek | They called off the meeting. | Toplantıyı iptal ettiler.
    take over | devralmak | Can you take over for an hour? | Bir saatliğine devralabilir misin?
    take part in | katılmak | I took part in a competition. | Bir yarışmaya katıldım.
    run a business | iş yeri işletmek | She runs a small business. | Küçük bir işletme yürütüyor.
    work from home | evden çalışmak | I work from home on Fridays. | Cuma günleri evden çalışırım.
    take notes | not almak | Take notes during the lecture. | Ders sırasında not al.
    meet a deadline | son tarihe yetiştirmek | We need to meet the deadline. | Son tarihe yetiştirmemiz lazım.
    get the hang of | alışmak, eline yatmak | You'll get the hang of it. | Zamanla eline yatar.
    by heart | ezbere | I know this song by heart. | Bu şarkıyı ezbere biliyorum.
    in charge of | -den sorumlu | Who's in charge of this project? | Bu projeden kim sorumlu?
    out of order | bozuk, çalışmıyor | The elevator is out of order. | Asansör bozuk.
    up to date | güncel | Keep your software up to date. | Yazılımını güncel tut.
    out of date | eski, güncel olmayan | This map is out of date. | Bu harita eskimiş.
    on the way | yolda | I'm on the way! | Yoldayım!
    in a meeting | toplantıda | Sorry, I was in a meeting. | Kusura bakma, toplantıdaydım.
    on vacation | tatilde | She's on vacation until Monday. | Pazartesiye kadar tatilde.

    # Kalıplar: yolculuk ve şehir
    get on | binmek (otobüs, tren) | Get on the bus. | Otobüse bin.
    get off | inmek (otobüs, tren) | Get off at the next stop. | Bir sonraki durakta in.
    get in | binmek (araba) / girmek | Get in the car! | Arabaya bin!
    get out | çıkmak, inmek | Get out of the car. | Arabadan in.
    check in | giriş yapmak (otel, uçuş) | We checked in at the hotel. | Otele giriş yaptık.
    check out | çıkış yapmak / göz atmak | Check out this video! | Şu videoya bir bak!
    take off | havalanmak / çıkarmak (kıyafet) | The plane took off on time. | Uçak zamanında kalktı.
    set off | yola çıkmak | We set off early in the morning. | Sabah erkenden yola çıktık.
    get lost | kaybolmak / defol | We got lost in the old town. | Eski şehirde kaybolduk.
    look around | etrafa bakmak, gezinmek | We're just looking around. | Sadece bakınıyoruz.
    look for | aramak | I'm looking for the station. | İstasyonu arıyorum.
    go back | geri dönmek | Let's go back home. | Eve geri dönelim.
    come back | geri gelmek | When are you coming back? | Ne zaman geri geliyorsun?
    get back | geri dönmek (varmak) | What time did you get back? | Saat kaçta döndün?
    get home | eve varmak | Text me when you get home. | Eve varınca mesaj at.
    give someone a ride | birini arabayla bırakmak | Can you give me a ride? | Beni bırakabilir misin?
    pull over | kenara çekmek | Pull over here, please. | Burada kenara çekin lütfen.
    slow down | yavaşlamak | Slow down, you're driving too fast. | Yavaşla, çok hızlı sürüyorsun.
    speed up | hızlanmak | Can you speed up a bit? | Biraz hızlanabilir misin?
    break down | bozulmak (araç) / yıkılmak | Our car broke down on the highway. | Arabamız otoyolda bozuldu.
    traffic jam | trafik sıkışıklığı | We were stuck in a traffic jam. | Trafik sıkışıklığında kaldık.
    rush hour | iş çıkış saati, yoğun saat | Avoid the metro at rush hour. | Yoğun saatte metroya binme.
    round trip | gidiş dönüş | A round trip ticket, please. | Gidiş dönüş bir bilet lütfen.
    one way | tek yön | It's a one way street. | Tek yönlü bir sokak.
    on foot | yürüyerek | It's ten minutes on foot. | Yürüyerek on dakika.
    next to | yanında | The bank is next to the pharmacy. | Banka eczanenin yanında.
    in front of | önünde | I'll wait in front of the cinema. | Sinemanın önünde beklerim.
    far from | -den uzak | It's not far from here. | Buradan uzak değil.
    close to | -e yakın | We live close to the sea. | Denize yakın oturuyoruz.

    # Kalıplar: duygu ve durum
    calm down | sakinleşmek | Calm down, it's okay. | Sakin ol, sorun yok.
    cheer up | neşelenmek | Cheer up! It's not the end of the world. | Neşelen! Dünyanın sonu değil.
    freak out | panik yapmak, çıldırmak | Don't freak out, it's just a spider. | Panik yapma, sadece bir örümcek.
    give up | pes etmek, bırakmak | Don't give up! | Pes etme!
    hold on | beklemek / sıkı tutunmak | Hold on, I'll be right back. | Bekle, hemen dönüyorum.
    look forward to | dört gözle beklemek | I'm looking forward to the weekend. | Hafta sonunu dört gözle bekliyorum.
    get over | atlatmak | It took me months to get over it. | Atlatmam aylar sürdü.
    get used to | alışmak | You'll get used to it. | Alışırsın.
    be used to | alışkın olmak | I'm used to waking up early. | Erken kalkmaya alışkınım.
    feel like | canı istemek | I feel like pizza tonight. | Bu akşam canım pizza istiyor.
    can't stand | dayanamamak | I can't stand this heat. | Bu sıcağa dayanamıyorum.
    be into | -e meraklı olmak | I'm really into video games. | Video oyunlarına çok meraklıyım.
    be fed up with | -den bıkmak | I'm fed up with this job. | Bu işten bıktım.
    be worried about | -den endişelenmek | I'm worried about my dad. | Babam için endişeleniyorum.
    be afraid of | -den korkmak | She's afraid of dogs. | Köpeklerden korkuyor.
    be proud of | -le gurur duymak | I'm proud of you. | Seninle gurur duyuyorum.
    be good at | -de iyi olmak | She's good at math. | Matematikte iyi.
    be bad at | -de kötü olmak | I'm bad at remembering names. | İsimleri hatırlamakta kötüyüm.
    be about to | -mek üzere olmak | I was about to call you. | Tam seni arayacaktım.
    be supposed to | -mesi gerekmek, beklenmek | You're supposed to be in bed. | Senin yatakta olman gerekiyordu.
    have to | zorunda olmak | I have to go now. | Şimdi gitmem lazım.
    had better | -se iyi olur | You'd better hurry. | Acele etsen iyi olur.
    would rather | tercih etmek | I'd rather stay in tonight. | Bu akşam evde kalmayı tercih ederim.
    used to | eskiden -erdi | I used to live in Ankara. | Eskiden Ankara'da yaşardım.
    in a good mood | keyfi yerinde | You're in a good mood today. | Bugün keyfin yerinde.
    in a bad mood | keyifsiz, morali bozuk | He's in a bad mood. | Morali bozuk.
    out of breath | nefes nefese | I'm out of breath after the stairs. | Merdivenlerden sonra nefes nefese kaldım.
    under the weather | keyifsiz, biraz hasta | I'm feeling a bit under the weather. | Biraz keyifsizim.
    in shape | formda | I want to get in shape. | Forma girmek istiyorum.
    get better | iyileşmek, düzelmek | I hope you get better soon. | Umarım yakında iyileşirsin.
    get worse | kötüleşmek | The pain is getting worse. | Ağrı kötüleşiyor.
    get sick | hastalanmak | I always get sick in winter. | Kışın hep hastalanırım.
    get tired | yorulmak | I get tired easily. | Çabuk yorulurum.
    get angry | sinirlenmek | Don't get angry with me. | Bana sinirlenme.
    get married | evlenmek | They got married in June. | Haziranda evlendiler.
    get ready | hazırlanmak | Get ready, we leave in ten minutes. | Hazırlan, on dakikaya çıkıyoruz.
    take it easy | sakin ol, kafana takma | Take it easy, man. | Sakin ol dostum.
    take your time | acele etme | Take your time, there's no rush. | Acele etme, acil değil.
    take a break | mola vermek | Let's take a break. | Mola verelim.
    take a look | bir bakmak | Let me take a look. | Bir bakayım.
    take a picture | fotoğraf çekmek | Can you take a picture of us? | Bizim bir fotoğrafımızı çeker misin?
    take place | gerçekleşmek, olmak | The concert takes place in May. | Konser mayısta gerçekleşiyor.
    have fun | eğlenmek | Have fun at the party! | Partide iyi eğlenceler!
    have a good time | iyi vakit geçirmek | Did you have a good time? | İyi vakit geçirdin mi?
    have no idea | hiç fikri olmamak | I have no idea where he is. | Nerede olduğu hakkında hiçbir fikrim yok.
    lose your temper | kendini kaybetmek, öfkelenmek | He lost his temper and shouted. | Kendini kaybedip bağırdı.
    lose weight | kilo vermek | I want to lose weight. | Kilo vermek istiyorum.
    put on weight | kilo almak | I put on weight during the holidays. | Tatilde kilo aldım.
    burst into tears | gözyaşlarına boğulmak | She burst into tears. | Gözyaşlarına boğuldu.
    run into | rastlamak | I ran into an old friend today. | Bugün eski bir arkadaşıma rastladım.
    come across | rastlamak, denk gelmek | I came across this video online. | İnternette bu videoya denk geldim.
    come up with | (fikir) bulmak | She came up with a great plan. | Harika bir plan buldu.
    end up | sonunda -mek, kendini bulmak | We ended up staying all night. | Sonunda bütün gece kaldık.
    turn out | ortaya çıkmak, sonuçlanmak | It turned out he was right. | Haklı olduğu ortaya çıktı.
    go on | devam etmek / olmak | What's going on? | Neler oluyor?
    come on in | buyur içeri | Come on in, make yourself at home. | Buyur içeri, kendi evin gibi rahat ol.
    go ahead | buyur, devam et | Go ahead, ask me anything. | Buyur, bana istediğini sor.
    watch out | dikkat et | Watch out! There's a car! | Dikkat et! Araba var!
    look out | dikkat et | Look out, it's slippery. | Dikkat et, kaygan.
    hurry up | acele etmek | Hurry up, the movie is starting! | Acele et, film başlıyor!
    shut up | sus, kapa çeneni | Oh, shut up! | Ah, kes sesini!
    keep going | devam etmek | Don't stop, keep going! | Durma, devam et!
    keep an eye on | göz kulak olmak | Keep an eye on my bag. | Çantama göz kulak ol.
    get rid of | kurtulmak, atmak | I need to get rid of these old clothes. | Bu eski kıyafetlerden kurtulmam lazım.
    throw away | atmak (çöpe) | Don't throw that away! | Onu atma!
    give back | geri vermek | Give me back my phone. | Telefonumu geri ver.
    give away | bedavaya vermek / ele vermek | They're giving away free tickets. | Bedava bilet dağıtıyorlar.
    try out | denemek | I want to try out the new app. | Yeni uygulamayı denemek istiyorum.
    sort out | halletmek, düzene sokmak | Let's sort this out. | Bunu halledelim.
    mess up | berbat etmek | I really messed up this time. | Bu sefer gerçekten berbat ettim.
    run away | kaçmak | The dog ran away. | Köpek kaçtı.
    grow up | büyümek | I grew up in a small town. | Küçük bir kasabada büyüdüm.
    move in | taşınmak (bir eve) | When are you moving in? | Ne zaman taşınıyorsun?
    move out | evden taşınmak | I moved out when I was eighteen. | On sekizimde evden ayrıldım.
    pass away | vefat etmek | His grandmother passed away last year. | Büyükannesi geçen yıl vefat etti.
    """
}
