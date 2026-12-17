import Foundation

/// Sözlük 10: ileri seviye (C1). Oxford 5000'in C1 kelimelerinden günlük hayatta, haberlerde, oyunlarda
/// ve yazışmalarda işe yarayanlar; bunlarla kurulan deyimler ve cümleler.
/// Biçim: `ingilizce | türkçe | örnek | örneğin türkçesi`. Kaynak ve kurallar: WordList.swift.
extension WordList {
    static let advancedText = """
    # İleri: duygu ve karakter
    affection | sevgi, şefkat | She looked at him with affection. | Ona sevgiyle baktı.
    compassion | merhamet, şefkat | Show a little compassion. | Biraz merhamet göster.
    curiosity | merak | I opened it out of curiosity. | Meraktan açtım.
    eager | hevesli, istekli | The kids were eager to start. | Çocuklar başlamaya hevesliydi.
    reluctant | gönülsüz, isteksiz | He was reluctant to help. | Yardım etmeye pek gönüllü değildi.
    frustrated | hayal kırıklığına uğramış, bıkkın | I'm so frustrated with this game. | Bu oyundan çok bıktım.
    frustrating | sinir bozucu | Waiting in line is so frustrating. | Sırada beklemek çok sinir bozucu.
    frustration | hayal kırıklığı, bıkkınlık | He threw his phone in frustration. | Sinirden telefonunu fırlattı.
    thrilled | çok mutlu, heyecandan uçan | I'm thrilled to be here. | Burada olduğum için çok mutluyum.
    grief | derin keder, yas | She's still dealing with her grief. | Hâlâ yasını yaşıyor.
    guilt | suçluluk duygusu | The guilt kept him up all night. | Suçluluk duygusu onu bütün gece uyutmadı.
    misery | sefalet, büyük mutsuzluk | Stop the misery and just call her. | Kendine eziyet etmeyi bırak da onu ara.
    distress | sıkıntı, ızdırap | The animal was clearly in distress. | Hayvan belli ki sıkıntıdaydı.
    rage | öfke nöbeti, hiddet | He was shaking with rage. | Öfkeden titriyordu.
    outrage | infial, büyük öfke | The decision caused outrage. | Karar büyük öfkeye yol açtı.
    contempt | küçümseme, hor görme | She looked at him with contempt. | Ona küçümseyerek baktı.
    embarrassment | utanç, mahcubiyet | His face went red with embarrassment. | Yüzü utançtan kızardı.
    optimism | iyimserlik | I admire your optimism. | İyimserliğine hayranım.
    cynical | kuşkucu, her şeye kötü gözle bakan | Don't be so cynical. | Bu kadar kuşkucu olma.
    skeptical | şüpheci, kuşkulu | I'm a bit skeptical about this plan. | Bu plan konusunda biraz şüpheliyim.
    humble | alçakgönüllü, mütevazı | He's very humble about his success. | Başarısı konusunda çok mütevazı.
    loyalty | sadakat | I value loyalty above everything. | Sadakate her şeyden çok değer veririm.
    dignity | onur, haysiyet | She handled it with dignity. | Bunu onurlu bir şekilde karşıladı.
    conscience | vicdan | My conscience is clear. | Vicdanım rahat.
    wit | nükte, zekâ | I love her quick wit. | Hazırcevaplığına bayılıyorum.
    thoughtful | düşünceli, ince | That's so thoughtful of you. | Çok düşüncelisin.
    supportive | destek olan, destekçi | My family is very supportive. | Ailem bana çok destek oluyor.
    dedicated | kendini adamış, özverili | She's a dedicated teacher. | Kendini işine adamış bir öğretmen.
    competent | yetkin, ehil | He's a very competent manager. | Çok yetkin bir yönetici.
    decisive | kararlı, belirleyici | We need a decisive leader. | Kararlı bir lidere ihtiyacımız var.
    cautious | temkinli, ihtiyatlı | Be cautious with strangers online. | İnternette yabancılara karşı temkinli ol.
    hostile | düşmanca | The crowd was hostile. | Kalabalık düşmancaydı.
    vicious | acımasız, vahşi | It was a vicious attack. | Acımasız bir saldırıydı.
    obsession | takıntı | Coffee is my new obsession. | Kahve yeni takıntım.
    obsess | takıntı haline getirmek | Stop obsessing over your phone. | Telefonuna bu kadar takılma.
    temper | huy, öfke | He has a terrible temper. | Çok sinirli biri.
    prejudice | önyargı | We all have some prejudices. | Hepimizin bazı önyargıları var.
    stereotype | kalıp yargı, klişe | That's just a stereotype. | Bu sadece bir klişe.
    idiot | aptal, salak | I felt like an idiot. | Kendimi salak gibi hissettim.
    nonsense | saçmalık | That's complete nonsense. | Bu tamamen saçmalık.
    well-being | esenlik, iyi olma hali | Sleep is key for your well-being. | Uyku, iyi hissetmenin anahtarı.

    # İleri: fiiller
    exaggerate | abartmak | Don't exaggerate, it wasn't that bad. | Abartma, o kadar da kötü değildi.
    postpone | ertelemek | The match was postponed because of rain. | Maç yağmur yüzünden ertelendi.
    overlook | gözden kaçırmak | I overlooked a small detail. | Küçük bir ayrıntıyı gözden kaçırdım.
    overwhelm | bunaltmak, altında ezmek | All this work overwhelms me. | Bütün bu iş beni bunaltıyor.
    reassure | içini rahatlatmak | The doctor reassured me it was nothing. | Doktor bir şey olmadığını söyleyip içimi rahatlattı.
    resemble | benzemek | You really resemble your mother. | Annene gerçekten benziyorsun.
    persist | sürmek, ısrar etmek | If the pain persists, see a doctor. | Ağrı devam ederse doktora görün.
    endure | katlanmak, dayanmak | I can't endure another meeting like that. | Böyle bir toplantıya daha dayanamam.
    tolerate | hoş görmek, tahammül etmek | I won't tolerate rude behavior. | Kaba davranışa tahammül etmem.
    compromise | uzlaşma, orta yol bulmak | Let's find a compromise. | Bir orta yol bulalım.
    concede | kabullenmek, teslim etmek | He finally conceded that I was right. | Sonunda haklı olduğumu kabul etti.
    confront | yüzleşmek, karşı çıkmak | You need to confront the problem. | Sorunla yüzleşmen lazım.
    conceal | gizlemek | She couldn't conceal her joy. | Sevincini gizleyemedi.
    disclose | açıklamak, ifşa etmek | They didn't disclose the price. | Fiyatı açıklamadılar.
    retrieve | geri almak, kurtarmak (veri) | Can you retrieve the deleted files? | Silinen dosyaları geri getirebilir misin?
    resume | kaldığı yerden devam etmek | The game will resume after the break. | Oyun aradan sonra kaldığı yerden devam edecek.
    renew | yenilemek | I need to renew my passport. | Pasaportumu yenilemem lazım.
    expire | süresi dolmak | My subscription expires next week. | Aboneliğim gelecek hafta bitiyor.
    upgrade | yükseltmek, güncellemek | I upgraded to the premium plan. | Premium pakete geçtim.
    notify | bildirmek, haber vermek | We'll notify you when it ships. | Kargoya verilince size haber vereceğiz.
    congratulate | tebrik etmek | Let me congratulate you on your new job. | Yeni işin için seni tebrik edeyim.
    applaud | alkışlamak | The audience applauded for minutes. | Seyirci dakikalarca alkışladı.
    boast | övünmek | He's always boasting about his car. | Hep arabasıyla övünüyor.
    collaborate | iş birliği yapmak | We collaborated on the project. | Proje üzerinde birlikte çalıştık.
    compensate | telafi etmek, tazmin etmek | They compensated us for the delay. | Gecikme için bize tazminat verdiler.
    supervise | denetlemek, gözetmek | Kids must be supervised at the pool. | Çocuklar havuzda gözetim altında olmalı.
    interfere | karışmak, müdahale etmek | Don't interfere in my business. | İşime karışma.
    neglect | ihmal etmek | Don't neglect your health. | Sağlığını ihmal etme.
    provoke | kışkırtmak | Don't let him provoke you. | Seni kışkırtmasına izin verme.
    undermine | baltalamak, zayıflatmak | Don't undermine my authority. | Otoritemi sarsma.
    weaken | zayıflatmak, zayıflamak | The illness weakened him. | Hastalık onu zayıflattı.
    diminish | azalmak, küçülmek | The pain will diminish over time. | Acı zamanla azalacak.
    shrink | küçülmek, çekmek (kumaş) | My sweater shrank in the wash. | Kazağım yıkamada çekti.
    soak | ıslatmak, suya yatırmak | I got soaked in the rain. | Yağmurda sırılsıklam oldum.
    drown | boğulmak (suda) | I'm drowning in work. | İşten boğuluyorum.
    vanish | gözden kaybolmak | He just vanished into the crowd. | Kalabalığın içinde kayboldu gitti.
    fade | solmak, azalmak | The color faded after one wash. | Renk bir yıkamada soldu.
    linger | oyalanmak, uzun süre kalmak | The smell lingered for days. | Koku günlerce gitmedi.
    haunt | peşini bırakmamak, perili olmak | That decision still haunts me. | O karar hâlâ peşimi bırakmıyor.
    stumble | tökezlemek | I stumbled on the stairs. | Merdivende tökezledim.
    crawl | emeklemek, sürünmek | The baby is starting to crawl. | Bebek emeklemeye başlıyor.
    creep | sinsice yürümek | I crept upstairs so I wouldn't wake anyone. | Kimseyi uyandırmamak için yukarı sessizce çıktım.
    glance | göz atmak, bakış | She glanced at her phone. | Telefonuna bir göz attı.
    gaze | dalgın dalgın bakmak | He gazed out of the window. | Dalgın dalgın pencereden dışarı baktı.
    sigh | iç çekmek | She sighed and closed the laptop. | İç çekip dizüstünü kapattı.
    shrug | omuz silkmek | He just shrugged and walked away. | Omuz silkip yürüdü gitti.
    grin | sırıtmak, geniş gülümseme | Why are you grinning like that? | Neden öyle sırıtıyorsun?
    yell | bağırmak | Don't yell at me! | Bana bağırma!
    slam | çarpmak (kapıyı) | She slammed the door. | Kapıyı çarptı.
    smash | paramparça etmek | He smashed his phone screen. | Telefon ekranını paramparça etti.
    snap | kopmak, aniden parlamak | Sorry I snapped at you. | Sana parladığım için özür dilerim.
    squeeze | sıkmak | Squeeze some lemon on it. | Üstüne biraz limon sık.
    toss | atmak, fırlatmak | Toss me the keys. | Anahtarları bana at.
    grip | sıkıca tutmak, kavrayış | Keep a firm grip on the rope. | İpi sıkıca tut.
    rip | yırtmak | I ripped my jeans. | Kotumu yırttım.
    skip | atlamak, geçmek | Let's skip the intro. | Girişi geçelim.
    seize | ele geçirmek, yakalamak | Seize the opportunity! | Fırsatı yakala!
    grasp | kavramak, anlamak | I can't grasp what he's saying. | Ne dediğini kavrayamıyorum.
    devise | tasarlamak, bulmak (plan) | We devised a new plan. | Yeni bir plan geliştirdik.
    strive | çabalamak | We strive to get better every day. | Her gün daha iyi olmak için çabalıyoruz.
    thrive | gelişmek, serpilmek | Plants thrive in this light. | Bitkiler bu ışıkta çok iyi gelişir.
    flourish | gelişmek, parlamak | Her business is flourishing. | İşi parlıyor.
    sustain | sürdürmek | We can't sustain this pace. | Bu tempoyu sürdüremeyiz.
    revive | canlandırmak | A coffee will revive me. | Bir kahve beni kendime getirir.
    enrich | zenginleştirmek | Travel enriches your life. | Seyahat hayatını zenginleştirir.
    enroll | kaydolmak (kurs, okul) | I enrolled in a Spanish course. | Bir İspanyolca kursuna kaydoldum.
    indulge | şımartmak, kendine izin vermek | Go on, indulge yourself. | Hadi, kendini şımart.
    tempt | cezbetmek, ayartmak | Don't tempt me with cake! | Beni kekle ayartma!
    blend | karıştırmak, karışım | Blend the fruit with some milk. | Meyveyi biraz sütle blenderdan geçir.
    stir | karıştırmak (kaşıkla) | Stir the soup slowly. | Çorbayı yavaşça karıştır.
    bless | kutsamak | Bless you! | Çok yaşa!
    devastate | yıkıma uğratmak, kahretmek | She was devastated by the news. | Haberle yıkıldı.
    stun | sersemletmek, şaşkına çevirmek | I was stunned by the view. | Manzara karşısında büyülendim.
    surrender | teslim olmak | The enemy surrendered. | Düşman teslim oldu.
    flee | kaçmak, firar etmek | They fled the country. | Ülkeden kaçtılar.
    retreat | geri çekilmek | The army retreated. | Ordu geri çekildi.
    discard | atmak, elden çıkarmak | Discard the old batteries safely. | Eski pilleri güvenli şekilde at.
    dispose | elden çıkarmak (of) | How do I dispose of this? | Bundan nasıl kurtulabilirim?
    leak | sızmak, sızdırmak | The roof is leaking. | Çatı akıtıyor.
    drain | süzmek, tüketmek | That meeting drained me. | O toplantı beni tüketti.
    disrupt | aksatmak, bozmak | The strike disrupted all flights. | Grev tüm uçuşları aksattı.
    tighten | sıkılaştırmak | Tighten your seat belt. | Emniyet kemerini sık.
    twist | bükmek, burkmak / beklenmedik gelişme | What a plot twist! | Ne büyük bir sürpriz gelişme!
    reverse | tersine çevirmek, geri | Reverse the car slowly. | Arabayı yavaşça geri al.

    # İleri: sıfat ve zarf
    absurd | saçma, akıl dışı | That price is absurd. | Bu fiyat saçma.
    bizarre | çok tuhaf, acayip | What a bizarre dream. | Ne acayip bir rüya.
    peculiar | tuhaf, kendine has | There's a peculiar smell in here. | Burada tuhaf bir koku var.
    ironic | ironik | It's ironic that the fire station burned down. | İtfaiye binasının yanması ironik.
    vague | belirsiz, muğlak | His answer was very vague. | Cevabı çok muğlaktı.
    subtle | ince, belli belirsiz | There's a subtle difference. | İnce bir fark var.
    explicit | açık, net / müstehcen | The instructions were explicit. | Talimatlar açıktı.
    straightforward | basit, dolambaçsız | It's a straightforward process. | Basit bir süreç.
    elaborate | ayrıntılı, özenli / açıklamak | Can you elaborate on that? | Bunu biraz açar mısın?
    authentic | otantik, gerçek | This is authentic Italian pizza. | Bu gerçek İtalyan pizzası.
    genuine | gerçek, içten | It's a genuine leather bag. | Gerçek deri bir çanta.
    exceptional | olağanüstü, istisnai | She's an exceptional student. | Olağanüstü bir öğrenci.
    superb | mükemmel, nefis | The food was superb. | Yemek nefisti.
    terrific | harika | You look terrific! | Harika görünüyorsun!
    tremendous | muazzam | It was a tremendous success. | Muazzam bir başarıydı.
    immense | engin, muazzam | I felt immense relief. | Muazzam bir rahatlama hissettim.
    vibrant | canlı, hayat dolu | It's a vibrant city. | Hayat dolu bir şehir.
    striking | çarpıcı | There's a striking resemblance. | Çarpıcı bir benzerlik var.
    intriguing | merak uyandıran | That's an intriguing idea. | Merak uyandıran bir fikir.
    compelling | ikna edici, sürükleyici | It's a compelling story. | Sürükleyici bir hikâye.
    appealing | çekici, cazip | The offer sounds appealing. | Teklif cazip görünüyor.
    thought-provoking | düşündürücü | It was a thought-provoking movie. | Düşündürücü bir filmdi.
    meaningful | anlamlı | We had a meaningful conversation. | Anlamlı bir sohbet ettik.
    worthwhile | zahmete değer | The trip was worthwhile. | Gezi zahmetine değdi.
    handy | kullanışlı, işe yarar | This app is really handy. | Bu uygulama çok kullanışlı.
    costly | pahalıya mal olan | That mistake was costly. | O hata pahalıya patladı.
    fragile | kırılgan, kırılacak | Be careful, it's fragile. | Dikkat et, kırılabilir.
    delicate | narin, hassas | It's a delicate situation. | Hassas bir durum.
    vulnerable | savunmasız, kırılgan | I felt vulnerable and alone. | Kendimi savunmasız ve yalnız hissettim.
    fatal | ölümcül | It was a fatal mistake. | Ölümcül bir hataydı.
    toxic | zehirli, toksik | That's a toxic relationship. | Bu zehirli bir ilişki.
    harsh | sert, acımasız | The winter here is harsh. | Burada kış sert geçer.
    brutal | acımasız, vahşi | The heat was brutal today. | Bugün sıcak acımasızdı.
    fierce | şiddetli, vahşi | There's fierce competition for the job. | İş için kıyasıya rekabet var.
    chronic | kronik, süreğen | He has chronic back pain. | Kronik sırt ağrısı var.
    imminent | yakın, eli kulağında | A storm is imminent. | Fırtına kapıda.
    upcoming | yaklaşan, gelecek | Check the upcoming events. | Yaklaşan etkinliklere bak.
    timely | zamanında, yerinde | Thanks for the timely reminder. | Yerinde hatırlatma için teşekkürler.
    lengthy | uzun, upuzun | It was a lengthy meeting. | Upuzun bir toplantıydı.
    endless | bitmek bilmeyen | The queue seemed endless. | Sıra bitmek bilmiyordu.
    countless | sayısız | I've told you countless times. | Sana sayısız kez söyledim.
    minimal | asgari, çok az | The damage was minimal. | Hasar çok azdı.
    excess | fazlalık, aşırı | Cut off the excess fabric. | Fazla kumaşı kes.
    sheer | saf, katıksız | It was sheer luck. | Tamamen şanstı.
    mere | sadece, salt | It costs a mere five dollars. | Sadece beş dolar.
    mutual | karşılıklı | The feeling is mutual. | Duygular karşılıklı.
    occasional | ara sıra olan | I have the occasional coffee. | Ara sıra kahve içerim.
    moderate | ılımlı, orta | Do moderate exercise every day. | Her gün orta düzeyde egzersiz yap.
    rational | mantıklı, akılcı | Let's be rational about this. | Bu konuda mantıklı olalım.
    irrelevant | konu dışı, alakasız | That's irrelevant right now. | Bu şu an konuyla alakasız.
    inappropriate | uygunsuz | That joke was inappropriate. | O şaka uygunsuzdu.
    inadequate | yetersiz | The answer was inadequate. | Cevap yetersizdi.
    mandatory | zorunlu | Attendance is mandatory. | Katılım zorunlu.
    exclusive | özel, ayrıcalıklı | It's an exclusive offer for members. | Üyelere özel bir teklif.
    renowned | ünlü, tanınmış | It's a renowned restaurant. | Tanınmış bir restoran.
    notorious | kötü şöhretli | He's notorious for being late. | Geç kalmasıyla nam salmış.
    legendary | efsanevi | That game is legendary. | O oyun efsanevi.
    eternal | sonsuz, ebedi | Their love was eternal. | Aşkları ebediydi.
    invisible | görünmez | I felt invisible at the party. | Partide kendimi görünmez hissettim.
    intact | sağlam, bozulmamış | The package arrived intact. | Paket sağlam geldi.
    robust | sağlam, dayanıklı | It's a robust little laptop. | Sağlam, küçük bir dizüstü.
    mature | olgun | She's very mature for her age. | Yaşına göre çok olgun.
    dumb | aptalca, aptal | That was a dumb idea. | Aptalca bir fikirdi.
    gross | iğrenç / brüt | Ew, that's gross! | Iyy, iğrenç!
    halfway | yarı yolda | We're halfway there. | Yolu yarıladık.
    seemingly | görünüşe göre | It was a seemingly simple task. | Görünüşte basit bir işti.
    supposedly | güya, sözde | It's supposedly the best pizza in town. | Güya şehrin en iyi pizzası.
    presumably | muhtemelen, herhalde | Presumably, he's still asleep. | Herhalde hâlâ uyuyordur.
    undoubtedly | şüphesiz | It's undoubtedly his best album. | Şüphesiz en iyi albümü.
    frankly | açıkçası | Frankly, I don't care. | Açıkçası umurumda değil.
    thankfully | neyse ki, çok şükür | Thankfully, no one was hurt. | Neyse ki kimse yaralanmadı.
    readily | kolayca, seve seve | The info is readily available. | Bilgiye kolayca ulaşılabilir.
    utterly | tamamen, büsbütün | I'm utterly exhausted. | Tamamen bitkinim.
    merely | yalnızca, sadece | I was merely asking. | Sadece soruyordum.
    solely | yalnızca, tek başına | It's solely your decision. | Tamamen senin kararın.
    seldom | nadiren | We seldom eat out. | Nadiren dışarıda yeriz.
    simultaneously | aynı anda | I can't do two things simultaneously. | Aynı anda iki şey yapamam.
    nonetheless | yine de | It was risky. Nonetheless, we did it. | Riskliydi. Yine de yaptık.
    regardless | -e bakmaksızın, yine de | I'm going regardless of the weather. | Hava ne olursa olsun gidiyorum.
    whatsoever | hiç mi hiç | I have no idea whatsoever. | Hiç mi hiç fikrim yok.
    namely | yani, şöyle ki | Two people came, namely Tom and Sue. | İki kişi geldi, yani Tom ve Sue.
    meantime | bu arada | In the meantime, let's eat. | Bu arada yemek yiyelim.

    # İleri: isimler
    dilemma | ikilem | I'm in a real dilemma. | Gerçek bir ikilemdeyim.
    burden | yük, külfet | I don't want to be a burden. | Yük olmak istemiyorum.
    breakthrough | çığır açan gelişme, atılım | We had a breakthrough today. | Bugün büyük bir ilerleme kaydettik.
    breakdown | arıza / sinir krizi / döküm | He had a nervous breakdown. | Sinir krizi geçirdi.
    setback | aksilik, gerileme | It's just a small setback. | Sadece ufak bir aksilik.
    chaos | kaos, karmaşa | The airport was total chaos. | Havalimanı tam bir kaostu.
    clash | çatışma, çakışma | There's a clash in my schedule. | Programımda bir çakışma var.
    dispute | anlaşmazlık | There's a dispute about the bill. | Hesap konusunda bir anlaşmazlık var.
    flaw | kusur | Every plan has a flaw. | Her planın bir kusuru vardır.
    hint | ipucu, ima | Give me a hint! | Bana bir ipucu ver!
    glimpse | kısa bakış, bir an görme | I caught a glimpse of her. | Onu bir an gördüm.
    motive | güdü, sebep | What was his motive? | Sebebi neydi?
    sake | hatır, uğruna | For heaven's sake, hurry up! | Allah aşkına, acele et!
    odds | ihtimal, olasılık | The odds are against us. | Şartlar aleyhimize.
    stake | pay, risk / kazık | There's a lot at stake. | İşin ucunda çok şey var.
    peak | zirve, doruk | Prices are at their peak in summer. | Fiyatlar yazın zirvede.
    horizon | ufuk | Travel broadens your horizons. | Seyahat ufkunu genişletir.
    outlook | bakış açısı, beklenti | She has a positive outlook on life. | Hayata olumlu bakıyor.
    legacy | miras, iz | What legacy do you want to leave? | Arkanda nasıl bir iz bırakmak istersin?
    heritage | miras (kültürel) | It's part of our cultural heritage. | Kültürel mirasımızın bir parçası.
    landmark | simge yapı, dönüm noktası | The tower is a famous landmark. | Kule ünlü bir simge yapı.
    landlord | ev sahibi (kiraya veren) | My landlord raised the rent. | Ev sahibim kirayı artırdı.
    tenant | kiracı | The new tenants moved in. | Yeni kiracılar taşındı.
    rental | kiralık, kiralama | We got a rental car. | Kiralık araba aldık.
    spouse | eş (karı/koca) | You can bring your spouse. | Eşinizi getirebilirsiniz.
    companion | yol arkadaşı, refakatçi | My dog is my best companion. | Köpeğim en iyi yol arkadaşım.
    youngster | genç, delikanlı | The youngsters were playing outside. | Gençler dışarıda oynuyordu.
    infant | bebek | Infants fly for free. | Bebekler ücretsiz uçar.
    mentor | akıl hocası | She's been a great mentor to me. | Bana harika bir akıl hocası oldu.
    amateur | amatör | I'm just an amateur photographer. | Sadece amatör bir fotoğrafçıyım.
    pioneer | öncü | He was a pioneer in video games. | Video oyunlarında öncüydü.
    rebel | asi | She was a rebel as a teenager. | Gençken asiydi.
    recipient | alıcı (mesaj, ödül) | Check the recipient's address. | Alıcının adresini kontrol et.
    subscription | abonelik | I canceled my subscription. | Aboneliğimi iptal ettim.
    bonus | ikramiye, prim | We got a bonus this year. | Bu yıl ikramiye aldık.
    allowance | harçlık, ödenek | My parents gave me a weekly allowance. | Ailem bana haftalık harçlık verirdi.
    premium | birinci sınıf, prim | It's a premium service. | Birinci sınıf bir hizmet.
    surplus | fazla, artı | We have a surplus of food. | Yemeğimiz fazla bile.
    remainder | kalan kısım | I'll pay the remainder next week. | Kalanını gelecek hafta öderim.
    handful | bir avuç | Only a handful of people came. | Sadece bir avuç insan geldi.
    chunk | büyük parça | A big chunk of my salary goes on rent. | Maaşımın büyük bir kısmı kiraya gidiyor.
    gear | ekipman, vites | Pack your camping gear. | Kamp ekipmanını topla.
    storage | depolama, saklama alanı | My phone is out of storage. | Telefonumun hafızası doldu.
    backup | yedek | Do you have a backup? | Yedeğin var mı?
    browser | tarayıcı (internet) | Clear your browser history. | Tarayıcı geçmişini temizle.
    spam | istenmeyen e-posta | It went straight to spam. | Doğrudan spam klasörüne düştü.
    newsletter | bülten | Sign up for our newsletter. | Bültenimize kaydolun.
    memo | not, iç yazışma | Did you read the memo? | Notu okudun mu?
    query | soru, sorgu | If you have any queries, call us. | Sorunuz varsa bizi arayın.
    reminder | hatırlatma | I set a reminder on my phone. | Telefonuma hatırlatma kurdum.
    maintenance | bakım | The site is down for maintenance. | Site bakım nedeniyle kapalı.
    hazard | tehlike, risk | That cable is a safety hazard. | O kablo güvenlik açısından tehlikeli.
    caution | dikkat, ihtiyat | Proceed with caution. | Dikkatle ilerleyin.
    remedy | çare, ilaç | It's a great home remedy for colds. | Soğuk algınlığı için harika bir ev ilacı.
    dose | doz | Don't take more than one dose. | Birden fazla doz alma.
    outbreak | salgın, patlak verme | There's a flu outbreak at school. | Okulda grip salgını var.
    trauma | travma | She's still dealing with the trauma. | Hâlâ travmayla uğraşıyor.
    meditation | meditasyon | I do ten minutes of meditation. | On dakika meditasyon yapıyorum.
    workout | antrenman | That was a tough workout. | Zorlu bir antrenmandı.
    appetite | iştah | I've lost my appetite. | İştahım kaçtı.
    funeral | cenaze töreni | The funeral is on Friday. | Cenaze töreni cuma günü.
    miracle | mucize | It's a miracle you survived. | Hayatta kalman bir mucize.
    revenge | intikam | He wants revenge. | İntikam istiyor.
    sacrifice | fedakârlık, kurban | My parents made a lot of sacrifices. | Ailem çok fedakârlık yaptı.
    privilege | ayrıcalık, onur | It's a privilege to work with you. | Seninle çalışmak bir onur.
    courtesy | nezaket | Call them back, as a courtesy. | Nezaketen onları geri ara.
    consent | rıza, onay | They did it without my consent. | Bunu benim onayım olmadan yaptılar.
    suspicion | şüphe | I have a suspicion he's lying. | Yalan söylediğinden şüpheleniyorum.
    likelihood | olasılık | What's the likelihood of rain? | Yağmur ihtimali ne?
    momentum | ivme, hız | We're losing momentum. | Hız kaybediyoruz.
    scope | kapsam | That's beyond the scope of this job. | Bu, işin kapsamı dışında.
    niche | niş, kendine özgü alan | It's a niche hobby. | Kendine özgü bir hobi.
    mainstream | ana akım | It's not a mainstream band. | Ana akım bir grup değil.
    spotlight | ilgi odağı, spot ışığı | She loves being in the spotlight. | İlgi odağı olmaya bayılıyor.
    sensation | his / sansasyon | I have a strange sensation in my arm. | Kolumda tuhaf bir his var.
    sentiment | duygu, düşünce | I share your sentiment. | Duygularına katılıyorum.
    clarity | açıklık, netlik | We need more clarity on this. | Bu konuda daha fazla netliğe ihtiyacımız var.
    precision | kesinlik, hassasiyet | This job needs precision. | Bu iş hassasiyet istiyor.
    ritual | ritüel | Morning coffee is my ritual. | Sabah kahvesi benim ritüelim.
    glory | şan, zafer | They fought for glory. | Şan için savaştılar.
    triumph | büyük başarı, zafer | It was a triumph for the team. | Takım için büyük bir zaferdi.
    quest | arayış, görev (oyun) | Finish the side quest first. | Önce yan görevi bitir.
    thread | iplik / konu dizisi (forum) | Read the whole thread before posting. | Yazmadan önce bütün konuyu oku.
    patch | yama, güncelleme / parça | The new patch fixed the bug. | Yeni yama hatayı düzeltti.
    surveillance | gözetim | The area is under video surveillance. | Bölge kamerayla izleniyor.
    """

