import Foundation

/// Sözlük 2: insanlar, ilişkiler, duygular, karakter, beden ve sağlık.
/// Biçim: `ingilizce | türkçe | örnek | örneğin türkçesi`. Kaynak ve kurallar: WordList.swift.
extension WordList {
    static let peopleText = """
    # İnsanlar ve ilişkiler
    relationship | ilişki | They've been in a relationship for two years. | İki yıldır bir ilişkileri var.
    relative | akraba / göreceli | We're visiting relatives this weekend. | Bu hafta sonu akrabaları ziyaret ediyoruz.
    couple | çift / birkaç | They're such a cute couple. | Çok tatlı bir çiftler.
    marriage | evlilik | They have a happy marriage. | Mutlu bir evlilikleri var.
    marry | evlenmek | Will you marry me? | Benimle evlenir misin?
    wedding | düğün | We're going to a wedding on Saturday. | Cumartesi bir düğüne gidiyoruz.
    divorce | boşanma, boşanmak | Her parents got divorced last year. | Annesiyle babası geçen yıl boşandı.
    pregnant | hamile | My sister is pregnant with twins. | Kız kardeşim ikiz bebeğe hamile.
    twin | ikiz | Is that your twin brother? | O senin ikiz kardeşin mi?
    childhood | çocukluk | I had a happy childhood. | Mutlu bir çocukluk geçirdim.
    teenager | ergen, genç | Teenagers sleep a lot. | Ergenler çok uyur.
    youth | gençlik | In my youth, I played football. | Gençliğimde futbol oynardım.
    adult | yetişkin | Tickets are ten dollars for adults. | Yetişkinler için bilet on dolar.
    elderly | yaşlı | We help elderly people with shopping. | Yaşlılara alışverişte yardım ediyoruz.
    generation | nesil, kuşak | The younger generation is always online. | Genç nesil hep çevrimiçi.
    gentleman | beyefendi | He's a real gentleman. | Gerçek bir beyefendi.
    female | kadın, dişi | The team has three female players. | Takımda üç kadın oyuncu var.
    male | erkek, erkek cinsi | Is the cat male or female? | Kedi erkek mi dişi mi?
    friendship | arkadaşlık | Our friendship means a lot to me. | Arkadaşlığımız benim için çok değerli.
    stranger | yabancı (tanımadık kişi) | Don't talk to strangers. | Yabancılarla konuşma.
    fellow | dost, aynı durumdaki | My fellow students helped me a lot. | Sınıf arkadaşlarım bana çok yardım etti.
    colleague | iş arkadaşı | I had lunch with a colleague. | Bir iş arkadaşımla öğle yemeği yedim.
    partner | eş, sevgili / ortak | Bring your partner to the party. | Partiye eşini de getir.
    guest | misafir | We have guests coming tonight. | Bu akşam misafirimiz geliyor.
    host | ev sahibi (davet), sunucu | Thank the host before you leave. | Çıkmadan önce ev sahibine teşekkür et.
    visitor | ziyaretçi | We don't get many visitors here. | Buraya pek ziyaretçi gelmez.
    resident | sakin, oturan | Only residents can park here. | Buraya sadece sakinler park edebilir.
    citizen | vatandaş | She's a German citizen. | Alman vatandaşı.
    native | yerli, ana dil | He's a native speaker of Spanish. | Ana dili İspanyolca.
    immigrant | göçmen | My grandparents were immigrants. | Büyükannemle büyükbabam göçmendi.
    identity | kimlik | Can I see some identity, please? | Kimliğinizi görebilir miyim lütfen?
    personality | kişilik | She has a great personality. | Harika bir kişiliği var.
    character | karakter | He's a bit of a character. | Biraz ilginç bir tip.
    reputation | itibar, ün | The restaurant has a good reputation. | Restoranın iyi bir ünü var.
    gossip | dedikodu | Don't believe all the gossip. | Her dedikoduya inanma.
    rumor | söylenti | There's a rumor they're breaking up. | Ayrıldıklarına dair bir söylenti var.
    invite | davet etmek | Thanks for inviting me. | Beni davet ettiğin için teşekkürler.
    invitation | davet, davetiye | Did you get the invitation? | Davetiyeyi aldın mı?
    date | randevu, buluşma / tarih | They went on a first date. | İlk randevularına çıktılar.
    kiss | öpücük, öpmek | She gave him a kiss on the cheek. | Onu yanağından öptü.
    hug | sarılmak, kucaklama | Come here and give me a hug. | Gel buraya, sarıl bana.
    flirt | flört etmek | Are you flirting with me? | Benimle flört mü ediyorsun?
    belong | ait olmak | Who does this bag belong to? | Bu çanta kime ait?
    trust | güven, güvenmek | I trust you completely. | Sana tamamen güveniyorum.
    respect | saygı, saygı duymak | Show some respect. | Biraz saygı göster.
    support | destek, desteklemek | Thanks for your support. | Desteğin için teşekkürler.
    rely | güvenmek, bel bağlamak | You can always rely on me. | Bana her zaman güvenebilirsin.
    depend | bağlı olmak | It depends on the weather. | Havaya bağlı.
    apologize | özür dilemek | I want to apologize for yesterday. | Dün için özür dilemek istiyorum.
    forgive | affetmek | Please forgive me. | Lütfen beni affet.
    blame | suçlamak, suç | Don't blame me, it wasn't my idea. | Beni suçlama, benim fikrim değildi.
    argue | tartışmak | They argue about money all the time. | Sürekli para yüzünden tartışıyorlar.
    argument | tartışma / argüman | We had a big argument last night. | Dün gece büyük bir tartışma yaşadık.
    fight | kavga, kavga etmek | Stop fighting, you two! | Kesin kavgayı, ikiniz de!
    quarrel | atışma, ağız dalaşı | It was just a silly quarrel. | Sadece saçma bir atışmaydı.
    disagree | aynı fikirde olmamak | I'm sorry, but I disagree. | Kusura bakma ama katılmıyorum.
    agree | katılmak, aynı fikirde olmak | I totally agree with you. | Sana tamamen katılıyorum.
    persuade | ikna etmek | She persuaded me to come. | Gelmem için beni ikna etti.
    convince | inandırmak, ikna etmek | You've convinced me. | Beni ikna ettin.
    encourage | cesaretlendirmek, teşvik etmek | My parents encouraged me to travel. | Ailem beni seyahat etmeye teşvik etti.
    promise | söz, söz vermek | I promise I'll call you. | Söz, seni arayacağım.
    betray | ihanet etmek | I can't believe he betrayed us. | Bize ihanet ettiğine inanamıyorum.
    tease | takılmak, dalga geçmek | Stop teasing your sister. | Kız kardeşine takılmayı bırak.
    bother | rahatsız etmek, uğraşmak | Sorry to bother you. | Rahatsız ettiğim için kusura bakma.
    annoy | sinir etmek | That noise really annoys me. | O ses beni gerçekten sinir ediyor.
    upset | üzgün, keyifsiz / üzmek | Are you upset with me? | Bana kırgın mısın?
    comfort | teselli etmek, konfor | She tried to comfort her friend. | Arkadaşını teselli etmeye çalıştı.
    praise | övmek, övgü | The teacher praised his work. | Öğretmen çalışmasını övdü.
    admire | hayran olmak | I really admire your courage. | Cesaretine gerçekten hayranım.
    impress | etkilemek | He's trying to impress her. | Onu etkilemeye çalışıyor.
    pretend | -mış gibi yapmak | Just pretend you didn't see it. | Görmemiş gibi yap.
    lie | yalan, yalan söylemek / uzanmak | Don't lie to me. | Bana yalan söyleme.
    secret | sır, gizli | Can you keep a secret? | Sır tutabilir misin?
    joke | şaka | It was just a joke! | Sadece bir şakaydı!
    laughter | kahkaha | The room was full of laughter. | Oda kahkaha doluydu.
    smile | gülümseme, gülümsemek | You have a nice smile. | Güzel bir gülüşün var.
    shout | bağırmak | There's no need to shout. | Bağırmana gerek yok.
    scream | çığlık atmak | She screamed when she saw the spider. | Örümceği görünce çığlık attı.
    whisper | fısıldamak | Why are you whispering? | Neden fısıldıyorsun?
    stare | dik dik bakmak | Stop staring, it's rude. | Dik dik bakma, kaba bir şey.
    wave | el sallamak / dalga | She waved at me from the bus. | Otobüsten bana el salladı.
    nod | başını sallamak (evet) | He just nodded and left. | Sadece başını salladı ve gitti.
    shake | sallamak, titremek | Let's shake hands. | Hadi tokalaşalım.

    # Duygular
    feeling | his, duygu | I have a bad feeling about this. | Bu konuda içimde kötü bir his var.
    emotion | duygu | He doesn't show his emotions. | Duygularını belli etmez.
    emotional | duygusal | It was a very emotional moment. | Çok duygusal bir andı.
    mood | ruh hali, keyif | You're in a good mood today. | Bugün keyfin yerinde.
    happiness | mutluluk | Money can't buy happiness. | Para mutluluğu satın alamaz.
    joy | sevinç, neşe | She cried with joy. | Sevinçten ağladı.
    delight | büyük memnuniyet, zevk | The kids screamed with delight. | Çocuklar sevinçle çığlık attı.
    pleasure | zevk, memnuniyet | It's a pleasure to meet you. | Tanıştığımıza memnun oldum.
    excitement | heyecan | I couldn't sleep from excitement. | Heyecandan uyuyamadım.
    excited | heyecanlı | I'm so excited about the trip! | Gezi için çok heyecanlıyım!
    proud | gururlu | I'm so proud of you. | Seninle gurur duyuyorum.
    grateful | minnettar | I'm really grateful for your help. | Yardımın için gerçekten minnettarım.
    relief | rahatlama | What a relief! I found my wallet. | Ohh, rahatladım! Cüzdanımı buldum.
    relieved | rahatlamış | I'm relieved it's over. | Bittiğine rahatladım.
    calm | sakin | Try to stay calm. | Sakin kalmaya çalış.
    relax | rahatlamak, dinlenmek | Just relax and enjoy the show. | Rahatla ve gösterinin tadını çıkar.
    lonely | yalnız (hisseden) | He feels lonely in the big city. | Büyük şehirde kendini yalnız hissediyor.
    jealous | kıskanç | Are you jealous? | Kıskandın mı?
    anger | öfke | He couldn't hide his anger. | Öfkesini gizleyemedi.
    angry | kızgın | Why are you so angry? | Neden bu kadar kızgınsın?
    mad | kızgın / deli | My mom is mad at me. | Annem bana kızgın.
    fear | korku, korkmak | She has a fear of flying. | Uçma korkusu var.
    afraid | korkmuş, korkan | Don't be afraid. | Korkma.
    scared | korkmuş | I'm scared of the dark. | Karanlıktan korkuyorum.
    frighten | korkutmak | Sorry, I didn't mean to frighten you. | Pardon, seni korkutmak istemedim.
    terrified | dehşete düşmüş | I was terrified on that ride. | O eğlence aletinde ödüm koptu.
    nervous | gergin, heyecanlı (kaygılı) | I always get nervous before exams. | Sınavlardan önce hep gerilirim.
    anxious | kaygılı, endişeli | She's anxious about the interview. | Mülakat yüzünden endişeli.
    worried | endişeli | You look worried. What's wrong? | Endişeli görünüyorsun. Ne oldu?
    stress | stres | I'm under a lot of stress. | Çok stres altındayım.
    stressed | stresli | Work makes me so stressed. | İş beni çok strese sokuyor.
    shock | şok | The news came as a shock. | Haber şok etkisi yarattı.
    surprise | sürpriz, şaşırtmak | Surprise! Happy birthday! | Sürpriz! Doğum günün kutlu olsun!
    ashamed | utanmış (yaptığından) | I'm ashamed of what I said. | Söylediklerimden utanıyorum.
    embarrassed | mahcup, utanmış | I was so embarrassed when I fell. | Düşünce çok utandım.
    guilty | suçlu | I feel guilty about lying. | Yalan söylediğim için kendimi suçlu hissediyorum.
    regret | pişmanlık, pişman olmak | I don't regret anything. | Hiçbir şeyden pişman değilim.
    disappointed | hayal kırıklığına uğramış | I'm a bit disappointed with the result. | Sonuçtan biraz hayal kırıklığına uğradım.
    satisfied | memnun, tatmin olmuş | Are you satisfied now? | Şimdi memnun musun?
    confused | kafası karışmış | I'm confused. Can you explain again? | Kafam karıştı. Tekrar açıklar mısın?
    curious | meraklı | I'm curious about what happened. | Ne olduğunu merak ediyorum.
    bored | sıkılmış | I'm bored. Let's do something. | Sıkıldım. Bir şey yapalım.
    tired | yorgun | I'm too tired to go out. | Dışarı çıkamayacak kadar yorgunum.
    homesick | sılayı özlemiş | I get homesick at Christmas. | Yılbaşında memleketimi özlerim.
    hate | nefret etmek | I hate waking up early. | Erken kalkmaktan nefret ediyorum.
    passion | tutku | Music is his real passion. | Müzik onun gerçek tutkusu.
    desire | arzu, istek | She had a strong desire to travel. | Seyahat etmek için güçlü bir isteği vardı.
    hope | umut, umut etmek | I hope you feel better soon. | Umarım yakında iyileşirsin.
    wish | dilek, dilemek | I wish I could stay longer. | Keşke daha uzun kalabilsem.
    miss | özlemek / kaçırmak | I miss you so much. | Seni çok özledim.
    cry | ağlamak | Don't cry, it's okay. | Ağlama, sorun yok.
    tear | gözyaşı / yırtmak | She had tears in her eyes. | Gözleri dolmuştu.

    # Karakter ve kişilik
    honest | dürüst | To be honest, I don't like it. | Dürüst olmak gerekirse, beğenmedim.
    kind | nazik, iyi kalpli / tür | That's very kind of you. | Çok naziksin.
    gentle | nazik, yumuşak | Be gentle with the baby. | Bebeğe nazik davran.
    friendly | arkadaş canlısı | The locals are very friendly. | Yerel halk çok cana yakın.
    polite | kibar | It's polite to say thank you. | Teşekkür etmek kibarlıktır.
    rude | kaba | Don't be rude to the waiter. | Garsona kaba davranma.
    selfish | bencil | Stop being so selfish. | Bu kadar bencil olmayı bırak.
    generous | cömert | Thanks, that's very generous of you. | Teşekkürler, çok cömertsin.
    patient | sabırlı / hasta | Be patient, it takes time. | Sabırlı ol, zaman alıyor.
    lazy | tembel | I feel lazy today. | Bugün tembellik bende.
    brave | cesur | That was really brave of you. | Bu gerçekten cesurcaydı.
    shy | utangaç | Don't be shy, come and join us. | Utanma, gel bize katıl.
    confident | kendinden emin | She seems very confident. | Kendinden çok emin görünüyor.
    confidence | özgüven, güven | You need more confidence. | Daha fazla özgüvene ihtiyacın var.
    smart | zeki, akıllı | That's a smart idea. | Bu akıllıca bir fikir.
    wise | bilge, akıllıca | That was a wise decision. | Akıllıca bir karardı.
    clever | zeki, becerikli | What a clever trick! | Ne zekice bir numara!
    stupid | aptal, aptalca | That was a stupid mistake. | Aptalca bir hataydı.
    silly | saçma, aptalca, şapşal | Don't be silly. | Saçmalama.
    crazy | çılgın, deli | You're crazy! | Sen delisin!
    funny | komik | He's really funny. | Çok komik biri.
    serious | ciddi | Are you serious? | Ciddi misin?
    strict | sıkı, katı | My parents were very strict. | Ailem çok katıydı.
    stubborn | inatçı | He's as stubborn as a mule. | Katır gibi inatçı.
    loyal | sadık | Dogs are very loyal animals. | Köpekler çok sadık hayvanlardır.
    reliable | güvenilir | I need a reliable car. | Güvenilir bir arabaya ihtiyacım var.
    responsible | sorumlu | Who's responsible for this mess? | Bu dağınıklıktan kim sorumlu?
    independent | bağımsız | She's very independent. | Çok bağımsız biri.
    aggressive | saldırgan, agresif | The dog was aggressive. | Köpek saldırgandı.
    sensitive | hassas, alıngan | He's very sensitive about his weight. | Kilosu konusunda çok hassas.
    mean | kaba, kötü kalpli / demek | Why are you being so mean? | Neden bu kadar kabasın?
    evil | kötü, şeytani | The villain was pure evil. | Kötü adam tam bir şeytandı.
    innocent | masum | He says he's innocent. | Masum olduğunu söylüyor.
    keen | hevesli, meraklı | She's keen to learn Spanish. | İspanyolca öğrenmeye hevesli.
    attitude | tavır, tutum | I don't like his attitude. | Tavrını beğenmiyorum.
    behave | davranmak, uslu durmak | Behave yourself at the party. | Partide uslu dur.
    behavior | davranış | His behavior was unacceptable. | Davranışı kabul edilemezdi.
    manner | tavır, tarz | She has a friendly manner. | Cana yakın bir tavrı var.
    manners | görgü, terbiye | Where are your manners? | Terbiyen nerede?
    talent | yetenek | She has a talent for music. | Müziğe yeteneği var.
    ability | yetenek, beceri | He has the ability to calm people down. | İnsanları sakinleştirme becerisi var.
    skill | beceri | Cooking is a useful skill. | Yemek yapmak faydalı bir beceri.

    # Beden
    body | vücut | My whole body hurts. | Bütün vücudum ağrıyor.
    skin | cilt, deri | She has very soft skin. | Cildi çok yumuşak.
    finger | parmak | I cut my finger. | Parmağımı kestim.
    nail | tırnak / çivi | Stop biting your nails. | Tırnaklarını yemeyi bırak.
    thumb | başparmak | Thumbs up! | Başparmaklar havaya!
    wrist | bilek | I hurt my wrist playing tennis. | Tenis oynarken bileğimi incittim.
    elbow | dirsek | Keep your elbows off the table. | Dirseklerini masadan çek.
    shoulder | omuz | My shoulders are so tense. | Omuzlarım çok gergin.
    chest | göğüs | I have a pain in my chest. | Göğsümde bir ağrı var.
    breast | göğüs (meme) / göğüs eti | I'll have the chicken breast. | Tavuk göğsü alayım.
    stomach | mide, karın | My stomach hurts. | Midem ağrıyor.
    knee | diz | I fell and hurt my knee. | Düştüm ve dizimi incittim.
    ankle | ayak bileği | I twisted my ankle. | Ayak bileğimi burktum.
    lip | dudak | My lips are dry. | Dudaklarım kurumuş.
    tongue | dil (organ) | Don't stick your tongue out. | Dil çıkarma.
    throat | boğaz | I have a sore throat. | Boğazım ağrıyor.
    neck | boyun | I slept badly and my neck hurts. | Kötü uyudum, boynum ağrıyor.
    brain | beyin | Use your brain! | Beynini kullan!
    heart | kalp | My heart was beating fast. | Kalbim hızlı atıyordu.
    blood | kan | There was blood on his shirt. | Gömleğinde kan vardı.
    bone | kemik | He broke a bone in his foot. | Ayağındaki bir kemiği kırdı.
    muscle | kas | My muscles are sore after the gym. | Spor salonundan sonra kaslarım ağrıyor.
    nerve | sinir / cesaret | You've got some nerve! | Amma da yüzün var!
    breath | nefes | Take a deep breath. | Derin bir nefes al.
    breathe | nefes almak | I can't breathe in here. | Burada nefes alamıyorum.
    sweat | ter, terlemek | I'm sweating like crazy. | Deli gibi terliyorum.
    height | boy, yükseklik | What's your height? | Boyun kaç?
    weight | ağırlık, kilo | I've put on some weight. | Biraz kilo aldım.
    weigh | tartmak, ağırlığında olmak | How much do you weigh? | Kaç kilosun?
    blind | kör | My grandpa is almost blind. | Dedem neredeyse kör.
    deaf | sağır | Speak up, he's a bit deaf. | Yüksek sesle konuş, kulağı biraz ağır.
    pale | solgun | You look pale. Are you okay? | Solgun görünüyorsun. İyi misin?

    # Sağlık
    health | sağlık | Smoking is bad for your health. | Sigara sağlığa zararlı.
    healthy | sağlıklı | I'm trying to eat healthy. | Sağlıklı beslenmeye çalışıyorum.
    ill | hasta | She's been ill all week. | Bütün hafta hastaydı.
    illness | hastalık | He recovered from a long illness. | Uzun bir hastalıktan iyileşti.
    disease | hastalık | Heart disease is very common. | Kalp hastalığı çok yaygın.
    sick | hasta / midesi bulanan | I'm sick, I can't come in today. | Hastayım, bugün gelemiyorum.
    pain | ağrı, acı | I'm in a lot of pain. | Çok ağrım var.
    hurt | acımak, incitmek | Ouch! That hurt! | Ay! Acıdı!
    ache | sızı, ağrı | I have a headache. | Başım ağrıyor.
    sore | ağrıyan, sızlayan | My legs are sore from running. | Koşmaktan bacaklarım ağrıyor.
    injury | yaralanma, sakatlık | He's out with a knee injury. | Diz sakatlığı yüzünden oynamıyor.
    injure | yaralamak, sakatlamak | Nobody was injured in the crash. | Kazada kimse yaralanmadı.
    wound | yara | Clean the wound with water. | Yarayı suyla temizle.
    bleed | kanamak | Your nose is bleeding. | Burnun kanıyor.
    fever | ateş (hastalık) | The baby has a high fever. | Bebeğin ateşi yüksek.
    cough | öksürük, öksürmek | I've had this cough for a week. | Bir haftadır bu öksürük var.
    cold | soğuk / soğuk algınlığı | I think I'm catching a cold. | Sanırım üşüttüm.
    flu | grip | Half the office has the flu. | Ofisin yarısı grip.
    infection | enfeksiyon | It's a minor ear infection. | Hafif bir kulak enfeksiyonu.
    virus | virüs | It's just a virus, it'll pass. | Sadece bir virüs, geçer.
    symptom | belirti | What are your symptoms? | Belirtileriniz neler?
    medicine | ilaç / tıp | Take this medicine twice a day. | Bu ilacı günde iki kez al.
    pill | hap | Don't forget to take your pills. | Haplarını almayı unutma.
    drug | ilaç / uyuşturucu | This drug has side effects. | Bu ilacın yan etkileri var.
    treatment | tedavi | The treatment worked well. | Tedavi işe yaradı.
    treat | tedavi etmek / davranmak / ısmarlamak | Don't treat me like a child. | Bana çocukmuşum gibi davranma.
    therapy | terapi | She's been going to therapy. | Terapiye gidiyor.
    surgery | ameliyat | He needs surgery on his back. | Sırtından ameliyat olması gerekiyor.
    nurse | hemşire | The nurse will call your name. | Hemşire adınızı söyleyecek.
    appointment | randevu | I have a doctor's appointment at ten. | Saat onda doktor randevum var.
    emergency | acil durum | Call 112, it's an emergency! | 112'yi ara, acil durum!
    ambulance | ambulans | Someone call an ambulance! | Biri ambulans çağırsın!
    recover | iyileşmek, toparlanmak | She's recovering well after the operation. | Ameliyattan sonra iyi toparlanıyor.
    heal | iyileşmek (yara) | The cut will heal in a few days. | Kesik birkaç günde iyileşir.
    mental | zihinsel, ruhsal | Mental health is just as important. | Ruh sağlığı da aynı derecede önemli.
    physical | fiziksel, bedensel | Physical exercise helps you sleep. | Fiziksel egzersiz uyumana yardımcı olur.
    exercise | egzersiz, spor yapmak | I try to exercise three times a week. | Haftada üç kez spor yapmaya çalışıyorum.
    exhausted | bitkin | I'm totally exhausted. | Tamamen bitkinim.
    cigarette | sigara | Can I have a cigarette? | Bir sigara alabilir miyim?
    smoke | duman, sigara içmek | Do you mind if I smoke? | Sigara içmemin sakıncası var mı?
    """
}
