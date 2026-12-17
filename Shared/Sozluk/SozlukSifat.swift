import Foundation

/// Sözlük 6: sık kullanılan sıfatlar, zarflar ve bağlaçlar.
/// Biçim: `ingilizce | türkçe | örnek | örneğin türkçesi`. Kaynak ve kurallar: WordList.swift.
extension WordList {
    static let adjectivesText = """
    # Sıfatlar: nitelik ve durum
    able | -ebilen, yapabilen | Will you be able to come? | Gelebilecek misin?
    unable | -emeyen, yapamayan | I'm unable to help right now. | Şu an yardım edemiyorum.
    capable | becerikli, kapasiteli | She's capable of anything. | Her şeyi yapabilir.
    possible | mümkün | Is it possible to change my seat? | Koltuğumu değiştirmek mümkün mü?
    impossible | imkânsız | That's impossible! | Bu imkânsız!
    necessary | gerekli | Is it really necessary? | Gerçekten gerekli mi?
    essential | çok önemli, temel | Water is essential for life. | Su yaşam için şart.
    vital | hayati | It's vital that you rest. | Dinlenmen hayati önem taşıyor.
    crucial | çok önemli, kritik | This is a crucial moment. | Bu kritik bir an.
    important | önemli | It's not important. | Önemli değil.
    useful | faydalı, işe yarar | That's a useful tip. | Bu işe yarar bir ipucu.
    helpful | yardımsever, faydalı | The staff were really helpful. | Personel çok yardımseverdi.
    useless | işe yaramaz | This old phone is useless. | Bu eski telefon işe yaramaz.
    practical | pratik, kullanışlı | It's a very practical bag. | Çok kullanışlı bir çanta.
    suitable | uygun | This movie isn't suitable for kids. | Bu film çocuklar için uygun değil.
    appropriate | uygun, yerinde | That's not an appropriate thing to say. | Bu söylenecek uygun bir şey değil.
    proper | düzgün, doğru dürüst | Eat a proper meal. | Doğru dürüst bir yemek ye.
    acceptable | kabul edilebilir | That's not acceptable. | Bu kabul edilemez.
    reasonable | makul | The price is reasonable. | Fiyat makul.
    fair | adil / oldukça | That's not fair! | Bu haksızlık!
    equal | eşit | Cut it into equal parts. | Eşit parçalara kes.
    perfect | mükemmel | Your timing is perfect. | Zamanlaman mükemmel.
    excellent | mükemmel, harika | Excellent work! | Harika iş!
    brilliant | harika, parlak | What a brilliant idea! | Ne harika bir fikir!
    fantastic | harika, muhteşem | The view is fantastic. | Manzara muhteşem.
    amazing | inanılmaz, harika | The food was amazing. | Yemek harikaydı.
    incredible | inanılmaz | It's incredible how fast he runs. | Ne kadar hızlı koştuğu inanılmaz.
    extraordinary | olağanüstü | She has an extraordinary voice. | Olağanüstü bir sesi var.
    impressive | etkileyici | Your English is impressive. | İngilizcen etkileyici.
    attractive | çekici | He's very attractive. | Çok çekici.
    pleasant | hoş | We had a pleasant evening. | Hoş bir akşam geçirdik.
    lovely | çok güzel, hoş | What a lovely day! | Ne güzel bir gün!
    awful | berbat, korkunç | The weather is awful today. | Bugün hava berbat.
    horrible | korkunç, iğrenç | That was a horrible movie. | Korkunç bir filmdi.
    terrible | korkunç, berbat | I feel terrible. | Kendimi berbat hissediyorum.
    dangerous | tehlikeli | It's dangerous to swim here. | Burada yüzmek tehlikeli.
    safe | güvenli, emniyetli | Is it safe to walk here at night? | Burada gece yürümek güvenli mi?
    secure | güvenli, emin | Make sure your password is secure. | Şifrenin güvenli olduğundan emin ol.
    certain | kesin, emin / belirli | Are you certain? | Emin misin?
    sure | emin | I'm not sure. | Emin değilim.
    aware | farkında | Are you aware of the risks? | Risklerin farkında mısın?
    familiar | tanıdık, aşina | Your face looks familiar. | Yüzün tanıdık geliyor.
    strange | tuhaf, garip | That's strange. | Bu tuhaf.
    odd | tuhaf, acayip / tek (sayı) | There's something odd about him. | Onda tuhaf bir şey var.
    weird | tuhaf | That's so weird. | Bu çok tuhaf.
    unusual | alışılmadık | It's unusual for him to be late. | Geç kalması ona göre alışılmadık.
    ordinary | sıradan | It was just an ordinary day. | Sıradan bir gündü.
    normal | normal | Is this normal? | Bu normal mi?
    typical | tipik | That's typical of him. | Ondan beklenecek bir şey.
    usual | her zamanki | I'll have the usual. | Her zamankinden alayım.
    regular | düzenli, sıradan | I'm a regular customer. | Daimi müşteriyim.
    common | yaygın, ortak | It's a common mistake. | Yaygın bir hata.
    rare | nadir / az pişmiş | It's a rare chance. | Nadir bir fırsat.
    unique | eşsiz, benzersiz | Every person is unique. | Her insan eşsizdir.
    special | özel | Tonight is a special night. | Bu gece özel bir gece.
    particular | belirli, özel / titiz | Is there any particular reason? | Belirli bir sebebi var mı?
    specific | belirli, özgül | Can you be more specific? | Daha açık konuşabilir misin?
    general | genel | I have a general idea. | Genel bir fikrim var.
    main | ana, asıl | What's the main problem? | Asıl sorun ne?
    major | büyük, önemli | It's a major problem. | Büyük bir sorun.
    minor | küçük, önemsiz | It's only a minor injury. | Sadece hafif bir yaralanma.
    basic | temel | I only know basic Spanish. | Sadece temel düzeyde İspanyolca biliyorum.
    simple | basit | It's really simple. | Gerçekten basit.
    complex | karmaşık | It's a complex situation. | Karmaşık bir durum.
    complicated | karmaşık, girift | It's complicated. | Karışık bir durum.
    clear | açık, net | Is that clear? | Anlaşıldı mı?
    obvious | apaçık, belli | The answer is obvious. | Cevap çok belli.
    exact | tam, kesin | What's the exact time? | Saat tam olarak kaç?
    accurate | doğru, isabetli | Is this map accurate? | Bu harita doğru mu?
    wrong | yanlış | Sorry, wrong number. | Pardon, yanlış numara.
    real | gerçek | Is this real? | Bu gerçek mi?
    actual | gerçek, asıl | What's the actual price? | Asıl fiyat ne?
    original | özgün, orijinal | Is this the original painting? | Bu orijinal tablo mu?
    pure | saf | It's pure gold. | Saf altın.
    plain | sade, düz | I'll have plain yogurt. | Sade yoğurt alayım.
    whole | bütün, tüm | I ate the whole pizza. | Bütün pizzayı yedim.
    entire | bütün, tüm | I spent the entire day in bed. | Bütün günü yatakta geçirdim.
    total | toplam, tam | The total is fifty dollars. | Toplam elli dolar.
    single | tek, bekâr | Are you single? | Bekâr mısın?
    double | çift, iki kat | I'd like a double room. | Çift kişilik bir oda istiyorum.
    extra | ekstra, fazladan | Can I get extra cheese? | Ekstra peynir alabilir miyim?
    enough | yeterli, yeterince | Do we have enough time? | Yeterince vaktimiz var mı?
    plenty | bolca | We have plenty of food. | Bolca yemeğimiz var.
    various | çeşitli | There are various options. | Çeşitli seçenekler var.
    several | birkaç | I've been there several times. | Oraya birkaç kez gittim.
    multiple | birden çok | There are multiple ways to do it. | Bunu yapmanın birden fazla yolu var.
    numerous | çok sayıda | I've told him numerous times. | Ona defalarca söyledim.
    huge | kocaman, devasa | Their house is huge. | Evleri kocaman.
    enormous | devasa | An enormous dog ran towards us. | Devasa bir köpek bize doğru koştu.
    massive | dev, çok büyük | There was a massive line. | Çok uzun bir sıra vardı.
    vast | uçsuz bucaksız, çok geniş | The desert is vast. | Çöl uçsuz bucaksız.
    giant | dev | A giant wave hit the boat. | Dev bir dalga tekneye çarptı.
    tiny | minicik | Look at this tiny kitten! | Şu minicik yavru kediye bak!
    broad | geniş | He has broad shoulders. | Geniş omuzları var.
    wide | geniş | The road is very wide. | Yol çok geniş.
    narrow | dar | The streets are very narrow. | Sokaklar çok dar.
    deep | derin | Is the water deep? | Su derin mi?
    shallow | sığ | The water is shallow here. | Burada su sığ.
    thick | kalın, koyu | It's a thick book. | Kalın bir kitap.
    thin | ince, zayıf | The walls are really thin. | Duvarlar çok ince.
    heavy | ağır | This bag is so heavy. | Bu çanta çok ağır.
    light | hafif / ışık | I'll have something light for lunch. | Öğlen hafif bir şey yiyeceğim.
    sharp | keskin / tam (saat) | Be there at nine sharp. | Saat tam dokuzda orada ol.
    smooth | pürüzsüz, sorunsuz | The flight was smooth. | Uçuş sorunsuzdu.
    rough | pürüzlü, kaba / zor | I had a rough day. | Zor bir gün geçirdim.
    soft | yumuşak | The bed is really soft. | Yatak çok yumuşak.
    hard | sert / zor | The exam was really hard. | Sınav çok zordu.
    tough | zorlu, sağlam | It's a tough decision. | Zorlu bir karar.
    loose | bol, gevşek | These pants are too loose. | Bu pantolon çok bol.
    tight | dar, sıkı | My shoes are too tight. | Ayakkabılarım çok dar.
    loud | yüksek sesli | The music is too loud. | Müzik çok yüksek.
    silent | sessiz | The room went silent. | Oda sessizleşti.
    bright | parlak, aydınlık / zeki | It's too bright in here. | Burası çok aydınlık.
    dark | karanlık, koyu | It's getting dark. | Hava kararıyor.
    dirty | kirli | Your shoes are dirty. | Ayakkabıların kirli.
    busy | meşgul, yoğun | I'm busy right now. | Şu an meşgulüm.
    free | serbest, boş / bedava | Are you free tonight? | Bu akşam boş musun?
    alive | canlı, hayatta | Is the fish still alive? | Balık hâlâ canlı mı?
    dead | ölü / bitik | My phone is dead. | Telefonumun şarjı bitti.
    awake | uyanık | Are you still awake? | Hâlâ uyanık mısın?
    asleep | uykuda | The baby is asleep. | Bebek uyuyor.
    ready | hazır | Are you ready? | Hazır mısın?
    late | geç | Sorry I'm late. | Geç kaldığım için kusura bakma.
    early | erken | You're early! | Erken geldin!
    quick | çabuk, hızlı | Can I ask a quick question? | Kısa bir soru sorabilir miyim?
    rapid | hızlı | There was a rapid increase in prices. | Fiyatlarda hızlı bir artış oldu.
    slow | yavaş | The internet is so slow today. | İnternet bugün çok yavaş.
    sudden | ani | There was a sudden noise. | Ani bir ses geldi.
    immediate | acil, anında | We need an immediate answer. | Hemen bir cevaba ihtiyacımız var.
    urgent | acil | It's urgent. Call me back. | Acil. Beni geri ara.
    temporary | geçici | It's just a temporary job. | Sadece geçici bir iş.
    permanent | kalıcı | Is the damage permanent? | Hasar kalıcı mı?
    constant | sürekli, sabit | The constant noise drives me crazy. | Sürekli gürültü beni çıldırtıyor.
    steady | istikrarlı, sabit | Hold the camera steady. | Kamerayı sabit tut.
    stable | istikrarlı, dengeli | His condition is stable. | Durumu stabil.
    current | şimdiki, güncel | What's your current address? | Şu anki adresin ne?
    recent | yakın zamandaki, son | Is this a recent photo? | Bu yeni bir fotoğraf mı?
    modern | modern, çağdaş | The kitchen is very modern. | Mutfak çok modern.
    ancient | antik, çok eski | We visited the ancient ruins. | Antik kalıntıları gezdik.
    former | eski, önceki | He's my former boss. | Eski patronum.
    previous | önceki | It was better than the previous one. | Bir öncekinden daha iyiydi.
    final | son, final | This is your final warning. | Bu son uyarın.
    initial | ilk, başlangıçtaki | My initial reaction was shock. | İlk tepkim şok oldu.
    next | sonraki, gelecek | See you next week. | Haftaya görüşürüz.
    last | son, geçen | When did you last see him? | Onu en son ne zaman gördün?
    opposite | zıt, karşı | The bank is opposite the station. | Banka istasyonun karşısında.
    similar | benzer | We have similar tastes. | Zevklerimiz benzer.
    different | farklı | It looks different now. | Artık farklı görünüyor.
    personal | kişisel | Can I ask you a personal question? | Sana kişisel bir soru sorabilir miyim?
    individual | bireysel, birey | Each student gets individual help. | Her öğrenci bireysel yardım alıyor.
    human | insan, insani | It's only human to make mistakes. | Hata yapmak insanlık hâli.
    natural | doğal | It's a natural reaction. | Doğal bir tepki.
    medical | tıbbi | He needs medical help. | Tıbbi yardıma ihtiyacı var.
    chemical | kimyasal | These chemicals are dangerous. | Bu kimyasallar tehlikeli.
    electric | elektrikli | I drive an electric car. | Elektrikli araba kullanıyorum.
    technical | teknik | We're having technical problems. | Teknik sorunlar yaşıyoruz.
    visual | görsel | I'm a visual learner. | Görsel öğrenen biriyim.
    popular | popüler, sevilen | This song is really popular. | Bu şarkı çok popüler.
    romantic | romantik | What a romantic dinner! | Ne romantik bir akşam yemeği!
    classic | klasik, en bilinen | It's a classic movie. | Klasik bir film.
    classical | klasik (müzik, sanat) | I listen to classical music when I study. | Ders çalışırken klasik müzik dinlerim.
    historical | tarihi | It's a historical drama. | Tarihi bir dram.
    positive | olumlu, pozitif | Try to stay positive. | Olumlu kalmaya çalış.
    negative | olumsuz | Don't be so negative. | Bu kadar olumsuz olma.
    effective | etkili | This medicine is very effective. | Bu ilaç çok etkili.
    efficient | verimli | It's a very efficient system. | Çok verimli bir sistem.
    successful | başarılı | She's a successful businesswoman. | Başarılı bir iş kadını.
    powerful | güçlü | It's a powerful computer. | Güçlü bir bilgisayar.
    strong | güçlü, sert | This coffee is too strong. | Bu kahve çok sert.
    weak | zayıf, güçsüz | I feel weak after the flu. | Gripten sonra halsiz hissediyorum.
    severe | şiddetli, ciddi | He has severe back pain. | Şiddetli sırt ağrısı var.
    intense | yoğun, şiddetli | The heat was intense. | Sıcak çok yoğundu.
    extreme | aşırı, uç | Avoid extreme heat. | Aşırı sıcaktan kaçının.
    dramatic | çarpıcı, dramatik | There was a dramatic change. | Çarpıcı bir değişiklik oldu.
    critical | eleştirel / kritik | Don't be so critical. | Bu kadar eleştirel olma.
    significant | önemli, kayda değer | There's a significant difference. | Kayda değer bir fark var.
    relevant | ilgili, alakalı | That's not relevant. | Bunun konuyla ilgisi yok.
    fundamental | temel, esaslı | It's a fundamental rule. | Temel bir kural.
    potential | olası, potansiyel | He has great potential. | Büyük bir potansiyeli var.
    likely | muhtemel | It's likely to rain. | Yağmur yağması muhtemel.
    unlikely | olası değil | It's unlikely he'll come. | Gelmesi pek olası değil.
    apparent | belli, görünen | For no apparent reason. | Görünürde hiçbir sebep yokken.
    flexible | esnek | My hours are flexible. | Çalışma saatlerim esnek.
    consistent | tutarlı | You need to be consistent. | Tutarlı olman lazım.
    comfortable | rahat | These shoes are really comfortable. | Bu ayakkabılar çok rahat.
    convenient | uygun, elverişli | Is Monday convenient for you? | Pazartesi senin için uygun mu?
    upper | üst | It's on the upper floor. | Üst katta.
    lower | alt, daha düşük | Lower your voice. | Sesini alçalt.
    inner | iç | Find your inner peace. | İç huzurunu bul.
    internal | iç, dahili | It's an internal problem. | Bu iç bir sorun.
    external | dış, harici | Connect an external hard drive. | Harici bir sabit disk bağla.
    central | merkezi | The hotel is very central. | Otel çok merkezi.
    remote | uzak / uzaktan / kumanda | Where's the remote? | Kumanda nerede?
    environmental | çevresel | Environmental problems are growing. | Çevre sorunları artıyor.
    daily | günlük | Take one pill daily. | Günde bir hap al.
    annual | yıllık | It's our annual family trip. | Yıllık aile gezimiz.
    moral | ahlaki | It's a moral question. | Ahlaki bir soru.
    civil | sivil, medeni | It's a civil wedding. | Resmi nikâh.
    nuclear | nükleer | They built a nuclear power plant. | Nükleer santral inşa ettiler.
    industrial | sanayi, endüstriyel | It's an industrial area. | Sanayi bölgesi.
    academic | akademik | She has a strong academic background. | Güçlü bir akademik geçmişi var.
    educational | eğitici | It's an educational game for kids. | Çocuklar için eğitici bir oyun.
    corporate | kurumsal | I don't like corporate life. | Kurumsal hayatı sevmiyorum.
    competitive | rekabetçi | He's very competitive. | Çok rekabetçi biri.
    conservative | tutucu, muhafazakâr | My parents are quite conservative. | Ailem oldukça muhafazakâr.
    contemporary | çağdaş | I like contemporary art. | Çağdaş sanatı severim.
    north | kuzey | We drove north. | Kuzeye doğru sürdük.
    south | güney | It's warmer in the south. | Güneyde hava daha sıcak.
    east | doğu | The sun rises in the east. | Güneş doğudan doğar.
    west | batı | They live in the west of the city. | Şehrin batısında oturuyorlar.

    # Zarflar
    actually | aslında | Actually, I've changed my mind. | Aslında fikrimi değiştirdim.
    basically | kısacası, temelde | Basically, it's free. | Kısacası bedava.
    absolutely | kesinlikle, kesinlikle evet | Absolutely! Let's do it. | Kesinlikle! Hadi yapalım.
    definitely | kesinlikle, kesin | I'll definitely be there. | Kesinlikle orada olacağım.
    certainly | elbette, kesinlikle | Certainly, sir. | Elbette efendim.
    probably | muhtemelen | I'll probably be late. | Muhtemelen geç kalacağım.
    possibly | belki, muhtemelen | Could you possibly help me? | Bana yardım edebilmen mümkün mü?
    perhaps | belki | Perhaps we should leave. | Belki de gitmeliyiz.
    maybe | belki | Maybe next time. | Belki bir dahaki sefere.
    apparently | görünüşe göre | Apparently, they broke up. | Görünüşe göre ayrılmışlar.
    obviously | belli ki, tabii ki | Obviously, I said yes. | Tabii ki evet dedim.
    clearly | açıkça, belli ki | He clearly doesn't care. | Belli ki umursamıyor.
    seriously | cidden, ciddi şekilde | Seriously, are you okay? | Cidden, iyi misin?
    honestly | dürüst olmak gerekirse | Honestly, I don't know. | Dürüst olmak gerekirse bilmiyorum.
    exactly | tam olarak, aynen | Exactly! That's what I mean. | Aynen! Demek istediğim bu.
    totally | tamamen, kesinlikle | I totally forgot. | Tamamen unuttum.
    completely | tamamen | I completely agree. | Tamamen katılıyorum.
    entirely | tamamen, bütünüyle | It's entirely your fault. | Tamamen senin hatan.
    fully | tamamen, tam olarak | The hotel is fully booked. | Otel tamamen dolu.
    really | gerçekten, çok | I really like it. | Gerçekten beğendim.
    truly | gerçekten, içtenlikle | I'm truly sorry. | Gerçekten üzgünüm.
    quite | oldukça, epey | It's quite cold today. | Bugün hava epey soğuk.
    rather | oldukça / tercihen | I'd rather stay home. | Evde kalmayı tercih ederim.
    fairly | oldukça, epey | I'm fairly sure. | Oldukça eminim.
    pretty | oldukça (konuşma dili) | It's pretty good. | Oldukça iyi.
    extremely | son derece | It's extremely important. | Son derece önemli.
    highly | son derece, çok | I highly recommend it. | Şiddetle tavsiye ederim.
    slightly | biraz, hafifçe | It's slightly bigger. | Biraz daha büyük.
    somewhat | biraz, bir ölçüde | I was somewhat surprised. | Biraz şaşırdım.
    nearly | neredeyse | I nearly fell. | Neredeyse düşüyordum.
    almost | neredeyse | We're almost there. | Neredeyse geldik.
    hardly | neredeyse hiç | I can hardly hear you. | Seni neredeyse hiç duyamıyorum.
    barely | ancak, zar zor | I barely slept last night. | Dün gece zar zor uyudum.
    mostly | çoğunlukla | It's mostly sunny. | Çoğunlukla güneşli.
    mainly | başlıca, çoğunlukla | I mainly work from home. | Çoğunlukla evden çalışıyorum.
    largely | büyük ölçüde | It's largely my fault. | Büyük ölçüde benim hatam.
    partly | kısmen | It was partly my fault. | Kısmen benim hatamdı.
    especially | özellikle | I love fruit, especially mangoes. | Meyveyi severim, özellikle mangoyu.
    particularly | özellikle | It's not particularly cold. | Pek de soğuk değil.
    specifically | özellikle, açıkça | I specifically asked for no sugar. | Açıkça şekersiz istemiştim.
    generally | genellikle, genel olarak | I generally get up at seven. | Genellikle yedide kalkarım.
    usually | genellikle | I usually walk to work. | Genellikle işe yürüyerek giderim.
    normally | normalde | Normally, I don't drink coffee. | Normalde kahve içmem.
    typically | tipik olarak, genelde | It typically takes an hour. | Genelde bir saat sürüyor.
    often | sık sık | Do you come here often? | Buraya sık gelir misin?
    frequently | sık sık | This question is asked frequently. | Bu soru sık sık soruluyor.
    sometimes | bazen | Sometimes I work late. | Bazen geç saate kadar çalışırım.
    occasionally | ara sıra | I occasionally eat meat. | Ara sıra et yerim.
    rarely | nadiren | I rarely watch TV. | Nadiren televizyon izlerim.
    never | asla, hiç | I've never been to Paris. | Hiç Paris'e gitmedim.
    ever | hiç (soru) | Have you ever tried sushi? | Hiç suşi denedin mi?
    always | her zaman | You're always late. | Hep geç kalıyorsun.
    forever | sonsuza dek | I'll love you forever. | Seni sonsuza dek seveceğim.
    regularly | düzenli olarak | I exercise regularly. | Düzenli spor yapıyorum.
    constantly | sürekli | He's constantly on his phone. | Sürekli telefonunda.
    immediately | hemen, derhal | Call me immediately. | Beni hemen ara.
    suddenly | aniden | Suddenly, the lights went out. | Aniden ışıklar söndü.
    quickly | çabucak | Come here quickly! | Çabuk gel buraya!
    rapidly | hızla | Prices are rising rapidly. | Fiyatlar hızla artıyor.
    slowly | yavaşça | Drive slowly. | Yavaş sür.
    gradually | yavaş yavaş, giderek | It's gradually getting better. | Yavaş yavaş düzeliyor.
    quietly | sessizce | She closed the door quietly. | Kapıyı sessizce kapattı.
    easily | kolayca | You can easily do it yourself. | Bunu kendin kolayca yapabilirsin.
    carefully | dikkatlice | Listen carefully. | Dikkatlice dinle.
    badly | kötü, fena halde | I need a coffee badly. | Fena halde kahveye ihtiyacım var.
    properly | doğru düzgün | Do it properly. | Düzgünce yap.
    perfectly | mükemmel şekilde | It fits perfectly. | Tam oldu.
    successfully | başarıyla | The update was installed successfully. | Güncelleme başarıyla yüklendi.
    directly | doğrudan | Talk to him directly. | Onunla doğrudan konuş.
    personally | şahsen | Personally, I prefer the blue one. | Şahsen maviyi tercih ederim.
    recently | son zamanlarda | Have you seen him recently? | Son zamanlarda onu gördün mü?
    currently | şu anda | I'm currently living in Izmir. | Şu anda İzmir'de yaşıyorum.
    previously | daha önce | I previously worked in a bank. | Daha önce bir bankada çalıştım.
    originally | aslen, başlangıçta | I'm originally from Trabzon. | Aslen Trabzonluyum.
    initially | başlangıçta | Initially, I didn't like him. | Başta ondan hoşlanmamıştım.
    eventually | sonunda | Eventually, she said yes. | Sonunda evet dedi.
    finally | sonunda, nihayet | Finally! You're here! | Nihayet! Geldin!
    ultimately | nihayetinde | Ultimately, it's your choice. | Nihayetinde senin seçimin.
    meanwhile | bu arada, o sırada | Meanwhile, I'll make some tea. | Bu arada ben çay yaparım.
    instead | onun yerine | Let's walk instead. | Onun yerine yürüyelim.
    otherwise | yoksa, aksi halde | Hurry, otherwise we'll be late. | Acele et, yoksa geç kalacağız.
    anyway | neyse, her neyse | Anyway, let's move on. | Neyse, devam edelim.
    indeed | gerçekten, hakikaten | It was indeed a great day. | Gerçekten harika bir gündü.
    twice | iki kez | I've seen that movie twice. | O filmi iki kez izledim.
    together | birlikte | Let's do it together. | Hadi birlikte yapalım.
    alone | yalnız | I live alone. | Yalnız yaşıyorum.
    apart | ayrı, uzak | We've been apart for a month. | Bir aydır ayrıyız.
    ahead | ileride, önde | Go ahead, I'll catch up. | Sen önden git, ben yetişirim.
    anywhere | herhangi bir yer(de) | Sit anywhere you like. | İstediğin yere otur.
    somewhere | bir yerde, bir yere | I left my phone somewhere. | Telefonumu bir yerde bıraktım.
    nowhere | hiçbir yer(de) | There's nowhere to park. | Park edecek hiç yer yok.
    elsewhere | başka bir yerde | Let's eat elsewhere. | Başka bir yerde yiyelim.
    everywhere | her yerde | I've looked everywhere. | Her yere baktım.
    upstairs | üst kat(ta) | My room is upstairs. | Odam üst katta.
    downstairs | alt kat(ta) | Breakfast is downstairs. | Kahvaltı alt katta.
    unfortunately | maalesef | Unfortunately, it's sold out. | Maalesef tükendi.
    luckily | neyse ki | Luckily, nobody was hurt. | Neyse ki kimse yaralanmadı.
    hopefully | umarım | Hopefully, it'll be sunny. | Umarım güneşli olur.
    surely | elbette, muhakkak | Surely you don't believe that? | Buna inanmıyorsun herhalde?
    naturally | doğal olarak, tabii ki | Naturally, she was upset. | Doğal olarak üzüldü.
    already | zaten, çoktan | I've already eaten. | Ben zaten yedim.
    still | hâlâ | Are you still here? | Hâlâ burada mısın?
    yet | henüz, daha | I haven't finished yet. | Henüz bitirmedim.
    soon | yakında | See you soon! | Yakında görüşürüz!
    lately | son zamanlarda | I've been tired lately. | Son zamanlarda yorgunum.

    # Bağlaçlar ve bağlayıcılar
    although | -e rağmen, gerçi | Although it was raining, we went out. | Yağmur yağmasına rağmen dışarı çıktık.
    though | gerçi, yine de | It's expensive. Worth it, though. | Pahalı. Gerçi değer.
    however | ancak, ne var ki | It's cheap. However, it's not good. | Ucuz. Ancak iyi değil.
    despite | -e rağmen | Despite the rain, we had fun. | Yağmura rağmen eğlendik.
    unless | -medikçe, -mezse | Don't call unless it's urgent. | Acil olmadıkça arama.
    whether | -ip -mediği | I don't know whether he's coming. | Gelip gelmeyeceğini bilmiyorum.
    while | iken, -rken / oysa | I listen to music while I work. | Çalışırken müzik dinlerim.
    whereas | oysa, -diği halde | I like tea, whereas she likes coffee. | Ben çay severim, oysa o kahve sever.
    since | -den beri / çünkü | I've known him since school. | Onu okuldan beri tanıyorum.
    until | -e kadar | Wait until I get back. | Ben dönene kadar bekle.
    therefore | bu nedenle | It's late, therefore we should go. | Geç oldu, bu yüzden gitmeliyiz.
    thus | böylece, bu yüzden | He missed the bus, thus he was late. | Otobüsü kaçırdı, bu yüzden geç kaldı.
    furthermore | ayrıca, üstelik | Furthermore, it's very cheap. | Üstelik çok ucuz.
    moreover | dahası, üstelik | Moreover, the staff were rude. | Dahası, personel kabaydı.
    nevertheless | yine de | It was hard. Nevertheless, we finished. | Zordu. Yine de bitirdik.
    besides | ayrıca, -den başka | Besides, I'm too tired to go. | Ayrıca gidemeyecek kadar yorgunum.
    whenever | ne zaman ... olursa | Call me whenever you want. | İstediğin zaman ara.
    wherever | nereye ... olursa | I'll follow you wherever you go. | Nereye gidersen gideyim seni takip ederim.
    either | ikisinden biri / de (olumsuz) | I don't like it either. | Ben de beğenmedim.
    neither | ikisi de değil | Neither of them came. | İkisi de gelmedi.
    nor | ne de | I have neither time nor money. | Ne zamanım var ne de param.
    except | hariç, dışında | Everyone came except Tom. | Tom hariç herkes geldi.
    unlike | -in aksine | Unlike me, she loves running. | Benim aksime, koşmaya bayılıyor.
    within | içinde (süre, alan) | I'll call you within an hour. | Bir saat içinde ararım.
    without | -sız, olmadan | I can't live without coffee. | Kahvesiz yaşayamam.
    throughout | boyunca | It rained throughout the day. | Gün boyunca yağmur yağdı.
    beyond | ötesinde | It's beyond my control. | Benim kontrolümün dışında.
    among | arasında (çok) | Is he among the winners? | Kazananların arasında mı?
    between | arasında (iki) | It's between the bank and the café. | Bankayla kafenin arasında.
    against | karşı, -e yaslı | Are you for or against it? | Lehinde misin aleyhinde mi?
    across | karşısında, boyunca | The shop is across the street. | Dükkân caddenin karşısında.
    during | sırasında, boyunca | I fell asleep during the movie. | Film sırasında uyuyakaldım.
    per | başına | It costs ten dollars per person. | Kişi başı on dolar.
    via | aracılığıyla, üzerinden | I'll send it via email. | E-postayla gönderirim.
    plus | artı, ayrıca | It's cheap, plus it's close. | Ucuz, üstelik yakın.
    """
}