    static let advancedPhrasesText = """
    # İleri: deyim ve kalıplar
    beat around the bush | lafı dolandırmak | Stop beating around the bush and tell me. | Lafı dolandırmayı bırak da söyle.
    hit the nail on the head | tam üstüne basmak | You hit the nail on the head. | Tam üstüne bastın.
    on the fence | kararsız | I'm still on the fence about it. | Bu konuda hâlâ kararsızım.
    the last straw | bardağı taşıran son damla | That was the last straw. | Bu bardağı taşıran son damla oldu.
    once in a blue moon | kırk yılda bir | I go to the cinema once in a blue moon. | Kırk yılda bir sinemaya giderim.
    a piece of cake | çocuk oyuncağı | The exam was a piece of cake. | Sınav çocuk oyuncağıydı.
    break the ice | buzları eritmek | A joke can help break the ice. | Bir şaka buzları eritmeye yardımcı olabilir.
    cut corners | işin kolayına kaçmak | Don't cut corners on safety. | Güvenlik konusunda işin kolayına kaçma.
    get out of hand | kontrolden çıkmak | The party got out of hand. | Parti kontrolden çıktı.
    go the extra mile | fazlasını yapmak | She always goes the extra mile. | Her zaman beklenenden fazlasını yapar.
    in the long run | uzun vadede | It'll save you money in the long run. | Uzun vadede sana para kazandırır.
    keep me in the loop | beni gelişmelerden haberdar et | Please keep me in the loop. | Lütfen beni gelişmelerden haberdar et.
    on the same page | aynı fikirde, hemfikir | Let's make sure we're on the same page. | Aynı şeyi düşündüğümüzden emin olalım.
    play it by ear | duruma göre hareket etmek | Let's just play it by ear. | Duruma göre takılalım.
    pull someone's leg | birine takılmak, işletmek | Relax, I'm pulling your leg. | Rahatla, seni işletiyorum.
    sleep on it | üzerine bir gece düşünmek | Don't decide now. Sleep on it. | Şimdi karar verme. Bir gece düşün.
    take it with a grain of salt | ihtiyatla karşılamak | Take his advice with a grain of salt. | Tavsiyesine ihtiyatla yaklaş.
    the bottom line | işin özü | The bottom line is we need more money. | İşin özü, daha fazla paraya ihtiyacımız var.
    up in the air | belirsiz, havada | Our plans are still up in the air. | Planlarımız hâlâ belirsiz.
    a blessing in disguise | hayırlı bir aksilik | Losing that job was a blessing in disguise. | O işi kaybetmek hayırlı bir aksilik oldu.
    call it a day | paydos etmek | Let's call it a day. | Bugünlük paydos edelim.
    get cold feet | son anda korkmak, cayıp vazgeçmek | He got cold feet before the wedding. | Düğünden önce son anda korktu.
    jump to conclusions | hemen yargıya varmak | Don't jump to conclusions. | Hemen yargıya varma.
    let the cat out of the bag | ağzından kaçırmak | Who let the cat out of the bag? | Kim ağzından kaçırdı?
    miss the boat | fırsatı kaçırmak | If you wait, you'll miss the boat. | Beklersen fırsatı kaçırırsın.
    no strings attached | şartsız, karşılıksız | It's a free trial, no strings attached. | Şartsız, ücretsiz bir deneme.
    out of the blue | birdenbire, beklenmedik anda | She called me out of the blue. | Birdenbire beni aradı.
    over the moon | çok mutlu, havalara uçan | She was over the moon about the news. | Haberle havalara uçtu.
    see eye to eye | aynı görüşte olmak | We don't always see eye to eye. | Her zaman aynı görüşte değiliz.
    speak of the devil | iti an çomağı hazırla | Speak of the devil, here he comes! | İti an çomağı hazırla, işte geliyor!
    the elephant in the room | herkesin görüp konuşmadığı sorun | Let's talk about the elephant in the room. | Herkesin görmezden geldiği konuyu konuşalım.
    under pressure | baskı altında | I work well under pressure. | Baskı altında iyi çalışırım.
    a long shot | zayıf ihtimal | It's a long shot, but let's try. | Zayıf bir ihtimal ama deneyelim.
    by the book | kurallara harfiyen uyarak | He does everything by the book. | Her şeyi kitabına göre yapar.
    cut to the chase | sadede gelmek | Let's cut to the chase. | Sadede gelelim.
    hang in there | dayan, pes etme | Hang in there, it'll get better. | Dayan, düzelecek.
    hit the road | yola koyulmak | It's late. Let's hit the road. | Geç oldu. Yola koyulalım.
    in hindsight | geriye dönüp bakınca | In hindsight, it was a mistake. | Geriye dönüp bakınca bir hataydı.
    keep a low profile | göze batmamak | I'm keeping a low profile at work. | İşte göze batmamaya çalışıyorum.
    learn the ropes | işin inceliklerini öğrenmek | It takes time to learn the ropes. | İşin inceliklerini öğrenmek zaman alır.
    make up your mind | karar vermek | Make up your mind! | Kararını ver artık!
    off the record | kayıt dışı, aramızda | Off the record, I agree with you. | Aramızda kalsın, sana katılıyorum.
    on second thought | bir daha düşününce | On second thought, I'll stay home. | Bir daha düşündüm de evde kalacağım.
    rule of thumb | genel kural | As a rule of thumb, save ten percent. | Genel kural olarak yüzde on biriktir.
    take for granted | hafife almak, olağan saymak | Don't take your health for granted. | Sağlığını olağan sayma.
    the tip of the iceberg | buzdağının görünen kısmı | That's just the tip of the iceberg. | Bu sadece buzdağının görünen kısmı.
    to make matters worse | üstüne üstlük, bir de | To make matters worse, it started raining. | Üstüne üstlük yağmur da başladı.
    turn a blind eye | göz yummak | The teacher turned a blind eye. | Öğretmen göz yumdu.
    word of mouth | kulaktan kulağa | The café grew by word of mouth. | Kafe kulaktan kulağa büyüdü.
    at the end of the day | sonuçta, günün sonunda | At the end of the day, it's your choice. | Sonuçta senin seçimin.
    bite off more than you can chew | boyundan büyük işe kalkışmak | Don't bite off more than you can chew. | Boyundan büyük işlere kalkışma.
    """

