import Foundation

/// Sözlük 7: zaman, miktar ve günlük konuşmada sık geçen genel / soyut isimler.
/// Biçim: `ingilizce | türkçe | örnek | örneğin türkçesi`. Kaynak ve kurallar: WordList.swift.
extension WordList {
    static let generalText = """
    # Zaman
    moment | an | Wait a moment, please. | Bir dakika bekleyin lütfen.
    period | dönem, süre | It was a difficult period. | Zor bir dönemdi.
    phase | evre, aşama | It's just a phase. | Sadece geçici bir dönem.
    decade | on yıl | I've lived here for a decade. | On yıldır burada yaşıyorum.
    century | yüzyıl | The house is a century old. | Ev yüz yıllık.
    past | geçmiş | Forget the past. | Geçmişi unut.
    present | şimdiki zaman / hediye | Live in the present. | Ânı yaşa.
    future | gelecek | What are your plans for the future? | Gelecek için planların neler?
    occasion | özel gün, durum | It's a special occasion. | Özel bir gün.
    session | oturum, seans | The training session lasts an hour. | Antrenman seansı bir saat sürüyor.
    pace | tempo, hız | Walk at your own pace. | Kendi hızında yürü.
    speed | hız | What's the speed limit here? | Burada hız sınırı kaç?
    timing | zamanlama | Great timing! | Harika zamanlama!
    weekend | hafta sonu | Any plans for the weekend? | Hafta sonu için planın var mı?
    midnight | gece yarısı | The party went on until midnight. | Parti gece yarısına kadar sürdü.

    # Miktar ve ölçü
    amount | miktar | That's a huge amount of money. | Bu çok büyük bir para.
    quantity | miktar, adet | We need a large quantity. | Büyük bir miktara ihtiyacımız var.
    number | sayı, numara | What's your phone number? | Telefon numaran ne?
    bit | biraz, parça | I'm a bit tired. | Biraz yorgunum.
    piece | parça | Can I have a piece of cake? | Bir parça kek alabilir miyim?
    part | parça, kısım / rol | This is the best part. | En güzel kısmı bu.
    bunch | demet, bir sürü | I have a bunch of things to do. | Yapacak bir sürü işim var.
    dozen | düzine | A dozen eggs, please. | Bir düzine yumurta lütfen.
    pair | çift | I bought a new pair of shoes. | Yeni bir çift ayakkabı aldım.
    half | yarım, yarı | I'll be there in half an hour. | Yarım saate oradayım.
    percentage | yüzde, oran | What percentage of people agree? | İnsanların yüzde kaçı katılıyor?
    average | ortalama | On average, I sleep seven hours. | Ortalama yedi saat uyuyorum.
    maximum | en fazla, azami | The maximum speed is 120. | Azami hız 120.
    minimum | en az, asgari | You need a minimum of three players. | En az üç oyuncu gerekiyor.
    majority | çoğunluk | The majority voted yes. | Çoğunluk evet oyu verdi.
    minority | azınlık | Only a minority disagreed. | Sadece bir azınlık karşı çıktı.
    range | yelpaze, aralık, menzil | We have a wide range of colors. | Geniş bir renk yelpazemiz var.
    variety | çeşitlilik | There's a variety of dishes. | Yemeklerde çeşitlilik var.
    scale | ölçek / terazi | On a scale of 1 to 10, how was it? | 1'den 10'a kadar puanlasan nasıldı?
    length | uzunluk | What's the length of the room? | Odanın uzunluğu ne kadar?
    depth | derinlik | What's the depth of the pool? | Havuzun derinliği ne kadar?
    mile | mil | It's about two miles from here. | Buradan yaklaşık iki mil.
    inch | inç | Move it an inch to the left. | Bir inç sola kaydır.
    pound | pound (para, ağırlık) | It costs five pounds. | Beş pound.
    volume | ses düzeyi / hacim / cilt | Turn the volume down. | Sesi kıs.
    extent | ölçü, derece, boyut | To some extent, you're right. | Bir dereceye kadar haklısın.

    # Fikir ve düşünce
    idea | fikir | That's a great idea! | Bu harika bir fikir!
    opinion | görüş, fikir | In my opinion, it's too expensive. | Bence çok pahalı.
    view | görüş / manzara | The view from here is amazing. | Buradan manzara harika.
    reason | sebep, neden | What's the reason? | Sebebi ne?
    purpose | amaç | What's the purpose of this meeting? | Bu toplantının amacı ne?
    intention | niyet | I had no intention of hurting you. | Seni incitmek gibi bir niyetim yoktu.
    belief | inanç | It's a common belief. | Yaygın bir inanç.
    faith | inanç, güven | Have a little faith. | Biraz güven.
    principle | ilke, prensip | It's a matter of principle. | Bu bir prensip meselesi.
    concept | kavram | It's a simple concept. | Basit bir kavram.
    philosophy | felsefe | What's your philosophy of life? | Hayat felsefen ne?
    perspective | bakış açısı | Try to see it from my perspective. | Benim bakış açımdan görmeye çalış.
    sense | his, anlam, mantık | It doesn't make sense. | Mantıklı değil.
    memory | hafıza, anı | I have a terrible memory. | Hafızam berbattır.
    imagination | hayal gücü | Use your imagination. | Hayal gücünü kullan.
    intelligence | zekâ | Artificial intelligence is everywhere. | Yapay zekâ her yerde.
    insight | içgörü, kavrayış | Thanks for the insight. | Bu bakış açısı için teşekkürler.
    impression | izlenim | First impressions matter. | İlk izlenim önemlidir.
    expectation | beklenti | It didn't meet my expectations. | Beklentilerimi karşılamadı.
    dream | rüya, hayal | I had a weird dream. | Garip bir rüya gördüm.
    vision | görme / vizyon | He has poor vision. | Gözleri iyi görmüyor.
    image | resim, imaj | The image is blurry. | Görüntü bulanık.
    truth | gerçek, doğruluk | Tell me the truth. | Bana doğruyu söyle.
    reality | gerçeklik | Face reality. | Gerçeklerle yüzleş.
    fact | gerçek, olgu | That's a fact. | Bu bir gerçek.
    proof | kanıt | Do you have any proof? | Hiç kanıtın var mı?
    mystery | gizem | It's a mystery to me. | Benim için bir gizem.
    magic | sihir | It works like magic. | Sihir gibi çalışıyor.
    spirit | ruh, moral | Keep your spirits up! | Moralini yüksek tut!
    soul | ruh | Bless your soul. | Allah senden razı olsun.
    concentration | konsantrasyon | This job needs concentration. | Bu iş konsantrasyon istiyor.
    interest | ilgi / faiz | Thanks for your interest. | İlginiz için teşekkürler.
    concern | endişe / ilgilendirmek | That's not your concern. | Bu seni ilgilendirmez.

    # Durum ve olay
    situation | durum | It's a difficult situation. | Zor bir durum.
    condition | durum, koşul | The car is in good condition. | Araba iyi durumda.
    circumstance | koşul, şart | Under the circumstances, it's okay. | Bu şartlar altında sorun değil.
    state | durum, hal / eyalet | Look at the state of this room! | Şu odanın haline bak!
    status | durum, statü | Check your order status. | Sipariş durumunu kontrol et.
    position | pozisyon, konum | Get in position! | Yerlerinize!
    case | durum, vaka / kılıf | In that case, I'll come. | O zaman ben gelirim.
    event | etkinlik, olay | The event starts at seven. | Etkinlik yedide başlıyor.
    incident | olay | Was anyone hurt in the incident? | Olayda yaralanan oldu mu?
    accident | kaza | I had a car accident. | Araba kazası geçirdim.
    adventure | macera | Let's go on an adventure! | Hadi bir maceraya atılalım!
    opportunity | fırsat | It's a great opportunity. | Harika bir fırsat.
    chance | şans, ihtimal | Give me a chance. | Bana bir şans ver.
    luck | şans | Good luck! | Bol şans!
    danger | tehlike | You're in danger. | Tehlikedesin.
    threat | tehdit | Is that a threat? | Bu bir tehdit mi?
    safety | güvenlik | Safety comes first. | Önce güvenlik.
    protection | koruma | Wear sunglasses for protection. | Korunmak için güneş gözlüğü tak.
    trouble | dert, sıkıntı | Are you in trouble? | Başın dertte mi?
    difficulty | zorluk | I had difficulty finding the place. | Yeri bulmakta zorlandım.
    problem | sorun | No problem! | Sorun değil!
    conflict | çatışma, anlaşmazlık | There's a conflict in my schedule. | Programımda bir çakışma var.
    pressure | baskı, basınç | I work well under pressure. | Baskı altında iyi çalışırım.
    effect | etki | The medicine had no effect. | İlacın hiçbir etkisi olmadı.
    impact | etki | It had a huge impact on my life. | Hayatımda büyük bir etkisi oldu.
    consequence | sonuç (genelde kötü) | Think about the consequences. | Sonuçlarını düşün.
    outcome | sonuç | We're waiting for the outcome. | Sonucu bekliyoruz.
    reaction | tepki | What was his reaction? | Tepkisi ne oldu?
    response | yanıt, tepki | I didn't get a response. | Bir yanıt almadım.
    development | gelişme | Any new developments? | Yeni bir gelişme var mı?
    improvement | gelişme, iyileşme | That's a big improvement. | Bu büyük bir gelişme.
    growth | büyüme | The company had fast growth. | Şirket hızlı büyüdü.
    movement | hareket | Any movement in there? | İçeride bir hareket var mı?
    trend | trend, eğilim | It's the latest trend. | En son trend bu.
    pattern | desen, örüntü | I like the pattern on your shirt. | Gömleğinin desenini beğendim.
    process | süreç | It's a long process. | Uzun bir süreç.
    procedure | prosedür, işlem | Follow the safety procedure. | Güvenlik prosedürünü izle.
    method | yöntem | What method do you use? | Hangi yöntemi kullanıyorsun?
    technique | teknik | It's a simple breathing technique. | Basit bir nefes tekniği.
    system | sistem | The system is down. | Sistem çöktü.
    structure | yapı | The structure of the building is strong. | Binanın yapısı sağlam.
    model | model | What model is your car? | Araban hangi model?
    standard | standart, seviye | The food here is high standard. | Buradaki yemekler yüksek kalitede.
    option | seçenek | You have two options. | İki seçeneğin var.
    alternative | alternatif, seçenek | Is there an alternative? | Bir alternatif var mı?
    possibility | olasılık | There's a possibility of rain. | Yağmur ihtimali var.
    advantage | avantaj | It has many advantages. | Birçok avantajı var.
    benefit | fayda | What are the benefits? | Faydaları neler?
    disadvantage | dezavantaj | The main disadvantage is the price. | Asıl dezavantajı fiyatı.
    fault | kusur, hata | It's not your fault. | Senin hatan değil.
    weakness | zayıflık | Chocolate is my weakness. | Çikolata benim zaafım.
    strength | güç / güçlü yön | What are your strengths? | Güçlü yönlerin neler?
    power | güç / elektrik | The power went out. | Elektrik kesildi.
    force | kuvvet, zorlamak | Don't force it. | Zorlama.
    balance | denge / bakiye | I lost my balance and fell. | Dengemi kaybedip düştüm.
    limit | sınır | There's a time limit. | Bir süre sınırı var.
    edge | kenar | Don't sit on the edge. | Kenarda oturma.
    surface | yüzey | The surface is very hot. | Yüzey çok sıcak.
    shape | şekil, form | I'm in bad shape. | Formum kötü.
    side | taraf, yan | Whose side are you on? | Sen kimin tarafındasın?
    top | üst, tepe | It's on top of the fridge. | Buzdolabının üstünde.
    bottom | alt, dip | Read it from top to bottom. | Baştan sona oku.
    middle | orta | I'm in the middle of something. | Bir şeyin ortasındayım.
    center | merkez | It's in the city center. | Şehir merkezinde.
    background | arka plan, geçmiş | There's a lot of noise in the background. | Arkada çok gürültü var.
    gap | boşluk, aralık | Mind the gap. | Boşluğa dikkat edin.
    zone | bölge | It's a no-parking zone. | Park yasağı olan bir bölge.
    track | iz, parkur / şarkı | This is my favorite track on the album. | Albümdeki en sevdiğim parça bu.
    symbol | sembol | What does this symbol mean? | Bu sembol ne anlama geliyor?

    # Toplum, kurum ve diğer
    service | hizmet, servis | The service here is great. | Buradaki hizmet harika.
    facility | tesis, olanak | The hotel has great facilities. | Otelin harika olanakları var.
    equipment | ekipman, donanım | We need new equipment. | Yeni ekipmana ihtiyacımız var.
    material | malzeme | What material is this made of? | Bu hangi malzemeden yapılmış?
    resource | kaynak | We don't have enough resources. | Yeterli kaynağımız yok.
    source | kaynak | What's your source? | Kaynağın ne?
    property | mülk / özellik | This is private property. | Burası özel mülk.
    possession | eşya, sahip olunan şey | Keep your possessions with you. | Eşyalarını yanında tut.
    stuff | şey(ler), eşya | Where's all my stuff? | Bütün eşyalarım nerede?
    thing | şey | What's that thing? | O şey ne?
    object | nesne, cisim | There's a strange object in the sky. | Gökyüzünde tuhaf bir cisim var.
    member | üye | Are you a member? | Üye misiniz?
    leadership | liderlik | He showed great leadership. | Büyük bir liderlik gösterdi.
    leader | lider | Who's the leader of the group? | Grubun lideri kim?
    hero | kahraman | You're my hero! | Sen benim kahramanımsın!
    master | usta, efendi | He's a master of his craft. | Mesleğinde usta.
    speaker | konuşmacı / hoparlör | The speakers are too loud. | Hoparlörler çok yüksek.
    listener | dinleyici | She's a good listener. | İyi bir dinleyicidir.
    critic | eleştirmen | The critics loved the movie. | Eleştirmenler filme bayıldı.
    criticism | eleştiri | He can't take criticism. | Eleştiriyi kaldıramıyor.
    criticize | eleştirmek | Stop criticizing everything. | Her şeyi eleştirmeyi bırak.
    editor | editör | She's the editor of a magazine. | Bir derginin editörü.
    poet | şair | He's a famous poet. | Ünlü bir şair.
    poetry | şiir (genel) | I don't really get poetry. | Şiirden pek anlamam.
    literature | edebiyat | She studied English literature. | İngiliz edebiyatı okudu.
    tale | masal, hikâye | It's an old fairy tale. | Eski bir peri masalı.
    journal | günlük, dergi | I write in my journal every night. | Her gece günlüğüme yazarım.
    exhibition | sergi | Let's go to the photo exhibition. | Fotoğraf sergisine gidelim.
    studio | stüdyo | They recorded it in a small studio. | Küçük bir stüdyoda kaydettiler.
    architecture | mimari | I love the architecture here. | Buranın mimarisine bayılıyorum.
    landscape | manzara, peyzaj | What a beautiful landscape! | Ne güzel bir manzara!
    atmosphere | atmosfer, hava | The café has a nice atmosphere. | Kafenin hoş bir havası var.
    silence | sessizlik | There was a long silence. | Uzun bir sessizlik oldu.
    tone | ton, ses tonu | Don't use that tone with me. | Benimle o ses tonuyla konuşma.
    beauty | güzellik | Beauty is in the eye of the beholder. | Güzellik bakanın gözündedir.
    appearance | görünüş, ortaya çıkma | Don't judge by appearance. | Görünüşe göre yargılama.
    death | ölüm | His death was a shock. | Ölümü şok ediciydi.
    die | ölmek | My phone is about to die. | Telefonum ölmek üzere.
    cancer | kanser | She beat cancer. | Kanseri yendi.
    agreement | anlaşma | We reached an agreement. | Bir anlaşmaya vardık.
    arrangement | düzenleme, ayarlama | We made arrangements for the trip. | Gezi için ayarlamaları yaptık.
    commitment | bağlılık, taahhüt | It's a big commitment. | Büyük bir sorumluluk.
    obligation | yükümlülük | You're under no obligation to buy. | Satın alma zorunluluğun yok.
    proposal | teklif, öneri | He made a marriage proposal. | Evlenme teklif etti.
    propose | önermek / evlenme teklif etmek | He proposed to her on the beach. | Ona sahilde evlenme teklif etti.
    recommendation | tavsiye | Thanks for the recommendation. | Tavsiye için teşekkürler.
    investment | yatırım | It's a good investment. | İyi bir yatırım.
    fund | fon, fonlamak | We're raising funds for the school. | Okul için para topluyoruz.
    grant | burs, hibe / vermek | She got a grant to study abroad. | Yurt dışında okumak için burs aldı.
    sponsor | sponsor | Who's the sponsor of the event? | Etkinliğin sponsoru kim?
    estate | mülk, arazi / emlak | He works in real estate. | Emlak sektöründe çalışıyor.
    land | arazi, kara / inmek | The plane landed on time. | Uçak zamanında indi.
    country | ülke / kırsal | Which country are you from? | Hangi ülkedensin?
    department | bölüm, departman | Which department do you work in? | Hangi departmanda çalışıyorsun?
    institution | kurum | It's a respected institution. | Saygın bir kurum.
    association | dernek, ilişki | She joined a local association. | Yerel bir derneğe katıldı.
    sector | sektör | He works in the private sector. | Özel sektörde çalışıyor.
    consumer | tüketici | Consumers want cheaper prices. | Tüketiciler daha ucuz fiyat istiyor.
    producer | yapımcı, üretici | He's a music producer. | Müzik yapımcısı.
    servant | hizmetçi, hizmetkâr | I'm not your servant! | Ben senin hizmetçin değilim!
    guard | bekçi, korumak | The guard let us in. | Bekçi bizi içeri aldı.
    prisoner | mahkûm, tutsak | The prisoners escaped at night. | Mahkûmlar gece kaçtı.
    trial | duruşma / deneme | Start your free trial today. | Ücretsiz denemeni bugün başlat.
    revolution | devrim | It was a revolution in technology. | Teknolojide bir devrimdi.
    shelter | barınak, sığınak | We took shelter from the rain. | Yağmurdan korunmak için bir yere sığındık.
    sample | numune, örnek | Can I try a free sample? | Ücretsiz bir numune deneyebilir miyim?
    category | kategori | Choose a category. | Bir kategori seç.
    unit | birim, ünite | Read unit five for homework. | Ödev olarak beşinci üniteyi oku.
    element | unsur, öğe | Trust is a key element. | Güven temel bir unsur.
    factor | etken, faktör | Price is the main factor. | Fiyat ana etken.
    aspect | yön, açı | Look at every aspect of the problem. | Sorunun her yönüne bak.
    value | değer | It's good value for money. | Fiyatına göre iyi.
    importance | önem | Don't underestimate its importance. | Önemini küçümseme.
    content | içerik | I like his content on YouTube. | YouTube'daki içeriklerini beğeniyorum.
    context | bağlam | It depends on the context. | Bağlama göre değişir.
    theme | tema | What's the theme of the party? | Partinin teması ne?
    term | terim / dönem | What does this term mean? | Bu terim ne anlama geliyor?
    expression | ifade, deyim | That's a common expression. | Yaygın bir ifade.
    statement | açıklama, ifade | The police made a statement. | Polis bir açıklama yaptı.
    description | tarif, betimleme | Read the product description. | Ürün açıklamasını oku.
    introduction | giriş, tanıştırma | The introduction is too long. | Giriş kısmı çok uzun.
    conclusion | sonuç (çıkarım) | What's your conclusion? | Vardığın sonuç ne?
    outline | taslak, ana hatlar | Give me a quick outline. | Bana kısaca ana hatlarını anlat.
    passage | pasaj, metin parçası / koridor | Read the passage and answer. | Metni oku ve cevapla.
    sequence | sıra, dizi | Put them in the right sequence. | Onları doğru sıraya koy.
    chart | çizelge, grafik | Look at the chart. | Grafiğe bak.
    column | sütun, köşe yazısı | Write your name in the first column. | Adını ilk sütuna yaz.
    sheet | sayfa (kâğıt), çarşaf | Give me a sheet of paper. | Bana bir sayfa kâğıt ver.
    tape | bant | Do you have some tape? | Biraz bandın var mı?
    stamp | pul, damga | I need a stamp for this letter. | Bu mektup için pula ihtiyacım var.
    chain | zincir | It's a big restaurant chain. | Büyük bir restoran zinciri.
    string | ip, sicim / tel | Tie it with string. | İple bağla.
    net | ağ, file | The ball hit the net. | Top fileye çarptı.
    frame | çerçeve | I bought a frame for the photo. | Fotoğraf için bir çerçeve aldım.
    layer | katman | Wear layers, it's cold. | Kat kat giyin, hava soğuk.
    angle | açı | Take the photo from a different angle. | Fotoğrafı farklı bir açıdan çek.
    curve | viraj, eğri | Slow down before the curve. | Virajdan önce yavaşla.
    slope | yokuş, eğim | The slope is too steep. | Yokuş çok dik.
    cycle | döngü / bisiklet sürmek | I cycle to work. | İşe bisikletle gidiyorum.
    trick | numara, hile | It's an old trick. | Eski bir numara.
    shot | atış / fotoğraf karesi / iğne | Nice shot! | Güzel atış!
    pitch | saha / ses perdesi | The players are on the pitch. | Oyuncular sahada.
    panel | panel, kurul | There's a panel of judges. | Bir jüri heyeti var.
    mission | görev | Mission accomplished! | Görev tamamlandı!
    objective | hedef, amaç | What's the main objective? | Ana hedef ne?
    initiative | girişim, inisiyatif | Take the initiative. | İnisiyatif al.
    reduction | azalma, indirim | There's a big price reduction. | Büyük bir fiyat indirimi var.
    loss | kayıp | Sorry for your loss. | Başınız sağ olsun.
    # Diğer sık kelimeler
    active | aktif, hareketli | My grandma is still very active. | Büyükannem hâlâ çok hareketli.
    air | hava | Let's get some fresh air. | Biraz temiz hava alalım.
    adopt | evlat edinmek, sahiplenmek | We adopted a dog from the shelter. | Barınaktan bir köpek sahiplendik.
    brief | kısa | Let's keep it brief. | Kısa tutalım.
    cell | hücre / cep telefonu | Call me on my cell. | Beni cep telefonumdan ara.
    chip | cips / çip | Do you want some chips? | Biraz cips ister misin?
    discipline | disiplin | Learning a language takes discipline. | Dil öğrenmek disiplin ister.
    even | bile / çift (sayı) | Even my dad liked it. | Babam bile beğendi.
    far | uzak, çok daha | Is it far? | Uzak mı?
    further | daha ileri, daha fazla | Call me if you need further help. | Daha fazla yardıma ihtiyacın olursa ara.
    figure | rakam / figür, şekil | Sales figures are up. | Satış rakamları yükseldi.
    foot | ayak / fit (ölçü) | My foot hurts. | Ayağım ağrıyor.
    low | alçak, düşük | The battery is low. | Şarj azaldı.
    less | daha az | I should eat less sugar. | Daha az şeker yemeliyim.
    react | tepki vermek | How did he react? | Nasıl tepki verdi?
    simply | sadece, basitçe | I simply forgot. | Sadece unuttum.
    unknown | bilinmeyen | The cause is still unknown. | Sebebi hâlâ bilinmiyor.
    yeah | evet (konuşma dili) | Yeah, sure. Why not? | Evet, tabii. Neden olmasın?
    overall | genel olarak, toplam | Overall, it was a good trip. | Genel olarak iyi bir geziydi.
    round | tur, yuvarlak / ısmarlama (içki) | This round is on me. | Bu tur benden.
    mixture | karışım | It's a mixture of milk and honey. | Süt ve bal karışımı.
    preparation | hazırlık | The party needs a lot of preparation. | Parti çok hazırlık istiyor.
    discovery | keşif | It was an amazing discovery. | Harika bir keşifti.
    operation | ameliyat / işlem, operasyon | The operation went well. | Ameliyat iyi geçti.
    agent | temsilci, ajan | Talk to your travel agent. | Seyahat acentenle konuş.
    approximately | yaklaşık olarak | It takes approximately two hours. | Yaklaşık iki saat sürüyor.
    construction | inşaat | There's construction on the main road. | Ana yolda inşaat var.
    investigation | soruşturma, inceleme | The police started an investigation. | Polis soruşturma başlattı.
    deeply | derinden | I'm deeply sorry. | Çok derinden üzgünüm.
    heavily | yoğun bir şekilde, şiddetle | It's raining heavily. | Şiddetli yağmur yağıyor.
    primary | birincil, ilk / ilkokul | My kids go to primary school. | Çocuklarım ilkokula gidiyor.
        """
}
