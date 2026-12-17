import Foundation

/// Sözlük 5: günlük hayatta en sık geçen genel fiiller.
/// Biçim: `ingilizce | türkçe | örnek | örneğin türkçesi`. Kaynak ve kurallar: WordList.swift.
extension WordList {
    static let verbsText = """
    # Fiiller: düşünmek, bilmek, karar vermek
    understand | anlamak | I don't understand the question. | Soruyu anlamıyorum.
    realize | fark etmek | I didn't realize it was so late. | Bu kadar geç olduğunu fark etmemişim.
    recognize | tanımak | I didn't recognize you with short hair! | Kısa saçla seni tanıyamadım!
    notice | fark etmek | Did you notice anything strange? | Tuhaf bir şey fark ettin mi?
    remind | hatırlatmak | Remind me to call my mom. | Annemi aramamı hatırlat.
    recall | hatırlamak | I can't recall his name. | Adını hatırlayamıyorum.
    suppose | varsaymak, sanmak | I suppose you're right. | Sanırım haklısın.
    assume | varsaymak | Don't assume anything. | Hiçbir şeyi varsayma.
    expect | beklemek (olmasını) | I didn't expect to see you here. | Seni burada görmeyi beklemiyordum.
    wonder | merak etmek | I wonder what she's doing now. | Şu an ne yapıyor merak ediyorum.
    doubt | şüphe, şüphe etmek | I doubt he'll come. | Geleceğinden şüpheliyim.
    suspect | şüphelenmek, şüpheli | I suspect he's lying. | Yalan söylediğinden şüpheleniyorum.
    consider | düşünmek, göz önünde bulundurmak | Have you considered moving abroad? | Yurt dışına taşınmayı düşündün mü?
    decide | karar vermek | I can't decide what to wear. | Ne giyeceğime karar veremiyorum.
    decision | karar | It was a tough decision. | Zor bir karardı.
    choose | seçmek | Choose whatever you like. | Ne istersen seç.
    choice | seçim, tercih | You have no choice. | Başka seçeneğin yok.
    select | seçmek | Select a language from the list. | Listeden bir dil seç.
    prefer | tercih etmek | I prefer tea to coffee. | Çayı kahveye tercih ederim.
    intend | niyet etmek | I didn't intend to hurt you. | Seni incitmek istememiştim.
    guess | tahmin etmek | Guess who I saw today! | Bil bakalım bugün kimi gördüm!
    predict | tahmin etmek, öngörmek | Nobody could predict the result. | Kimse sonucu tahmin edemezdi.
    estimate | tahmin, tahmin etmek | It's only a rough estimate. | Sadece kaba bir tahmin.
    calculate | hesaplamak | Let me calculate the total. | Toplamı hesaplayayım.
    count | saymak | Count to ten. | Ona kadar say.
    measure | ölçmek, önlem | Measure the window before you buy curtains. | Perde almadan önce pencereyi ölç.
    compare | karşılaştırmak | Don't compare yourself to others. | Kendini başkalarıyla kıyaslama.
    judge | yargılamak, hakem | Don't judge people by their looks. | İnsanları görünüşlerine göre yargılama.
    believe | inanmak | I can't believe it! | İnanamıyorum!
    imagine | hayal etmek | Imagine living by the sea. | Deniz kenarında yaşadığını hayal et.
    forget | unutmak | Don't forget your keys. | Anahtarlarını unutma.
    ignore | görmezden gelmek | Just ignore him. | Onu görmezden gel.
    focus | odaklanmak | I need to focus on my work. | İşime odaklanmam lazım.
    identify | tanımlamak, teşhis etmek | Can you identify the man in the photo? | Fotoğraftaki adamı teşhis edebilir misin?
    discover | keşfetmek | I discovered a great new café. | Harika yeni bir kafe keşfettim.
    explore | keşfetmek, gezmek | Let's explore the old town. | Eski şehri gezelim.
    investigate | soruşturmak, araştırmak | The police are investigating. | Polis soruşturuyor.
    examine | incelemek, muayene etmek | The doctor examined my leg. | Doktor bacağımı muayene etti.
    observe | gözlemlemek | Just sit and observe. | Sadece otur ve gözlemle.
    check | kontrol etmek | Check your answers. | Cevaplarını kontrol et.
    determine | belirlemek | We need to determine the cause. | Sebebini belirlememiz lazım.
    define | tanımlamak | How would you define success? | Başarıyı nasıl tanımlarsın?
    interpret | yorumlamak | How do you interpret this? | Bunu nasıl yorumluyorsun?
    evaluate | değerlendirmek | We'll evaluate the results next week. | Sonuçları gelecek hafta değerlendireceğiz.
    assess | değerlendirmek | They assessed the damage. | Hasarı değerlendirdiler.
    analyze | analiz etmek, çözümlemek | We need to analyze the data. | Verileri analiz etmemiz lazım.

    # Fiiller: konuşmak ve iletişim
    mention | bahsetmek | He didn't mention it. | Bundan bahsetmedi.
    suggest | önermek | What do you suggest? | Ne önerirsin?
    recommend | tavsiye etmek | Can you recommend a good restaurant? | İyi bir restoran tavsiye edebilir misin?
    advise | tavsiye etmek, öğüt vermek | I'd advise you to wait. | Beklemeni tavsiye ederim.
    advice | tavsiye, öğüt | Can I give you some advice? | Sana bir tavsiye verebilir miyim?
    warn | uyarmak | I warned you! | Seni uyarmıştım!
    complain | şikâyet etmek | Stop complaining. | Şikâyet etmeyi bırak.
    complaint | şikâyet | I want to make a complaint. | Şikâyette bulunmak istiyorum.
    admit | itiraf etmek, kabul etmek | Admit it, you were wrong. | Kabul et, yanılıyordun.
    deny | inkâr etmek | He denied everything. | Her şeyi inkâr etti.
    insist | ısrar etmek | Okay, if you insist. | Tamam, ısrar ediyorsan.
    claim | iddia etmek, talep | She claims she saw a ghost. | Bir hayalet gördüğünü iddia ediyor.
    announce | duyurmak, ilan etmek | They announced their engagement. | Nişanlandıklarını duyurdular.
    declare | beyan etmek, ilan etmek | Do you have anything to declare? | Beyan edecek bir şeyiniz var mı?
    express | ifade etmek | It's hard to express how I feel. | Nasıl hissettiğimi ifade etmek zor.
    describe | tarif etmek, betimlemek | Can you describe the man? | Adamı tarif edebilir misin?
    discuss | tartışmak, konuşmak | Let's discuss it tomorrow. | Yarın konuşalım.
    discussion | tartışma, görüşme | We had a long discussion. | Uzun bir görüşme yaptık.
    debate | tartışma, münazara | There's a big debate about it. | Bu konuda büyük bir tartışma var.
    communicate | iletişim kurmak | We communicate mostly by text. | Çoğunlukla mesajla iletişim kuruyoruz.
    communication | iletişim | Communication is key. | İletişim çok önemli.
    contact | iletişim, iletişime geçmek | I'll contact you next week. | Gelecek hafta seninle iletişime geçerim.
    inform | bilgilendirmek | Please inform us of any changes. | Lütfen değişiklikleri bize bildirin.
    remark | yorum, söz | That was a rude remark. | Kaba bir yorumdu.
    quote | alıntı, alıntı yapmak / fiyat teklifi | Can I quote you on that? | Bunu senin sözün olarak aktarabilir miyim?
    swear | yemin etmek / küfretmek | I swear I didn't do it! | Yemin ederim ben yapmadım!
    chat | sohbet etmek | We chatted for hours. | Saatlerce sohbet ettik.
    refuse | reddetmek | He refused to help. | Yardım etmeyi reddetti.
    reject | reddetmek | They rejected my application. | Başvurumu reddettiler.
    accept | kabul etmek | I accept your apology. | Özrünü kabul ediyorum.
    approve | onaylamak | My boss approved the plan. | Patronum planı onayladı.
    appreciate | takdir etmek, minnettar olmak | I really appreciate it. | Gerçekten minnettarım.
    thank | teşekkür etmek | I can't thank you enough. | Sana ne kadar teşekkür etsem az.
    greet | selamlamak, karşılamak | She greeted us at the door. | Bizi kapıda karşıladı.
    call | aramak, çağırmak | Call me later. | Sonra beni ara.
    answer | cevap, cevaplamak | Answer the phone! | Telefona bak!

    # Fiiller: yapmak ve hareket
    allow | izin vermek | Dogs aren't allowed inside. | Köpeklerin içeri girmesine izin yok.
    let | izin vermek, bırakmak | Let me help you. | Sana yardım edeyim.
    avoid | kaçınmak | Try to avoid the city center. | Şehir merkezinden kaçınmaya çalış.
    prevent | önlemek | Wash your hands to prevent infection. | Enfeksiyonu önlemek için ellerini yıka.
    protect | korumak | Sunscreen protects your skin. | Güneş kremi cildini korur.
    prepare | hazırlamak, hazırlanmak | I need to prepare for the meeting. | Toplantıya hazırlanmam lazım.
    arrange | ayarlamak, düzenlemek | I'll arrange a taxi for you. | Senin için bir taksi ayarlarım.
    attempt | denemek, girişim | He failed on his first attempt. | İlk denemesinde başarısız oldu.
    try | denemek, çalışmak | Try this cake. | Bu keki dene.
    continue | devam etmek | Please continue. | Lütfen devam edin.
    stop | durmak, durdurmak | Stop the car! | Arabayı durdur!
    finish | bitirmek | Did you finish your work? | İşini bitirdin mi?
    complete | tamamlamak, tam | The house is almost complete. | Ev neredeyse tamamlandı.
    create | yaratmak, oluşturmak | Create a new account. | Yeni bir hesap oluştur.
    develop | geliştirmek | They develop mobile games. | Mobil oyunlar geliştiriyorlar.
    build | inşa etmek | They're building a new hospital. | Yeni bir hastane inşa ediyorlar.
    construct | inşa etmek, kurmak | The bridge was constructed in 1990. | Köprü 1990'da inşa edildi.
    destroy | yok etmek, mahvetmek | The fire destroyed the house. | Yangın evi yok etti.
    damage | hasar, zarar vermek | The storm damaged the roof. | Fırtına çatıya zarar verdi.
    burn | yakmak, yanmak | I burned my hand. | Elimi yaktım.
    collapse | çökmek, yıkılmak | The old bridge collapsed. | Eski köprü çöktü.
    survive | hayatta kalmak | Everyone survived the crash. | Kazadan herkes sağ kurtuldu.
    rescue | kurtarmak | Firefighters rescued the cat. | İtfaiyeciler kediyi kurtardı.
    escape | kaçmak, kaçış | The prisoner escaped. | Mahkûm kaçtı.
    hide | saklanmak, saklamak | Where did you hide the keys? | Anahtarları nereye sakladın?
    reveal | ortaya çıkarmak, açıklamak | She revealed her secret. | Sırrını açıkladı.
    replace | değiştirmek, yerine koymak | We need to replace the battery. | Pili değiştirmemiz lazım.
    remove | çıkarmak, kaldırmak | Remove your shoes, please. | Ayakkabılarınızı çıkarın lütfen.
    add | eklemek | Add some sugar. | Biraz şeker ekle.
    include | içermek, dahil etmek | Breakfast is included. | Kahvaltı dahil.
    contain | içermek | Does this contain nuts? | Bunda fındık fıstık var mı?
    involve | içermek, dahil etmek | The job involves a lot of travel. | İş çok seyahat gerektiriyor.
    consist | oluşmak | The team consists of five people. | Ekip beş kişiden oluşuyor.
    combine | birleştirmek | Combine the two lists. | İki listeyi birleştir.
    divide | bölmek | Divide the cake into eight pieces. | Keki sekiz parçaya böl.
    split | bölmek, paylaşmak / ayrılmak | Let's split the bill. | Hesabı bölüşelim.
    separate | ayırmak, ayrı | Keep them separate. | Onları ayrı tut.
    join | katılmak | Do you want to join us? | Bize katılmak ister misin?
    attend | katılmak (etkinlik) | I can't attend the meeting. | Toplantıya katılamıyorum.
    participate | katılmak (yer almak) | Everyone has to participate. | Herkes katılmak zorunda.
    own | sahip olmak, kendi | Do you own a car? | Araban var mı?
    possess | sahip olmak | He possesses a rare talent. | Nadir bir yeteneğe sahip.
    gain | kazanmak, almak | I gained two kilos. | İki kilo aldım.
    obtain | elde etmek | Where did you obtain this information? | Bu bilgiyi nereden edindin?
    acquire | edinmek | He acquired a taste for coffee. | Kahveye alıştı.
    receive | almak (gelen) | Did you receive my message? | Mesajımı aldın mı?
    send | göndermek | Send me a photo. | Bana bir fotoğraf gönder.
    provide | sağlamak | The hotel provides free Wi-Fi. | Otel ücretsiz Wi-Fi sağlıyor.
    offer | teklif etmek, teklif | Can I offer you a drink? | Sana bir içecek ikram edebilir miyim?
    serve | servis etmek, hizmet etmek | Dinner is served at eight. | Akşam yemeği sekizde servis ediliyor.
    handle | başa çıkmak, halletmek | I can handle it. | Ben hallederim.
    solve | çözmek | We solved the problem. | Sorunu çözdük.
    solution | çözüm | There's always a solution. | Her zaman bir çözüm vardır.
    settle | yerleşmek / halletmek | Let's settle this now. | Bunu şimdi halledelim.
    resolve | çözmek, karara bağlamak | The issue was resolved quickly. | Sorun hızla çözüldü.
    maintain | sürdürmek, bakımını yapmak | It's hard to maintain an old car. | Eski bir arabanın bakımı zor.
    keep | tutmak, saklamak, devam etmek | Keep going! | Devam et!
    remain | kalmak | Please remain seated. | Lütfen oturmaya devam edin.
    stay | kalmak | Can you stay for dinner? | Akşam yemeğine kalabilir misin?
    leave | ayrılmak, bırakmak | Don't leave me here. | Beni burada bırakma.
    return | dönmek, iade etmek | I'll return the book tomorrow. | Kitabı yarın iade ederim.
    reach | ulaşmak, uzanmak | I can't reach the top shelf. | En üst rafa yetişemiyorum.
    approach | yaklaşmak, yaklaşım | A man approached me on the street. | Sokakta bir adam bana yaklaştı.
    enter | girmek | Knock before you enter. | Girmeden önce kapıyı çal.
    follow | takip etmek, izlemek | Follow me. | Beni takip et.
    lead | yol göstermek, liderlik etmek | You lead, I'll follow. | Sen önden git, ben takip ederim.
    accompany | eşlik etmek | Children must be accompanied by an adult. | Çocuklara bir yetişkin eşlik etmeli.
    gather | toplanmak, toplamak | We gathered around the fire. | Ateşin etrafında toplandık.
    collect | toplamak, koleksiyon yapmak | He collects old coins. | Eski paralar biriktiriyor.
    pick | seçmek / toplamak | Pick a card. | Bir kart seç.
    grab | kapmak, hızlıca almak | Grab your coat, let's go. | Montunu kap, gidelim.
    hold | tutmak | Hold my hand. | Elimi tut.
    carry | taşımak | Can you carry this bag? | Bu çantayı taşıyabilir misin?
    lift | kaldırmak, asansör | I can't lift this box. | Bu kutuyu kaldıramıyorum.
    drop | düşürmek, bırakmak | I dropped my phone. | Telefonumu düşürdüm.
    pull | çekmek | Pull the door, don't push. | Kapıyı çek, itme.
    push | itmek | Push the button. | Düğmeye bas.
    press | basmak, bastırmak | Press any key to continue. | Devam etmek için bir tuşa bas.
    throw | atmak, fırlatmak | Throw me the ball. | Topu bana at.
    catch | yakalamak | Catch! | Yakala!
    hit | vurmak, çarpmak | He hit his head on the door. | Kafasını kapıya çarptı.
    kick | tekmelemek | Don't kick the ball inside. | Topa içeride vurma.
    knock | çalmak (kapı), vurmak | Someone's knocking at the door. | Biri kapıyı çalıyor.
    shoot | ateş etmek, şut çekmek / çekim yapmak | Don't shoot! | Ateş etme!
    touch | dokunmak | Don't touch anything. | Hiçbir şeye dokunma.
    bend | eğilmek, bükmek | Bend your knees. | Dizlerini bük.
    lean | yaslanmak, eğilmek | Don't lean on the door. | Kapıya yaslanma.
    roll | yuvarlanmak, yuvarlamak | The ball rolled under the car. | Top arabanın altına yuvarlandı.
    slide | kaymak | The kids slid down the hill. | Çocuklar tepeden aşağı kaydı.
    slip | kaymak, kayıp düşmek | I slipped on the ice. | Buzda kaydım.
    fall | düşmek | Don't fall! | Düşme!
    rise | yükselmek, doğmak | Prices keep rising. | Fiyatlar artmaya devam ediyor.
    raise | yükseltmek, kaldırmak / büyütmek | Raise your hand if you know. | Biliyorsan elini kaldır.
    lay | yatırmak, sermek | Lay the baby on the bed. | Bebeği yatağa yatır.
    sit | oturmak | Sit down, please. | Oturun lütfen.
    stand | ayakta durmak / katlanmak | I can't stand this music. | Bu müziğe katlanamıyorum.
    rest | dinlenmek, geri kalan | Get some rest. | Biraz dinlen.
    move | hareket etmek, taşınmak | We're moving next month. | Gelecek ay taşınıyoruz.
    stretch | esnemek, germek | Stretch before you run. | Koşmadan önce esneme yap.
    float | yüzmek (su üstünde), süzülmek | Wood floats on water. | Tahta suda yüzer.
    flow | akmak, akış | The river flows into the sea. | Nehir denize akar.
    spread | yaymak, yayılmak | The news spread fast. | Haber hızla yayıldı.
    empty | boş, boşaltmak | The fridge is empty. | Buzdolabı bomboş.
    open | açmak, açık | Open the window. | Pencereyi aç.
    shut | kapatmak | Shut the door! | Kapıyı kapat!
    cover | örtmek, kapsamak | Cover your mouth when you cough. | Öksürürken ağzını kapat.
    stick | yapıştırmak / takılmak | Stick the photo on the wall. | Fotoğrafı duvara yapıştır.
    drag | sürüklemek | Drag the file to the folder. | Dosyayı klasöre sürükle.
    load | yüklemek, yük | The page won't load. | Sayfa yüklenmiyor.
    pile | yığın, yığmak | There's a pile of clothes on the bed. | Yatakta bir yığın kıyafet var.
    mark | işaretlemek, iz | Mark the date on your calendar. | Tarihi takvimine işaretle.
    point | işaret etmek / nokta | Don't point at people. | İnsanları parmakla gösterme.
    display | sergilemek, ekran | Prices are displayed in euros. | Fiyatlar euro olarak gösteriliyor.
    transfer | aktarmak, transfer | I transferred the money yesterday. | Parayı dün havale ettim.
    convert | dönüştürmek, çevirmek | Convert the file to PDF. | Dosyayı PDF'ye dönüştür.
    transform | dönüştürmek, değiştirmek | The new park transformed the area. | Yeni park bölgeyi dönüştürdü.
    alter | değiştirmek (biraz) | Can you alter these trousers? | Bu pantolonu tadil edebilir misiniz?
    modify | değiştirmek, uyarlamak | You can modify the settings. | Ayarları değiştirebilirsin.
    adapt | uyum sağlamak, uyarlamak | Kids adapt quickly. | Çocuklar çabuk uyum sağlar.
    adjust | ayarlamak, alışmak | Adjust the seat. | Koltuğu ayarla.
    expand | genişlemek, genişletmek | The company is expanding fast. | Şirket hızla büyüyor.
    extend | uzatmak | Can we extend our stay? | Konaklamamızı uzatabilir miyiz?
    increase | artmak, artış | The price increased by ten percent. | Fiyat yüzde on arttı.
    decrease | azalmak, düşüş | The number of visitors decreased. | Ziyaretçi sayısı azaldı.
    reduce | azaltmak | Reduce the speed. | Hızı azalt.
    decline | düşmek, reddetmek | She declined the invitation. | Daveti kibarca reddetti.
    grow | büyümek, yetiştirmek | You've grown so much! | Ne kadar büyümüşsün!
    affect | etkilemek | The weather affects my mood. | Hava ruh halimi etkiliyor.
    influence | etkilemek, etki | My dad influenced me a lot. | Babam beni çok etkiledi.
    cause | neden olmak, sebep | What caused the accident? | Kazaya ne sebep oldu?
    lead to | yol açmak | Stress can lead to illness. | Stres hastalığa yol açabilir.
    result | sonuç | The results are in. | Sonuçlar çıktı.
    happen | olmak, meydana gelmek | What happened? | Ne oldu?
    occur | meydana gelmek, aklına gelmek | It never occurred to me. | Hiç aklıma gelmedi.
    appear | görünmek, ortaya çıkmak | He appeared out of nowhere. | Birden ortaya çıktı.
    disappear | kaybolmak, ortadan kaybolmak | My keys just disappeared. | Anahtarlarım resmen kayboldu.
    emerge | ortaya çıkmak | New problems emerged. | Yeni sorunlar ortaya çıktı.
    exist | var olmak | Do ghosts exist? | Hayaletler var mı?
    seem | gibi görünmek | You seem tired. | Yorgun görünüyorsun.
    look | bakmak, görünmek | You look great! | Harika görünüyorsun!
    sound | gibi gelmek, ses | That sounds like fun. | Kulağa eğlenceli geliyor.
    feel | hissetmek | How do you feel today? | Bugün nasıl hissediyorsun?
    smell | koku, kokmak | Something smells good! | Bir şey güzel kokuyor!
    hear | duymak | Can you hear me? | Beni duyabiliyor musun?
    listen | dinlemek | Listen to me. | Beni dinle.
    watch | izlemek | Watch your step. | Adımına dikkat et.
    see | görmek | I see what you mean. | Ne demek istediğini anlıyorum.
    suffer | acı çekmek | He suffers from back pain. | Sırt ağrısı çekiyor.
    struggle | mücadele etmek, zorlanmak | I'm struggling with math. | Matematikte zorlanıyorum.
    hesitate | tereddüt etmek | Don't hesitate to call me. | Beni aramaktan çekinme.
    tend | eğiliminde olmak | I tend to sleep late. | Geç uyuma eğilimindeyim.
    deserve | hak etmek | You deserve a break. | Bir molayı hak ettin.
    bet | iddiaya girmek | I bet you can't do it. | Bahse girerim yapamazsın.
    risk | risk, riske atmak | Don't risk it. | Riske atma.
    dare | cesaret etmek | Don't you dare! | Sakın ha!
    threaten | tehdit etmek | He threatened to quit. | İstifa etmekle tehdit etti.
    harm | zarar, zarar vermek | It won't do you any harm. | Sana bir zararı olmaz.
    accuse | suçlamak | Are you accusing me? | Beni mi suçluyorsun?
    punish | cezalandırmak | Don't punish the kids. | Çocukları cezalandırma.
    reward | ödül, ödüllendirmek | There's a reward for finding the dog. | Köpeği bulana ödül var.
    enjoy | keyif almak | Enjoy your meal! | Afiyet olsun!
    entertain | eğlendirmek, ağırlamak | The kids entertained themselves. | Çocuklar kendi kendilerine eğlendi.
    amaze | hayrete düşürmek | You never cease to amaze me. | Beni şaşırtmaya devam ediyorsun.
    inspire | ilham vermek | Her story inspired me. | Onun hikâyesi bana ilham verdi.
    motivate | motive etmek | What motivates you? | Seni ne motive ediyor?
    attract | çekmek, cezbetmek | The festival attracts lots of tourists. | Festival çok turist çekiyor.
    satisfy | tatmin etmek | Nothing satisfies him. | Hiçbir şey onu memnun etmiyor.
    confuse | kafasını karıştırmak | These instructions confuse me. | Bu talimatlar kafamı karıştırıyor.
    disturb | rahatsız etmek | Do not disturb. | Rahatsız etmeyin.
    interrupt | sözünü kesmek | Sorry to interrupt. | Sözünü kestiğim için kusura bakma.
    wait | beklemek | Wait for me! | Beni bekle!
    hurry | acele etmek | Hurry up! | Acele et!
    cope | başa çıkmak | How do you cope with stress? | Stresle nasıl başa çıkıyorsun?
    require | gerektirmek | This job requires patience. | Bu iş sabır gerektiriyor.
    need | ihtiyaç duymak | I need a coffee. | Bir kahveye ihtiyacım var.
    lack | eksiklik, eksik olmak | He lacks confidence. | Özgüveni eksik.
    ensure | sağlamak, garanti etmek | Please ensure the door is locked. | Lütfen kapının kilitli olduğundan emin olun.
    guarantee | garanti, garanti etmek | I can't guarantee anything. | Hiçbir şeyi garanti edemem.
    prove | kanıtlamak | Can you prove it? | Kanıtlayabilir misin?
    defend | savunmak | He always defends his brother. | Kardeşini hep savunur.
    resist | direnmek, karşı koymak | I couldn't resist the chocolate. | Çikolataya karşı koyamadım.
    oppose | karşı çıkmak | Many people oppose the plan. | Pek çok kişi plana karşı çıkıyor.
    compete | yarışmak, rekabet etmek | Ten teams will compete. | On takım yarışacak.
    challenge | meydan okumak, zorluk | I challenge you to a race. | Seni yarışa davet ediyorum.
    encounter | karşılaşmak | We encountered some problems. | Bazı sorunlarla karşılaştık.
    face | yüzleşmek, yüz | You have to face your fears. | Korkularınla yüzleşmelisin.
    pursue | peşinden gitmek | Pursue your dreams. | Hayallerinin peşinden git.
    seek | aramak (resmi) | She's seeking a new job. | Yeni bir iş arıyor.
    establish | kurmak | The company was established in 1990. | Şirket 1990'da kuruldu.
    found | kurmak (kuruluş) | He founded the company with a friend. | Şirketi bir arkadaşıyla kurdu.
    operate | çalıştırmak / ameliyat etmek | Can you operate this machine? | Bu makineyi kullanabilir misin?
    function | çalışmak, işlev | The app doesn't function offline. | Uygulama çevrimdışı çalışmıyor.
    conduct | yürütmek, yönetmek | They conducted a survey. | Bir anket yürüttüler.
    run | koşmak / işletmek / çalışmak | She runs a small café. | Küçük bir kafe işletiyor.
    release | yayınlamak, serbest bırakmak | The album will be released in May. | Albüm mayısta çıkacak.
    publish | yayımlamak | She published her first book. | İlk kitabını yayımladı.
    invent | icat etmek | Who invented the telephone? | Telefonu kim icat etti?
    sort | sıralamak, ayıklamak / tür | Sort the files by date. | Dosyaları tarihe göre sırala.
    rank | sıralamak, derece | The team is ranked third. | Takım üçüncü sırada.
    rate | puanlamak, oran | Rate the app five stars. | Uygulamaya beş yıldız ver.
    represent | temsil etmek | She represents our company. | Şirketimizi temsil ediyor.
    indicate | göstermek, belirtmek | The sign indicates the exit. | Tabela çıkışı gösteriyor.
    refer | bahsetmek, yönlendirmek | Who are you referring to? | Kimden bahsediyorsun?
    relate | ilişkilendirmek, empati kurmak | I can totally relate. | Seni çok iyi anlıyorum.
    reflect | yansıtmak, düşünmek | The lake reflects the mountains. | Göl dağları yansıtıyor.
    imply | ima etmek | What are you implying? | Ne ima ediyorsun?
    emphasize | vurgulamak | He emphasized the importance of safety. | Güvenliğin önemini vurguladı.
    highlight | vurgulamak, öne çıkan an | Highlight the important parts. | Önemli kısımların altını çiz.
    illustrate | resimlemek, örneklemek | Let me illustrate with an example. | Bir örnekle açıklayayım.
    demonstrate | göstermek (nasıl yapılır) | Can you demonstrate how it works? | Nasıl çalıştığını gösterebilir misin?
    submit | teslim etmek, göndermek | Submit your form online. | Formunu çevrimiçi gönder.
    enable | mümkün kılmak, etkinleştirmek | Enable location services. | Konum servislerini aç.
    expose | maruz bırakmak, ifşa etmek | Don't expose your skin to the sun too long. | Cildini güneşe çok uzun süre maruz bırakma.
    preserve | korumak, muhafaza etmek | Salt helps preserve food. | Tuz yiyecekleri korumaya yardım eder.
    retain | elinde tutmak, korumak | Keep the receipt and retain it. | Fişi elinde tut.
    reserve | ayırtmak, rezerve etmek | I reserved a table for four. | Dört kişilik masa ayırttım.
    consume | tüketmek | This car consumes a lot of fuel. | Bu araba çok yakıt yakıyor.
    import | ithal etmek, içe aktarmak | Import your contacts. | Kişilerini içe aktar.
    export | ihraç etmek, dışa aktarmak | Export the list as a file. | Listeyi dosya olarak dışa aktar.
    promote | terfi ettirmek, tanıtmak | They're promoting the new album. | Yeni albümün tanıtımını yapıyorlar.
    contribute | katkıda bulunmak | Everyone contributed ten dollars. | Herkes on dolar katkı yaptı.
    donate | bağışlamak | We donated our old clothes. | Eski kıyafetlerimizi bağışladık.
    assist | yardım etmek | How can I assist you? | Size nasıl yardımcı olabilirim?
    aid | yardım | First aid is important. | İlk yardım önemli.
    cooperate | iş birliği yapmak | Please cooperate with the police. | Lütfen polisle iş birliği yapın.
    commit | işlemek (suç) / bağlanmak | He didn't commit the crime. | Suçu o işlemedi.
    abandon | terk etmek | They abandoned the car. | Arabayı terk ettiler.
    dismiss | göz ardı etmek, kovmak | Don't dismiss the idea so quickly. | Fikri bu kadar çabuk reddetme.
    ban | yasaklamak, yasak | Smoking is banned here. | Burada sigara yasak.
    forbid | yasaklamak | My parents forbade me to go. | Ailem gitmemi yasakladı.
    impose | dayatmak, koymak (vergi) | They imposed a new tax. | Yeni bir vergi koydular.
    govern | yönetmek | Who governs this country? | Bu ülkeyi kim yönetiyor?
    dominate | hakim olmak | They dominated the whole game. | Bütün maça hakim oldular.
    control | kontrol, kontrol etmek | Control yourself! | Kendine hakim ol!
    command | emir, komut | Type this command. | Bu komutu yaz.
    urge | ısrarla tavsiye etmek, dürtü | I urge you to see a doctor. | Bir doktora görünmeni şiddetle tavsiye ederim.
    justify | haklı çıkarmak | You can't justify violence. | Şiddeti haklı çıkaramazsın.
    qualify | hak kazanmak, nitelikli olmak | Our team qualified for the final. | Takımımız finale kaldı.
    vary | değişmek, farklılık göstermek | Prices vary from shop to shop. | Fiyatlar dükkândan dükkâna değişiyor.
    differ | farklı olmak | Our opinions differ. | Fikirlerimiz farklı.
    mind | sakıncası olmak, akıl | Do you mind if I open the window? | Pencereyi açmamın sakıncası var mı?
    bury | gömmek | The dog buried the bone. | Köpek kemiği gömdü.
    dig | kazmak | The kids dug a hole in the sand. | Çocuklar kumda bir çukur kazdı.
    detect | tespit etmek, sezmek | The test detected a virus. | Test bir virüs tespit etti.
    capture | yakalamak, ele geçirmek | The photo captures the moment perfectly. | Fotoğraf anı mükemmel yakalıyor.
    trap | tuzak, kapana kıstırmak | We were trapped in the elevator. | Asansörde mahsur kaldık.
    melt | erimek | The ice cream is melting. | Dondurma eriyor.
    flash | yanıp sönmek, flaş | The light is flashing. | Işık yanıp sönüyor.
    wash | yıkamak | Wash your hands. | Ellerini yıka.
    clean | temizlemek, temiz | Clean your room! | Odanı temizle!
    """
}
