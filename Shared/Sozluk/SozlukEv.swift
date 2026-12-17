import Foundation

/// Sözlük 1: ev, günlük rutin, yemek, alışveriş, para ve giyim.
/// Biçim: `ingilizce | türkçe | örnek | örneğin türkçesi`. Kaynak ve kurallar: WordList.swift.
extension WordList {
    static let homeText = """
    # Ev ve günlük rutin
    apartment | daire | We rent a small apartment downtown. | Şehir merkezinde küçük bir daire kiralıyoruz.
    rent | kira, kiralamak | The rent is due on the first. | Kira ayın birinde ödenecek.
    furniture | mobilya | We need new furniture for the living room. | Oturma odası için yeni mobilyaya ihtiyacımız var.
    carpet | halı | Take your shoes off, it's a new carpet. | Ayakkabılarını çıkar, halı yeni.
    curtain | perde | Can you close the curtains? | Perdeleri kapatır mısın?
    mirror | ayna | She checked her hair in the mirror. | Saçını aynada kontrol etti.
    roof | çatı | The roof is leaking again. | Çatı yine akıtıyor.
    stair | merdiven basamağı | Watch the stairs, they're slippery. | Merdivenlere dikkat et, kaygan.
    fence | çit | The dog jumped over the fence. | Köpek çitin üstünden atladı.
    gate | bahçe kapısı, kapı | Close the gate behind you. | Arkandan kapıyı kapat.
    lock | kilit, kilitlemek | Did you lock the door? | Kapıyı kilitledin mi?
    key | anahtar | I can't find my keys anywhere. | Anahtarlarımı hiçbir yerde bulamıyorum.
    alarm | alarm, çalar saat | My alarm didn't go off this morning. | Bu sabah alarmım çalmadı.
    bin | çöp kutusu | Throw it in the bin. | Onu çöpe at.
    trash | çöp | Can you take out the trash? | Çöpü çıkarır mısın?
    laundry | çamaşır | I have to do the laundry tonight. | Bu akşam çamaşır yıkamam lazım.
    fridge | buzdolabı | There's some juice in the fridge. | Buzdolabında biraz meyve suyu var.
    oven | fırın (mutfak) | Put the pizza in the oven. | Pizzayı fırına koy.
    sink | lavabo, evye / batmak | The sink is full of dishes. | Lavabo bulaşık dolu.
    shelf | raf | Put the books on the top shelf. | Kitapları en üst rafa koy.
    drawer | çekmece | The scissors are in the top drawer. | Makas üst çekmecede.
    pillow | yastık | I need a softer pillow. | Daha yumuşak bir yastığa ihtiyacım var.
    blanket | battaniye | It's cold, grab a blanket. | Hava soğuk, bir battaniye al.
    towel | havlu | Can I borrow a towel? | Bir havlu ödünç alabilir miyim?
    neighbor | komşu | Our neighbors are really noisy. | Komşularımız gerçekten gürültücü.
    household | ev halkı, evle ilgili | Household chores take forever. | Ev işleri bitmek bilmiyor.
    domestic | ev içi, yurt içi | Domestic flights are cheaper. | İç hat uçuşları daha ucuz.
    routine | rutin, alışkanlık | Exercise is part of my morning routine. | Spor sabah rutinimin bir parçası.
    habit | alışkanlık | Biting your nails is a bad habit. | Tırnak yemek kötü bir alışkanlık.
    chore | ev işi, angarya | I hate doing chores on Sunday. | Pazar günü ev işi yapmaktan nefret ediyorum.
    tidy | derli toplu, toplamak | Keep your room tidy. | Odanı derli toplu tut.
    mess | dağınıklık, karmaşa | Sorry about the mess. | Dağınıklık için kusura bakma.
    dust | toz | The shelves are covered in dust. | Raflar toz içinde.
    sweep | süpürmek (süpürgeyle) | I'll sweep the kitchen floor. | Mutfak yerini ben süpürürüm.
    wipe | silmek | Wipe the table, please. | Masayı siler misin lütfen.
    fold | katlamak | Help me fold the clothes. | Kıyafetleri katlamama yardım et.
    hang | asmak | Hang your coat by the door. | Montunu kapının yanına as.
    repair | tamir, onarmak | The washing machine needs repair. | Çamaşır makinesinin tamire ihtiyacı var.
    fix | tamir etmek, düzeltmek | Can you fix my bike? | Bisikletimi tamir edebilir misin?
    switch | düğme, şalter / değiştirmek | Where's the light switch? | Işık düğmesi nerede?
    plug | fiş, prize takmak | Is the charger plugged in? | Şarj aleti prize takılı mı?
    wire | kablo, tel | Don't touch that wire. | O kabloya dokunma.
    pipe | boru | A pipe burst in the bathroom. | Banyoda bir boru patladı.
    heat | ısı, ısıtmak | Turn up the heat, I'm freezing. | Kaloriferi aç, donuyorum.
    electricity | elektrik | The electricity went out last night. | Dün gece elektrikler kesildi.
    bill | fatura, hesap | The electricity bill is huge this month. | Bu ay elektrik faturası çok yüksek.
    wake | uyanmak, uyandırmak | Don't wake the baby. | Bebeği uyandırma.
    nap | şekerleme, kısa uyku | I'm going to take a quick nap. | Kısa bir şekerleme yapacağım.
    shower | duş | I'll take a shower and then we can go. | Bir duş alayım, sonra çıkabiliriz.
    brush | fırça, fırçalamak | Brush your teeth before bed. | Yatmadan önce dişlerini fırçala.
    pack | toplamak (bavul), paket | Have you packed your bag yet? | Çantanı topladın mı?
    shade | gölge, abajur | Let's sit in the shade. | Gölgede oturalım.
    candle | mum | We lit a few candles. | Birkaç mum yaktık.
    pot | tencere, saksı | Put the pot on the stove. | Tencereyi ocağa koy.
    plate | tabak | Pass me a plate, please. | Bana bir tabak uzatır mısın.
    pan | tava | Heat some oil in a pan. | Tavada biraz yağ ısıt.
    bowl | kase | I had a bowl of soup. | Bir kase çorba içtim.
    knife | bıçak | Be careful, that knife is sharp. | Dikkat et, o bıçak keskin.
    spoon | kaşık | I need a spoon for my yogurt. | Yoğurdum için bir kaşığa ihtiyacım var.

    # Yemek ve mutfak
    meal | öğün, yemek | Breakfast is the most important meal. | Kahvaltı en önemli öğündür.
    snack | atıştırmalık | I'm hungry. Do we have any snacks? | Acıktım. Atıştırmalık bir şey var mı?
    recipe | yemek tarifi | This is my grandmother's recipe. | Bu anneannemin tarifi.
    ingredient | malzeme (yemek) | You only need four ingredients. | Sadece dört malzemeye ihtiyacın var.
    cook | pişirmek, aşçı | Who's cooking tonight? | Bu akşam yemeği kim pişiriyor?
    boil | kaynatmak, haşlamak | Boil the pasta for ten minutes. | Makarnayı on dakika haşla.
    fry | kızartmak | She fried some eggs for breakfast. | Kahvaltı için yumurta kızarttı.
    bake | fırında pişirmek | We baked a cake for his birthday. | Doğum günü için kek yaptık.
    slice | dilim, dilimlemek | Can I have another slice of pizza? | Bir dilim pizza daha alabilir miyim?
    pour | dökmek, koymak (sıvı) | Can you pour me some water? | Bana biraz su koyar mısın?
    mix | karıştırmak, karışım | Mix the flour and the sugar. | Unu ve şekeri karıştır.
    taste | tat, tadına bakmak | This soup tastes amazing. | Bu çorbanın tadı harika.
    flavor | lezzet, aroma | What flavor of ice cream do you want? | Hangi aromalı dondurma istersin?
    delicious | çok lezzetli | Thanks, dinner was delicious. | Teşekkürler, yemek çok lezzetliydi.
    raw | çiğ, işlenmemiş | Don't eat raw chicken. | Çiğ tavuk yeme.
    fresh | taze | These vegetables are really fresh. | Bu sebzeler gerçekten taze.
    salt | tuz | It needs a bit more salt. | Biraz daha tuz lazım.
    pepper | biber, karabiber | Pass the salt and pepper, please. | Tuzu ve biberi uzatır mısın.
    oil | yağ, petrol | Fry the onions in a little oil. | Soğanları biraz yağda kavur.
    butter | tereyağı | I like toast with butter. | Tereyağlı kızarmış ekmeği severim.
    flour | un | We're out of flour. | Unumuz bitti.
    grain | tahıl, tane | Rice is the main grain here. | Burada ana tahıl pirinç.
    beer | bira | Let's grab a beer after work. | İşten sonra bir bira içelim.
    wine | şarap | Red or white wine? | Kırmızı mı beyaz şarap mı?
    alcohol | alkol | I don't drink alcohol. | Alkol kullanmam.
    diet | beslenme, diyet | I'm on a diet this month. | Bu ay diyetteyim.
    hungry | aç | I'm starving. When do we eat? | Açlıktan ölüyorum. Ne zaman yiyoruz?
    thirsty | susamış | I'm thirsty. Is there any water? | Susadım. Su var mı?
    full | tok, dolu | No dessert for me, I'm full. | Bana tatlı yok, doydum.
    menu | menü | Could we see the menu, please? | Menüyü görebilir miyiz lütfen?
    order | sipariş, sipariş vermek / düzen | Are you ready to order? | Sipariş vermeye hazır mısınız?
    tip | bahşiş / ipucu | Did you leave a tip? | Bahşiş bıraktın mı?
    bite | ısırmak, lokma | Can I have a bite? | Bir lokma alabilir miyim?
    chew | çiğnemek | Chew your food slowly. | Yemeğini yavaş çiğne.
    swallow | yutmak | It hurts when I swallow. | Yutkununca acıyor.
    feed | beslemek, yemek vermek | Did you feed the cat? | Kediyi besledin mi?
    leftover | artık yemek | We'll have the leftovers for lunch. | Öğlen artan yemeği yeriz.
    vegetarian | vejetaryen | Is there a vegetarian option? | Vejetaryen bir seçenek var mı?
    takeaway | paket servis | Let's just get a takeaway tonight. | Bu akşam paket servis söyleyelim.

    # Alışveriş
    shop | dükkân, alışveriş yapmak | I'm going to the shop. Need anything? | Markete gidiyorum. Bir şey lazım mı?
    store | mağaza / saklamak | The store closes at nine. | Mağaza dokuzda kapanıyor.
    grocery | market alışverişi, bakkal | I need to do some grocery shopping. | Biraz market alışverişi yapmam lazım.
    customer | müşteri | The customer is always right. | Müşteri her zaman haklıdır.
    purchase | satın alma, satın almak | Keep the receipt for your purchase. | Alışverişinin fişini sakla.
    receipt | fiş, makbuz | Do you need a receipt? | Fiş ister misiniz?
    refund | para iadesi | Can I get a refund for this? | Bunun parasını geri alabilir miyim?
    exchange | değiştirmek, takas | Can I exchange this for a bigger size? | Bunu daha büyük bedenle değiştirebilir miyim?
    discount | indirim | Is there a student discount? | Öğrenci indirimi var mı?
    sale | indirim, satış | These shoes were on sale. | Bu ayakkabılar indirimdeydi.
    deal | fırsat, anlaşma | That's a really good deal. | Bu gerçekten iyi bir fırsat.
    bargain | kelepir, pazarlık | Only ten dollars? What a bargain! | Sadece on dolar mı? Kelepir!
    brand | marka | What brand is your phone? | Telefonun hangi marka?
    product | ürün | This product is made in Italy. | Bu ürün İtalya'da üretilmiş.
    quality | kalite | The quality is much better. | Kalitesi çok daha iyi.
    item | ürün, parça, madde | I bought a few items online. | İnternetten birkaç ürün aldım.
    package | paket, koli | A package came for you today. | Bugün sana bir paket geldi.
    delivery | teslimat | Delivery takes three days. | Teslimat üç gün sürüyor.
    deliver | teslim etmek, getirmek | They deliver until midnight. | Gece yarısına kadar teslimat yapıyorlar.
    stock | stok, mevcut | Sorry, it's out of stock. | Üzgünüm, stokta yok.
    queue | sıra, kuyruk | There's a long queue at the checkout. | Kasada uzun bir sıra var.
    cart | alışveriş sepeti, araba | I left something in my cart. | Sepette bir şey unuttum.
    bag | çanta, poşet | Do you need a bag? | Poşet ister misiniz?
    luxury | lüks | A watch like that is a luxury. | Öyle bir saat lüks.
    cheap | ucuz | It was cheap, but it works. | Ucuzdu ama çalışıyor.
    expensive | pahalı | Everything here is so expensive. | Burada her şey çok pahalı.
    worth | değer, değmek | Is it worth the money? | Parasına değer mi?
    valuable | değerli | Don't leave valuable things in the car. | Arabada değerli eşya bırakma.

    # Para
    cash | nakit | Do you take cash? | Nakit alıyor musunuz?
    coin | bozuk para | I need coins for the machine. | Makine için bozuk para lazım.
    cent | sent, kuruş | It costs ninety-nine cents. | Doksan dokuz sent.
    change | para üstü, bozukluk / değişmek | Keep the change. | Üstü kalsın.
    credit | kredi | Can I pay by credit card? | Kredi kartıyla ödeyebilir miyim?
    debt | borç | He's trying to pay off his debt. | Borcunu kapatmaya çalışıyor.
    loan | kredi, borç | We took out a loan for the car. | Araba için kredi çektik.
    lend | ödünç vermek | Can you lend me ten bucks? | Bana on dolar borç verebilir misin?
    borrow | ödünç almak | Can I borrow your charger? | Şarj aletini ödünç alabilir miyim?
    owe | borçlu olmak | How much do I owe you? | Sana ne kadar borcum var?
    afford | (parası) yetmek | I can't afford a new car right now. | Şu an yeni bir arabaya param yetmez.
    budget | bütçe | We're on a tight budget. | Bütçemiz kısıtlı.
    cost | maliyet, tutmak | How much does it cost? | Ne kadar tutuyor?
    fee | ücret, harç | There's a small fee for delivery. | Teslimat için küçük bir ücret var.
    price | fiyat | The price went up again. | Fiyat yine arttı.
    payment | ödeme | The payment didn't go through. | Ödeme gerçekleşmedi.
    salary | maaş | When do we get our salary? | Maaşımızı ne zaman alıyoruz?
    wage | ücret, yevmiye | The minimum wage went up this year. | Asgari ücret bu yıl arttı.
    income | gelir | Half my income goes on rent. | Gelirimin yarısı kiraya gidiyor.
    expense | masraf, gider | Keep track of your expenses. | Masraflarını takip et.
    earn | kazanmak (para) | She earns a lot more than me. | Benden çok daha fazla kazanıyor.
    save | biriktirmek / kurtarmak / kaydetmek | I'm saving for a new laptop. | Yeni bir dizüstü için para biriktiriyorum.
    spend | harcamak, geçirmek | I spent too much this month. | Bu ay çok fazla harcadım.
    waste | israf, boşa harcamak | Don't waste your money on that. | Paranı buna harcama.
    bank | banka | I need to go to the bank. | Bankaya gitmem lazım.
    account | hesap | I opened a new bank account. | Yeni bir banka hesabı açtım.
    tax | vergi | Is tax included in the price? | Vergi fiyata dahil mi?
    insurance | sigorta | Does your insurance cover this? | Sigortan bunu karşılıyor mu?
    pension | emekli maaşı | My dad lives on his pension. | Babam emekli maaşıyla geçiniyor.
    wealth | servet, zenginlik | Wealth doesn't buy happiness. | Zenginlik mutluluğu satın almaz.
    wealthy | zengin, varlıklı | They live in a wealthy area. | Varlıklı bir semtte oturuyorlar.
    poverty | yoksulluk | Many families live in poverty. | Pek çok aile yoksulluk içinde yaşıyor.
    currency | para birimi, döviz | What currency do they use there? | Orada hangi para birimini kullanıyorlar?
    profit | kâr | The shop made a small profit. | Dükkân az bir kâr etti.
    invest | yatırım yapmak | He invested all his savings. | Bütün birikimini yatırıma koydu.
    finance | finans, maliye | She works in finance. | Finans sektöründe çalışıyor.
    financial | mali, parasal | They're having financial problems. | Maddi sorunlar yaşıyorlar.
    fortune | servet / şans | That car must have cost a fortune. | O araba bir servete mal olmuştur.

    # Giyim ve görünüm
    clothing | giyim, kıyafet | Bring warm clothing. | Sıcak tutan kıyafetler getir.
    outfit | kıyafet (takım) | I love your outfit! | Kıyafetine bayıldım!
    suit | takım elbise / yakışmak | That color really suits you. | O renk sana gerçekten yakışıyor.
    fit | uymak (beden), formda | These jeans don't fit anymore. | Bu kot artık olmuyor.
    size | beden, boyut | What size do you wear? | Kaç beden giyiyorsun?
    boot | bot, çizme | I need new winter boots. | Yeni kış botlarına ihtiyacım var.
    belt | kemer | These pants need a belt. | Bu pantolona kemer lazım.
    sleeve | kol (giysi) | Roll up your sleeves. | Kollarını sıva.
    pocket | cep | Check your pockets before washing. | Yıkamadan önce ceplerini kontrol et.
    uniform | üniforma | Do you have to wear a uniform? | Üniforma giymek zorunda mısın?
    leather | deri | It's a real leather jacket. | Bu gerçek deri bir ceket.
    wool | yün | This sweater is made of wool. | Bu kazak yünden.
    fashion | moda | She's really into fashion. | Modaya çok meraklı.
    style | tarz, stil | I like your style. | Tarzını beğendim.
    fancy | süslü, şık / canı istemek | We went to a fancy restaurant. | Şık bir restorana gittik.
    casual | günlük, rahat | It's a casual party, just wear jeans. | Rahat bir parti, kot giy yeter.
    wear | giymek, takmak | What are you wearing tonight? | Bu akşam ne giyiyorsun?
    tie | kravat / bağlamak | Tie your shoelaces. | Ayakkabı bağcıklarını bağla.
    wrap | sarmak, paketlemek | Can you gift-wrap it? | Hediye paketi yapabilir misiniz?
    """
}
