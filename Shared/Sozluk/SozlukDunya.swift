import Foundation

/// Sözlük 4: şehir, ulaşım, seyahat, doğa ve hava, haberler ve toplum, eğlence, spor ve sanat.
/// Biçim: `ingilizce | türkçe | örnek | örneğin türkçesi`. Kaynak ve kurallar: WordList.swift.
extension WordList {
    static let worldText = """
    # Şehir ve yer
    district | semt, bölge | This is the business district. | Burası iş bölgesi.
    neighborhood | mahalle, semt | It's a safe neighborhood. | Güvenli bir mahalle.
    region | bölge | It rains a lot in this region. | Bu bölgede çok yağmur yağar.
    urban | kentsel | Urban life is stressful. | Şehir hayatı stresli.
    rural | kırsal | They moved to a rural area. | Kırsal bir bölgeye taşındılar.
    downtown | şehir merkezi | Let's meet downtown. | Şehir merkezinde buluşalım.
    square | meydan / kare | Meet me in the main square. | Ana meydanda buluşalım.
    corner | köşe | The shop is on the corner. | Dükkân köşede.
    block | blok, sokak arası | It's two blocks from here. | Buradan iki sokak ötede.
    tower | kule | You can see the tower from here. | Kuleyi buradan görebilirsin.
    bridge | köprü | Cross the bridge and turn left. | Köprüyü geç ve sola dön.
    gallery | galeri | We visited an art gallery. | Bir sanat galerisini gezdik.
    castle | kale, şato | There's an old castle on the hill. | Tepede eski bir kale var.
    pub | bar, birahane | Let's meet at the pub. | Barda buluşalım.
    cafe | kafe | Let's grab a coffee at the cafe. | Kafede bir kahve içelim.
    pharmacy | eczane | Is there a pharmacy nearby? | Yakında eczane var mı?
    prison | hapishane | He spent two years in prison. | İki yıl hapiste yattı.
    court | mahkeme / kort | The case goes to court next month. | Dava gelecek ay mahkemeye gidiyor.
    location | konum, yer | Send me your location. | Bana konumunu gönder.
    locate | yerini bulmak / konumlanmak | The hotel is located near the beach. | Otel sahile yakın konumda.
    direction | yön, tarif | Can you give me directions? | Bana yol tarifi verebilir misin?
    distance | mesafe | It's within walking distance. | Yürüme mesafesinde.
    nearby | yakında, yakındaki | Is there a bank nearby? | Yakında banka var mı?
    entrance | giriş | Meet me at the main entrance. | Ana girişte buluşalım.
    exit | çıkış | Where's the exit? | Çıkış nerede?
    crowd | kalabalık | There was a huge crowd outside. | Dışarıda büyük bir kalabalık vardı.
    crowded | kalabalık (yer) | The bus is always crowded. | Otobüs hep kalabalık.
    noise | gürültü | What's that noise? | O ses ne?
    noisy | gürültülü | The street is really noisy. | Sokak gerçekten gürültülü.

    # Ulaşım ve seyahat
    route | güzergâh, yol | What's the fastest route? | En hızlı yol hangisi?
    path | patika, yol | Follow the path to the lake. | Göle giden patikayı izle.
    highway | otoyol | Take the highway, it's faster. | Otoyoldan git, daha hızlı.
    vehicle | araç, taşıt | Park your vehicle here. | Aracınızı buraya park edin.
    van | minibüs, kamyonet | We rented a van for the move. | Taşınma için kamyonet kiraladık.
    truck | kamyon | A big truck blocked the road. | Büyük bir kamyon yolu kapattı.
    motor | motor | It has an electric motor. | Elektrikli bir motoru var.
    fuel | yakıt | We're low on fuel. | Yakıtımız azaldı.
    gas | benzin / gaz | We need to stop for gas. | Benzin için durmamız lazım.
    tank | depo / tank | Fill up the tank, please. | Depoyu doldurun lütfen.
    passenger | yolcu | The bus had only three passengers. | Otobüste sadece üç yolcu vardı.
    transport | ulaşım, taşımak | Public transport is cheap here. | Burada toplu taşıma ucuz.
    platform | peron / platform | The train leaves from platform 4. | Tren 4. perondan kalkıyor.
    fare | bilet ücreti | The bus fare went up. | Otobüs ücreti arttı.
    aircraft | uçak | The aircraft landed safely. | Uçak güvenle indi.
    airline | havayolu | Which airline are you flying with? | Hangi havayoluyla uçuyorsun?
    boarding | uçağa biniş | Boarding starts at 6:30. | Biniş 6.30'da başlıyor.
    luggage | bagaj | My luggage didn't arrive. | Bagajım gelmedi.
    border | sınır | We crossed the border at night. | Sınırı gece geçtik.
    customs | gümrük | We waited an hour at customs. | Gümrükte bir saat bekledik.
    abroad | yurt dışı, yurt dışında | Have you ever lived abroad? | Hiç yurt dışında yaşadın mı?
    tour | tur | We took a tour of the city. | Şehir turu yaptık.
    tourism | turizm | The town lives on tourism. | Kasaba turizmle geçiniyor.
    accommodation | konaklama | The price includes accommodation. | Fiyata konaklama dahil.
    reservation | rezervasyon | I have a reservation for two. | İki kişilik rezervasyonum var.
    resort | tatil köyü | We stayed at a beach resort. | Bir sahil tatil köyünde kaldık.
    tent | çadır | We slept in a tent. | Çadırda uyuduk.
    guide | rehber | Our guide spoke three languages. | Rehberimiz üç dil konuşuyordu.
    arrival | varış | Check the arrival time. | Varış saatine bak.
    depart | kalkmak, ayrılmak | The bus departs at noon. | Otobüs öğlen kalkıyor.
    delay | gecikme, ertelemek | Sorry for the delay. | Gecikme için özür dilerim.
    cross | karşıdan karşıya geçmek | Look both ways before you cross. | Karşıya geçmeden önce iki tarafa da bak.
    straight | düz, dosdoğru | Go straight ahead. | Dümdüz ilerle.
    lost | kaybolmuş | I think we're lost. | Sanırım kaybolduk.
    sail | yelken açmak, denize açılmak | We sailed around the island. | Adanın etrafında tekneyle dolaştık.
    port | liman | The ship stays in port for a day. | Gemi bir gün limanda kalıyor.
    rush | acele, koşuşturma | Sorry, I'm in a rush. | Kusura bakma, acelem var.

    # Doğa ve hava
    nature | doğa | I love being out in nature. | Doğada olmayı seviyorum.
    environment | çevre | We need to protect the environment. | Çevreyi korumalıyız.
    climate | iklim | The climate here is mild. | Buranın iklimi ılıman.
    temperature | sıcaklık, ateş | The temperature dropped below zero. | Sıcaklık sıfırın altına düştü.
    forecast | hava tahmini | The forecast says rain tomorrow. | Hava tahmini yarın yağmur diyor.
    storm | fırtına | A big storm is coming. | Büyük bir fırtına geliyor.
    wind | rüzgâr | The wind is really strong today. | Bugün rüzgâr çok sert.
    cloud | bulut | There isn't a cloud in the sky. | Gökyüzünde tek bir bulut yok.
    fog | sis | The flight was delayed because of fog. | Uçuş sis yüzünden ertelendi.
    freeze | donmak | I'm freezing! | Donuyorum!
    wet | ıslak | My shoes are wet. | Ayakkabılarım ıslak.
    dry | kuru, kurutmak | Is the paint dry yet? | Boya kurudu mu?
    flood | sel | The flood destroyed many homes. | Sel birçok evi yıktı.
    earthquake | deprem | Did you feel the earthquake? | Depremi hissettin mi?
    disaster | felaket | The trip was a total disaster. | Gezi tam bir felaketti.
    shine | parlamak | The sun is shining. | Güneş parlıyor.
    sunset | gün batımı | Let's watch the sunset. | Gün batımını izleyelim.
    shadow | gölge | I saw a shadow at the window. | Pencerede bir gölge gördüm.
    sky | gökyüzü | The sky is so clear tonight. | Gökyüzü bu gece çok açık.
    earth | dünya, toprak | The Earth goes around the sun. | Dünya güneşin etrafında döner.
    planet | gezegen | Mars is the red planet. | Mars kızıl gezegendir.
    universe | evren | The universe is huge. | Evren çok büyük.
    ocean | okyanus | We swam in the ocean. | Okyanusta yüzdük.
    coast | kıyı, sahil | We drove along the coast. | Sahil boyunca arabayla gittik.
    sand | kum | The sand is so hot. | Kum çok sıcak.
    lake | göl | We went swimming in the lake. | Gölde yüzmeye gittik.
    valley | vadi | The village is in a green valley. | Köy yeşil bir vadide.
    hill | tepe | Our house is on a hill. | Evimiz bir tepede.
    desert | çöl | It's hot in the desert. | Çölde hava sıcak.
    forest | orman | We got lost in the forest. | Ormanda kaybolduk.
    wood | odun, tahta / koru | Put more wood on the fire. | Ateşe biraz daha odun at.
    wooden | ahşap | It's an old wooden house. | Eski ahşap bir ev.
    rock | kaya / rock müzik | He sat on a rock. | Bir kayanın üstüne oturdu.
    stone | taş | The walls are made of stone. | Duvarlar taştan.
    soil | toprak | The soil here is good for grapes. | Buranın toprağı üzüme iyi gelir.
    seed | tohum | Plant the seeds in spring. | Tohumları ilkbaharda ek.
    root | kök | The tree has deep roots. | Ağacın kökleri derin.
    leaf | yaprak | The leaves are turning yellow. | Yapraklar sararıyor.
    branch | dal / şube | A branch fell on the car. | Arabanın üstüne bir dal düştü.
    grass | çim, ot | Don't walk on the grass. | Çimlere basmayın.
    crop | ürün, mahsul | The rain ruined the crops. | Yağmur mahsulü mahvetti.
    pet | evcil hayvan | Do you have any pets? | Evcil hayvanın var mı?
    creature | yaratık, canlı | What a strange creature! | Ne tuhaf bir yaratık!
    species | tür (canlı) | This species is very rare. | Bu tür çok nadir.
    wild | vahşi, yabani | Don't feed the wild animals. | Vahşi hayvanları beslemeyin.
    wing | kanat | The bird hurt its wing. | Kuş kanadını incitti.
    tail | kuyruk | The dog is wagging its tail. | Köpek kuyruğunu sallıyor.
    shell | kabuk, deniz kabuğu | We collected shells on the beach. | Sahilde deniz kabuğu topladık.
    hunt | avlamak | Cats love to hunt mice. | Kediler fare avlamayı sever.
    energy | enerji | I have no energy today. | Bugün hiç enerjim yok.
    solar | güneş (enerjisi) | We have solar panels on the roof. | Çatıda güneş panellerimiz var.
    pollution | kirlilik | Air pollution is a big problem. | Hava kirliliği büyük bir sorun.
    recycle | geri dönüştürmek | We recycle all our bottles. | Bütün şişelerimizi geri dönüştürüyoruz.
    plastic | plastik | Avoid plastic bags. | Plastik poşetten kaçın.
    metal | metal | The box is made of metal. | Kutu metalden.
    steel | çelik | It's a steel door. | Çelik bir kapı.
    iron | demir / ütü, ütülemek | I need to iron my shirt. | Gömleğimi ütülemem lazım.
    silver | gümüş | She wore a silver ring. | Gümüş bir yüzük takıyordu.
    gold | altın | Is it real gold? | Gerçek altın mı?
    coal | kömür | The old power plant burned coal. | Eski santral kömür yakıyordu.
    liquid | sıvı | No liquids in your hand luggage. | El bagajında sıvı olmasın.
    solid | katı, sağlam | The ice is solid now. | Buz artık katı.

    # Haberler ve toplum
    headline | manşet | Did you see today's headlines? | Bugünkü manşetleri gördün mü?
    media | medya | The media loves this story. | Medya bu habere bayılıyor.
    broadcast | yayın, yayınlamak | The match will be broadcast live. | Maç canlı yayınlanacak.
    channel | kanal | What channel is the game on? | Maç hangi kanalda?
    society | toplum | Social media changed society. | Sosyal medya toplumu değiştirdi.
    social | sosyal | She's very active on social media. | Sosyal medyada çok aktif.
    community | topluluk, toplum | It's a friendly community. | Cana yakın bir topluluk.
    public | halk, kamu, herkese açık | Is this a public beach? | Burası halk plajı mı?
    private | özel | This is private property. | Burası özel mülk.
    population | nüfus | What's the population of Istanbul? | İstanbul'un nüfusu ne kadar?
    government | hükümet | The government raised taxes. | Hükümet vergileri artırdı.
    politics | siyaset | I'm not interested in politics. | Siyasetle ilgilenmiyorum.
    political | siyasi | They had a political debate. | Siyasi bir tartışma yaptılar.
    politician | siyasetçi | Politicians make a lot of promises. | Siyasetçiler çok söz verir.
    president | cumhurbaşkanı, başkan | The president gave a speech. | Cumhurbaşkanı bir konuşma yaptı.
    minister | bakan | The minister resigned. | Bakan istifa etti.
    election | seçim | Who won the election? | Seçimi kim kazandı?
    vote | oy, oy vermek | Did you vote? | Oy verdin mi?
    elect | seçmek (oyla) | She was elected mayor. | Belediye başkanı seçildi.
    law | yasa, hukuk | It's against the law. | Yasalara aykırı.
    legal | yasal | Is it legal to park here? | Buraya park etmek yasal mı?
    illegal | yasa dışı | Downloading movies is illegal. | Film indirmek yasa dışı.
    policy | politika, kural (kurum) | What's your return policy? | İade politikanız ne?
    freedom | özgürlük | Freedom of speech is important. | İfade özgürlüğü önemli.
    justice | adalet | They want justice for their son. | Oğulları için adalet istiyorlar.
    crime | suç | Crime is down this year. | Bu yıl suç oranı düştü.
    criminal | suçlu | The criminal escaped. | Suçlu kaçtı.
    steal | çalmak (hırsızlık) | Someone stole my bike. | Biri bisikletimi çaldı.
    thief | hırsız | The thief ran away. | Hırsız kaçtı.
    murder | cinayet | It was a murder mystery. | Bir cinayet gizemiydi.
    arrest | tutuklamak | The police arrested two men. | Polis iki adamı tutukladı.
    victim | kurban, mağdur | The victim is in hospital. | Mağdur hastanede.
    witness | tanık | Were there any witnesses? | Hiç tanık var mıydı?
    evidence | kanıt, delil | There's no evidence. | Hiç kanıt yok.
    violence | şiddet | There's too much violence in movies. | Filmlerde çok fazla şiddet var.
    violent | şiddetli, şiddet içeren | It's a very violent game. | Çok şiddet içeren bir oyun.
    attack | saldırı, saldırmak | The dog attacked a child. | Köpek bir çocuğa saldırdı.
    war | savaş | My grandfather fought in the war. | Dedem savaşta savaştı.
    army | ordu | He joined the army at eighteen. | On sekizinde orduya katıldı.
    soldier | asker | The soldiers came home. | Askerler eve döndü.
    military | askeri | He did his military service. | Askerliğini yaptı.
    weapon | silah | Drop your weapon! | Silahını bırak!
    gun | tabanca, silah | He pulled out a gun. | Silah çıkardı.
    battle | muharebe, savaş | It's a battle every morning to get up. | Her sabah kalkmak tam bir savaş.
    enemy | düşman | Don't make enemies. | Düşman edinme.
    peace | barış, huzur | I just want some peace and quiet. | Sadece biraz huzur ve sessizlik istiyorum.
    protest | protesto, protesto etmek | Thousands joined the protest. | Binlerce kişi protestoya katıldı.
    issue | sorun, mesele / sayı | That's not the issue. | Mesele o değil.
    crisis | kriz | The country is in an economic crisis. | Ülke ekonomik bir kriz içinde.
    economy | ekonomi | The economy is doing badly. | Ekonomi kötü gidiyor.
    economic | ekonomik | Economic growth slowed down. | Ekonomik büyüme yavaşladı.
    religion | din | We don't talk about religion. | Din hakkında konuşmayız.
    religious | dindar, dini | Her family is very religious. | Ailesi çok dindar.
    cultural | kültürel | There are big cultural differences. | Büyük kültürel farklılıklar var.
    tradition | gelenek | It's a family tradition. | Bu bir aile geleneği.
    traditional | geleneksel | We had a traditional Turkish breakfast. | Geleneksel bir Türk kahvaltısı yaptık.
    custom | gelenek, âdet | It's a local custom. | Bu yerel bir âdet.
    ceremony | tören | The wedding ceremony was beautiful. | Düğün töreni çok güzeldi.
    nation | ulus, millet | The whole nation watched the game. | Bütün ülke maçı izledi.
    national | ulusal | It's a national holiday. | Resmi bir bayram.
    international | uluslararası | It's an international school. | Uluslararası bir okul.
    global | küresel | Global warming is real. | Küresel ısınma gerçek.
    foreign | yabancı (ülke) | Do you speak any foreign languages? | Hiç yabancı dil konuşuyor musun?
    royal | kraliyet | The royal family visited the city. | Kraliyet ailesi şehri ziyaret etti.
    king | kral | The king lived in the castle. | Kral kalede yaşıyordu.
    queen | kraliçe | She's the queen of the party. | Partinin kraliçesi o.
    survey | anket | Please fill out our short survey. | Lütfen kısa anketimizi doldurun.
    statistic | istatistik | The statistics don't lie. | İstatistikler yalan söylemez.

    # Eğlence, spor ve sanat
    entertainment | eğlence | What do you do for entertainment? | Eğlence için ne yaparsın?
    series | dizi | I finished the whole series in a week. | Bütün diziyi bir haftada bitirdim.
    episode | bölüm (dizi) | Just one more episode! | Sadece bir bölüm daha!
    season | sezon, mevsim | The new season comes out in March. | Yeni sezon martta çıkıyor.
    scene | sahne | That was the best scene in the movie. | Filmin en iyi sahnesi oydu.
    comedy | komedi | I prefer comedies. | Komedileri tercih ederim.
    horror | korku (türü) | I can't watch horror movies alone. | Korku filmlerini yalnız izleyemem.
    drama | dram | It's a drama about a family. | Bir aile hakkında bir dram.
    plot | olay örgüsü, konu | The plot was hard to follow. | Konuyu takip etmek zordu.
    ending | son (hikâye) | I didn't like the ending. | Sonunu beğenmedim.
    spoiler | sürprizbozan | No spoilers, please! | Lütfen spoiler verme!
    audience | seyirci, izleyici | The audience loved it. | Seyirci bayıldı.
    performance | performans, gösteri | What a great performance! | Ne harika bir performans!
    perform | sahne almak, yapmak | The band performs every Friday. | Grup her cuma sahne alıyor.
    musical | müzikal, müzikle ilgili | Do you play any musical instruments? | Herhangi bir enstrüman çalıyor musun?
    instrument | enstrüman, alet | The piano is a hard instrument. | Piyano zor bir enstrüman.
    tune | melodi, ezgi | I can't get that tune out of my head. | O melodi kafamdan çıkmıyor.
    voice | ses (insan) | She has a beautiful voice. | Çok güzel bir sesi var.
    portrait | portre | She painted my portrait. | Portremi yaptı.
    designer | tasarımcı | She's a fashion designer. | Moda tasarımcısı.
    creative | yaratıcı | That's a creative idea. | Yaratıcı bir fikir.
    novel | roman | I'm reading a great novel. | Harika bir roman okuyorum.
    fiction | kurgu | I prefer fiction to history. | Kurguyu tarihe tercih ederim.
    poem | şiir | He wrote her a poem. | Ona bir şiir yazdı.
    author | yazar | Who's the author of this book? | Bu kitabın yazarı kim?
    celebrate | kutlamak | Let's celebrate! | Hadi kutlayalım!
    gift | hediye | Thanks for the gift! | Hediye için teşekkürler!
    prize | ödül | She won first prize. | Birincilik ödülünü kazandı.
    award | ödül | The film won three awards. | Film üç ödül kazandı.
    athlete | atlet, sporcu | She's a professional athlete. | Profesyonel bir sporcu.
    coach | antrenör, koç | The coach was really angry. | Antrenör çok kızgındı.
    champion | şampiyon | They're the world champions. | Dünya şampiyonları onlar.
    league | lig | They're top of the league. | Ligin zirvesindeler.
    tournament | turnuva | We won the tournament! | Turnuvayı kazandık!
    beat | yenmek / atmak (kalp) | We beat them easily. | Onları kolayca yendik.
    defeat | yenilgi, yenmek | It was a painful defeat. | Acı bir yenilgiydi.
    victory | zafer | What a victory! | Ne zafer ama!
    winner | kazanan | And the winner is... | Ve kazanan...
    opponent | rakip | Never underestimate your opponent. | Rakibini asla küçümseme.
    rival | rakip, ezeli rakip | They're old rivals. | Ezeli rakipler.
    fan | hayran, taraftar | I'm a big fan of yours. | Büyük hayranınızım.
    supporter | taraftar, destekçi | The supporters sang all night. | Taraftarlar bütün gece şarkı söyledi.
    training | antrenman, eğitim | Training starts at seven. | Antrenman yedide başlıyor.
    race | yarış / ırk | Who won the race? | Yarışı kim kazandı?
    ski | kayak yapmak | I learned to ski last winter. | Geçen kış kayak yapmayı öğrendim.
    golf | golf | My dad plays golf on Sundays. | Babam pazar günleri golf oynar.
    """
}