    static let advancedSentencesText = """
    # İleri: cümleler
    I'm swamped with work. | İşten başımı kaşıyacak vaktim yok. | Can we talk tomorrow? I'm swamped with work. | Yarın konuşabilir miyiz? İşten başımı kaşıyacak vaktim yok.
    It's not my cup of tea. | Benim tarzım değil. | Thanks, but opera is not my cup of tea. | Sağ ol ama opera benim tarzım değil.
    I couldn't care less. | Zerre kadar umurumda değil. | Who won? Honestly, I couldn't care less. | Kim kazandı? Açıkçası zerre kadar umurumda değil.
    It slipped my mind. | Aklımdan çıkmış. | Sorry I didn't call. It slipped my mind. | Aramadığım için kusura bakma. Aklımdan çıkmış.
    I'll take your word for it. | Sözüne güveniyorum. | You say it's good? I'll take your word for it. | İyi mi diyorsun? Sözüne güveniyorum.
    That rings a bell. | Bu bana tanıdık geliyor. | His name rings a bell. | Adı bana tanıdık geliyor.
    I'm all ears. | Can kulağıyla dinliyorum. | Go on, I'm all ears. | Hadi anlat, can kulağıyla dinliyorum.
    It's on the tip of my tongue. | Dilimin ucunda. | Wait, his name is on the tip of my tongue. | Dur, adı dilimin ucunda.
    Let's agree to disagree. | Farklı düşündüğümüzü kabul edelim. | We'll never agree. Let's agree to disagree. | Asla anlaşamayacağız. Farklı düşündüğümüzü kabul edelim.
    I'm not in the mood. | Hiç havamda değilim. | Not tonight. I'm not in the mood. | Bu akşam olmaz. Hiç havamda değilim.
    You can't have it both ways. | İkisi birden olmaz. | You want to save money and buy a car? You can't have it both ways. | Hem para biriktirip hem araba mı almak istiyorsun? İkisi birden olmaz.
    It's easier said than done. | Söylemesi kolay. | Just relax? It's easier said than done. | Rahatla mı? Söylemesi kolay.
    Better late than never. | Geç olsun güç olmasın. | You finally called! Better late than never. | Sonunda aradın! Geç olsun güç olmasın.
    I didn't see that coming. | Bunu hiç beklemiyordum. | They broke up? I didn't see that coming. | Ayrıldılar mı? Bunu hiç beklemiyordum.
    Don't get me wrong. | Yanlış anlama. | Don't get me wrong, I like him. | Yanlış anlama, ondan hoşlanıyorum.
    It's a long story. | Uzun hikâye. | Why did you move? It's a long story. | Neden taşındın? Uzun hikâye.
    I'll keep that in mind. | Bunu aklımda tutarım. | Thanks for the tip. I'll keep that in mind. | İpucu için sağ ol. Aklımda tutarım.
    It's not the end of the world. | Dünyanın sonu değil. | You failed one test. It's not the end of the world. | Bir sınavdan kaldın. Dünyanın sonu değil.
    I've had enough. | Yeter artık, bıktım. | I'm leaving. I've had enough. | Gidiyorum. Bıktım artık.
    That's beside the point. | Konumuz bu değil. | It's expensive, but that's beside the point. | Pahalı ama konumuz bu değil.
    It goes without saying. | Söylemeye gerek yok. | It goes without saying that you're invited. | Davetli olduğunu söylemeye bile gerek yok.
    Let's get down to business. | Hadi işe koyulalım. | Okay, everyone's here. Let's get down to business. | Tamam, herkes burada. Hadi işe koyulalım.
    I'm having second thoughts. | Tereddüt etmeye başladım. | About the trip... I'm having second thoughts. | Gezi konusunda... tereddüt etmeye başladım.
    You've got a point there. | Orada haklısın. | Hmm, you've got a point there. | Hımm, orada haklısın.
    I can't make head or tail of it. | Hiçbir şey anlamıyorum. | These instructions? I can't make head or tail of it. | Bu talimatlar mı? Hiçbir şey anlamıyorum.
    Let's play it safe. | Riske girmeyelim. | Let's play it safe and leave early. | Riske girmeyip erken çıkalım.
    It's worth a shot. | Denemeye değer. | It might not work, but it's worth a shot. | İşe yaramayabilir ama denemeye değer.
    I'm running out of patience. | Sabrım tükeniyor. | Hurry up, I'm running out of patience. | Acele et, sabrım tükeniyor.
    The sooner, the better. | Ne kadar erken o kadar iyi. | When should I send it? The sooner, the better. | Ne zaman göndereyim? Ne kadar erken o kadar iyi.
    Every cloud has a silver lining. | Her işte bir hayır vardır. | Don't be sad. Every cloud has a silver lining. | Üzülme. Her işte bir hayır vardır.
    """
}
