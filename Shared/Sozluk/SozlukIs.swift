import Foundation

/// Sözlük 3: iş, okul ve öğrenme, teknoloji ve internet, belgeler ve yazışma.
/// Biçim: `ingilizce | türkçe | örnek | örneğin türkçesi`. Kaynak ve kurallar: WordList.swift.
extension WordList {
    static let workText = """
    # İş ve kariyer
    job | iş | I just got a new job! | Yeni bir iş buldum!
    career | kariyer | She wants a career in medicine. | Tıpta kariyer yapmak istiyor.
    profession | meslek | Teaching is a hard profession. | Öğretmenlik zor bir meslek.
    professional | profesyonel | He's a professional photographer. | Profesyonel bir fotoğrafçı.
    employ | istihdam etmek, çalıştırmak | The company employs 200 people. | Şirket 200 kişi çalıştırıyor.
    employee | çalışan | All employees get a bonus. | Bütün çalışanlar ikramiye alıyor.
    employer | işveren | My employer pays for the course. | Kursun parasını işverenim ödüyor.
    employment | istihdam, iş | It's hard to find employment here. | Burada iş bulmak zor.
    unemployment | işsizlik | Unemployment is rising. | İşsizlik artıyor.
    hire | işe almak / kiralamak | They hired a new designer. | Yeni bir tasarımcı işe aldılar.
    fire | kovmak (işten) / ateş, yangın | He got fired for being late. | Geç kaldığı için kovuldu.
    quit | bırakmak, istifa etmek | I'm thinking of quitting my job. | İşimi bırakmayı düşünüyorum.
    retire | emekli olmak | My dad retired last year. | Babam geçen yıl emekli oldu.
    boss | patron | My boss is on vacation. | Patronum tatilde.
    manager | müdür, yönetici | Can I speak to the manager? | Müdürle konuşabilir miyim?
    manage | yönetmek / başarmak | How did you manage to finish so fast? | Bu kadar hızlı bitirmeyi nasıl başardın?
    management | yönetim | The new management changed everything. | Yeni yönetim her şeyi değiştirdi.
    staff | personel | The staff are really friendly. | Personel gerçekten güler yüzlü.
    team | takım, ekip | We're a small team. | Küçük bir ekibiz.
    crew | ekip, mürettebat | The film crew arrived early. | Film ekibi erken geldi.
    assistant | asistan, yardımcı | Ask my assistant to book a time. | Asistanımdan bir saat ayarlamasını iste.
    secretary | sekreter | Leave a message with the secretary. | Sekretere mesaj bırak.
    director | müdür / yönetmen | She's the director of the company. | Şirketin müdürü o.
    executive | yönetici | He's a senior executive. | Üst düzey bir yönetici.
    chief | şef, baş | The chief engineer checked it. | Baş mühendis kontrol etti.
    chairman | yönetim kurulu başkanı | The chairman opened the meeting. | Yönetim kurulu başkanı toplantıyı açtı.
    senior | kıdemli, üst | She's a senior developer. | Kıdemli bir yazılımcı.
    expert | uzman | Ask an expert. | Bir uzmana sor.
    specialist | uzman (alan) | You should see a specialist. | Bir uzmana görünmelisin.
    lawyer | avukat | You need a good lawyer. | İyi bir avukata ihtiyacın var.
    engineer | mühendis | My brother is an engineer. | Abim mühendis.
    pilot | pilot | The pilot says we're landing soon. | Pilot yakında ineceğimizi söylüyor.
    journalist | gazeteci | A journalist called about the story. | Haber için bir gazeteci aradı.
    office | ofis, büro | I'll be in the office until six. | Altıya kadar ofisteyim.
    company | şirket / arkadaşlık | Which company do you work for? | Hangi şirkette çalışıyorsun?
    firm | firma / sağlam | She works for a law firm. | Bir hukuk firmasında çalışıyor.
    business | iş, ticaret | How's business? | İşler nasıl?
    industry | sektör, sanayi | He works in the gaming industry. | Oyun sektöründe çalışıyor.
    agency | ajans | I booked it through a travel agency. | Bir seyahat acentesi üzerinden ayarladım.
    client | müşteri (hizmet) | I have a meeting with a client. | Bir müşteriyle toplantım var.
    meeting | toplantı | The meeting starts at nine. | Toplantı dokuzda başlıyor.
    conference | konferans | She's speaking at a conference. | Bir konferansta konuşma yapıyor.
    agenda | gündem | What's on the agenda today? | Bugün gündemde ne var?
    presentation | sunum | I have to give a presentation tomorrow. | Yarın sunum yapmam lazım.
    deadline | son teslim tarihi | The deadline is Friday. | Son teslim tarihi cuma.
    schedule | program, takvim | My schedule is full this week. | Bu hafta programım dolu.
    task | görev, iş | I have a few tasks to finish. | Bitirmem gereken birkaç iş var.
    project | proje | We're starting a new project. | Yeni bir projeye başlıyoruz.
    goal | hedef / gol | What's your goal for this year? | Bu yılki hedefin ne?
    target | hedef | We hit our sales target. | Satış hedefimizi tutturduk.
    aim | amaç, hedeflemek | Our aim is to finish by June. | Amacımız hazirana kadar bitirmek.
    plan | plan, planlamak | What's the plan for tonight? | Bu akşam için plan ne?
    strategy | strateji | We need a better strategy. | Daha iyi bir stratejiye ihtiyacımız var.
    priority | öncelik | Safety is our top priority. | Güvenlik önceliğimiz.
    responsibility | sorumluluk | It's your responsibility. | Bu senin sorumluluğun.
    duty | görev, vazife | It's my duty to tell you. | Sana söylemek benim görevim.
    effort | çaba | Thanks for all your effort. | Bütün emeğin için teşekkürler.
    achieve | başarmak | We achieved a lot this year. | Bu yıl çok şey başardık.
    achievement | başarı | Finishing the marathon was a big achievement. | Maratonu bitirmek büyük bir başarıydı.
    succeed | başarmak, başarılı olmak | If you work hard, you'll succeed. | Çok çalışırsan başarırsın.
    success | başarı | The party was a big success. | Parti büyük başarıydı.
    fail | başarısız olmak, kalmak | I failed my driving test. | Ehliyet sınavından kaldım.
    failure | başarısızlık, arıza | The project was a total failure. | Proje tam bir başarısızlıktı.
    promotion | terfi / tanıtım | She got a promotion last month. | Geçen ay terfi aldı.
    experience | deneyim, tecrübe | Do you have any work experience? | İş deneyimin var mı?
    interview | mülakat, röportaj | How did the job interview go? | İş görüşmesi nasıl geçti?
    apply | başvurmak / uygulamak | I applied for three jobs. | Üç işe başvurdum.
    application | başvuru / uygulama | Fill in the application form. | Başvuru formunu doldur.
    candidate | aday | There are five candidates for the job. | İş için beş aday var.
    qualification | nitelik, diploma | What qualifications do you need? | Hangi niteliklere ihtiyaç var?
    contract | sözleşme | Read the contract before you sign. | İmzalamadan önce sözleşmeyi oku.
    sign | imzalamak / işaret, tabela | Sign here, please. | Buraya imza atın lütfen.
    shift | vardiya / kaydırmak | I work the night shift. | Gece vardiyasında çalışıyorum.
    overtime | fazla mesai | I worked overtime all week. | Bütün hafta fazla mesai yaptım.
    break | mola / kırmak | Let's take a short break. | Kısa bir mola verelim.
    trade | ticaret, takas | Trade between the two countries grew. | İki ülke arasındaki ticaret arttı.
    market | pazar, piyasa | The housing market is crazy right now. | Konut piyasası şu an çılgın.
    competition | rekabet / yarışma | There's a lot of competition for jobs. | İşler için çok rekabet var.
    competitor | rakip (firma) | Our competitor lowered their prices. | Rakibimiz fiyatlarını düşürdü.
    commercial | ticari / reklam | It's a commercial building. | Ticari bir bina.
    advertise | reklam vermek | They advertise on social media. | Sosyal medyada reklam veriyorlar.
    advertisement | reklam, ilan | I saw an advertisement for the job. | İş ilanını gördüm.
    ad | reklam, ilan | Skip the ad. | Reklamı geç.
    campaign | kampanya | Their new ad campaign is everywhere. | Yeni reklam kampanyaları her yerde.
    launch | piyasaya sürmek, başlatmak | They're launching a new phone. | Yeni bir telefon piyasaya sürüyorlar.
    produce | üretmek | The factory produces car parts. | Fabrika araba parçaları üretiyor.
    production | üretim / yapım | Production stopped for a week. | Üretim bir haftalığına durdu.
    supply | tedarik, sağlamak | We supply restaurants with fresh bread. | Restoranlara taze ekmek sağlıyoruz.
    demand | talep, talep etmek | There's a big demand for nurses. | Hemşirelere büyük talep var.
    negotiate | pazarlık etmek, müzakere etmek | We negotiated a better price. | Daha iyi bir fiyat için pazarlık ettik.
    organize | düzenlemek, organize etmek | Who organized the party? | Partiyi kim düzenledi?
    organization | kuruluş, organizasyon | She works for a charity organization. | Bir yardım kuruluşunda çalışıyor.
    union | sendika, birlik | He joined the union. | Sendikaya katıldı.
    committee | komite, kurul | The committee will decide. | Kurul karar verecek.
    council | belediye meclisi, konsey | The council fixed the road. | Belediye yolu tamir etti.
    volunteer | gönüllü | I volunteer at an animal shelter. | Bir hayvan barınağında gönüllüyüm.
    charity | hayır kurumu, bağış | We gave money to charity. | Hayır kurumuna para bağışladık.

    # Okul ve öğrenme
    education | eğitim | Education is free here. | Burada eğitim ücretsiz.
    school | okul | My kids walk to school. | Çocuklarım okula yürüyerek gidiyor.
    university | üniversite | Which university did you go to? | Hangi üniversiteye gittin?
    college | yüksekokul, üniversite | He dropped out of college. | Üniversiteyi bıraktı.
    pupil | öğrenci (okul) / göz bebeği | The school has 500 pupils. | Okulun 500 öğrencisi var.
    graduate | mezun, mezun olmak | She graduated last summer. | Geçen yaz mezun oldu.
    degree | diploma, derece | He has a degree in history. | Tarih diploması var.
    professor | profesör | Our professor is really strict. | Profesörümüz çok katı.
    lecture | ders (konferans), ders vermek | I missed the morning lecture. | Sabahki dersi kaçırdım.
    course | kurs, ders / tabii | I'm taking an online course. | Çevrimiçi bir kursa gidiyorum.
    subject | ders, konu | Math was my worst subject. | Matematik en kötü dersimdi.
    homework | ev ödevi | Did you finish your homework? | Ödevini bitirdin mi?
    assignment | ödev, görev | The assignment is due Monday. | Ödev pazartesi teslim.
    essay | kompozisyon, deneme | I have to write a 1,000-word essay. | Bin kelimelik bir kompozisyon yazmam lazım.
    exam | sınav | I have an exam tomorrow. | Yarın sınavım var.
    test | test, sınav, denemek | Let's test it first. | Önce bir deneyelim.
    grade | not (sınav), sınıf | I got a good grade in English. | İngilizceden iyi not aldım.
    score | puan, skor | What's the score? | Skor kaç?
    pass | geçmek (sınav) / uzatmak | I passed the test! | Sınavı geçtim!
    study | ders çalışmak, çalışma | I need to study tonight. | Bu akşam ders çalışmam lazım.
    learn | öğrenmek | I want to learn to swim. | Yüzmeyi öğrenmek istiyorum.
    teach | öğretmek | Can you teach me how to do it? | Bana nasıl yapıldığını öğretir misin?
    practice | pratik, alıştırma yapmak | Practice makes perfect. | Pratik mükemmelleştirir.
    revise | tekrar etmek (ders) / düzeltmek | I'm revising for my finals. | Final sınavlarım için tekrar yapıyorum.
    memorize | ezberlemek | I can't memorize all these words. | Bütün bu kelimeleri ezberleyemiyorum.
    knowledge | bilgi | He has a lot of knowledge about cars. | Arabalar hakkında çok bilgisi var.
    research | araştırma, araştırmak | Do some research before you buy. | Almadan önce biraz araştır.
    experiment | deney | We did an experiment in chemistry class. | Kimya dersinde bir deney yaptık.
    laboratory | laboratuvar | The samples are in the laboratory. | Örnekler laboratuvarda.
    science | bilim | I love science fiction. | Bilim kurguya bayılırım.
    scientific | bilimsel | There's no scientific proof. | Bilimsel bir kanıt yok.
    theory | teori, kuram | It's just a theory. | Sadece bir teori.
    mathematics | matematik | She's brilliant at mathematics. | Matematikte harika.
    history | tarih | I love history documentaries. | Tarih belgesellerine bayılırım.
    language | dil | How many languages do you speak? | Kaç dil konuşuyorsun?
    vocabulary | kelime bilgisi | Reading improves your vocabulary. | Okumak kelime bilgini geliştirir.
    grammar | dil bilgisi | English grammar isn't that hard. | İngilizce dil bilgisi o kadar zor değil.
    pronounce | telaffuz etmek | How do you pronounce this word? | Bu kelimeyi nasıl telaffuz ediyorsun?
    accent | aksan | She has a strong Scottish accent. | Belirgin bir İskoç aksanı var.
    translate | çevirmek (dil) | Can you translate this for me? | Bunu benim için çevirebilir misin?
    phrase | ifade, kalıp | That's a useful phrase. | Bu işe yarar bir ifade.
    definition | tanım | Look up the definition. | Tanımına bak.
    instruction | talimat | Read the instructions first. | Önce talimatları oku.
    explain | açıklamak | Let me explain. | Açıklayayım.
    explanation | açıklama | There must be an explanation. | Bir açıklaması olmalı.
    example | örnek | Can you give me an example? | Bir örnek verebilir misin?
    concentrate | odaklanmak | I can't concentrate with this noise. | Bu gürültüyle odaklanamıyorum.
    attention | dikkat | Pay attention, please. | Dikkat edin lütfen.
    mistake | hata, yanlış | Everyone makes mistakes. | Herkes hata yapar.
    error | hata | There's an error in the code. | Kodda bir hata var.
    correct | doğru, düzeltmek | Is that the correct answer? | Doğru cevap bu mu?
    improve | geliştirmek, iyileşmek | Your English has really improved. | İngilizcen gerçekten gelişmiş.
    progress | ilerleme | We're making good progress. | İyi ilerliyoruz.
    level | seviye | What level are you in the game? | Oyunda kaçıncı seviyedesin?

    # Teknoloji ve internet
    technology | teknoloji | Technology changes so fast. | Teknoloji çok hızlı değişiyor.
    device | cihaz | Turn off all your devices. | Tüm cihazlarını kapat.
    software | yazılım | Install the latest software. | En son yazılımı yükle.
    app | uygulama | Download the app on your phone. | Uygulamayı telefonuna indir.
    install | yüklemek, kurmak | It takes a minute to install. | Kurulumu bir dakika sürüyor.
    update | güncelleme, güncellemek | Your phone needs an update. | Telefonunun güncellemeye ihtiyacı var.
    download | indirmek | I'll download the file tonight. | Dosyayı bu akşam indiririm.
    upload | yüklemek (internete) | Upload the photos to the cloud. | Fotoğrafları buluta yükle.
    file | dosya | I sent you the file. | Dosyayı sana gönderdim.
    folder | klasör | It's in the Documents folder. | Belgeler klasöründe.
    data | veri | Don't share your personal data. | Kişisel verilerini paylaşma.
    online | çevrimiçi | I bought it online. | İnternetten aldım.
    website | web sitesi | Check their website for details. | Ayrıntılar için web sitelerine bak.
    web | ağ, web | I found it on the web. | İnternette buldum.
    network | ağ | The network is down. | Ağ çöktü.
    connection | bağlantı | My connection is really slow. | Bağlantım çok yavaş.
    connect | bağlanmak, bağlamak | I can't connect to the Wi-Fi. | Wi-Fi'ye bağlanamıyorum.
    signal | sinyal, işaret | There's no signal in here. | Burada sinyal yok.
    battery | pil, batarya | My battery is almost dead. | Şarjım bitmek üzere.
    charge | şarj etmek / ücret almak | I need to charge my phone. | Telefonumu şarj etmem lazım.
    screen | ekran | My screen is cracked. | Ekranım çatlak.
    click | tıklamak | Click on the link. | Linke tıkla.
    link | bağlantı, link | Send me the link. | Bana linki gönder.
    search | aramak, arama | Search for it online. | İnternette ara.
    browse | gezinmek (internette) | I'm just browsing. | Sadece bakınıyorum.
    scroll | kaydırmak (ekran) | Scroll down to the bottom. | En alta kaydır.
    type | yazmak (klavye) / tür | I type really fast. | Çok hızlı yazarım.
    password | şifre | I forgot my password again. | Şifremi yine unuttum.
    user | kullanıcı | Create a new user account. | Yeni bir kullanıcı hesabı oluştur.
    profile | profil | Update your profile picture. | Profil fotoğrafını güncelle.
    post | gönderi, paylaşmak / posta | She posted a photo on Instagram. | Instagram'da bir fotoğraf paylaştı.
    share | paylaşmak | Share it with your friends. | Arkadaşlarınla paylaş.
    comment | yorum | Read the comments. | Yorumları oku.
    blog | blog | She writes a travel blog. | Bir seyahat blogu yazıyor.
    stream | yayın akışı, canlı yayın yapmak | He streams games every night. | Her gece oyun yayını yapıyor.
    subscribe | abone olmak | Don't forget to subscribe. | Abone olmayı unutmayın.
    notification | bildirim | Turn off notifications. | Bildirimleri kapat.
    digital | dijital | Everything is digital now. | Artık her şey dijital.
    electronic | elektronik | Turn off electronic devices. | Elektronik cihazları kapatın.
    virtual | sanal | We had a virtual meeting. | Sanal bir toplantı yaptık.
    keyboard | klavye | My keyboard isn't working. | Klavyem çalışmıyor.
    printer | yazıcı | The printer is out of paper. | Yazıcının kâğıdı bitti.
    print | yazdırmak, basmak | Can you print this for me? | Bunu benim için yazdırabilir misin?
    scan | taramak | Scan the QR code. | QR kodu tara.
    copy | kopya, kopyalamak | Copy and paste it here. | Kopyalayıp buraya yapıştır.
    paste | yapıştırmak | Paste the link in the chat. | Linki sohbete yapıştır.
    delete | silmek | I accidentally deleted the photo. | Fotoğrafı yanlışlıkla sildim.
    crash | çökmek / kaza | The game keeps crashing. | Oyun sürekli çöküyor.
    bug | hata (yazılım) / böcek | There's a bug in the app. | Uygulamada bir hata var.
    restart | yeniden başlatmak | Try restarting your computer. | Bilgisayarını yeniden başlatmayı dene.
    hack | hacklemek | My account got hacked. | Hesabım hacklendi.
    security | güvenlik | Security is really tight here. | Burada güvenlik çok sıkı.
    privacy | gizlilik | Check your privacy settings. | Gizlilik ayarlarını kontrol et.
    setting | ayar / ortam | Change the language in the settings. | Dili ayarlardan değiştir.
    feature | özellik | This phone has a cool new feature. | Bu telefonun havalı yeni bir özelliği var.
    version | sürüm | Is this the latest version? | Bu son sürüm mü?
    format | biçim, format | Save it in PDF format. | PDF formatında kaydet.
    tool | alet, araç | This app is a great tool for learning. | Bu uygulama öğrenmek için harika bir araç.
    access | erişim, erişmek | I can't access my email. | E-postama erişemiyorum.
    available | mevcut, müsait | Is this available in black? | Bunun siyahı var mı?
    automatic | otomatik | The doors are automatic. | Kapılar otomatik.
    machine | makine | The coffee machine is broken. | Kahve makinesi bozuk.
    engine | motor | The engine won't start. | Motor çalışmıyor.
    cable | kablo | Do you have a USB cable? | USB kablon var mı?
    monitor | monitör / izlemek | I use two monitors at work. | İşte iki monitör kullanıyorum.

    # Belgeler ve yazışma
    document | belge | Sign the document and send it back. | Belgeyi imzalayıp geri gönder.
    form | form | Fill out this form, please. | Lütfen bu formu doldurun.
    fill | doldurmak | Fill in your name and address. | Adını ve adresini doldur.
    email | e-posta | I'll send you an email. | Sana bir e-posta gönderirim.
    reply | cevap, cevap vermek | He still hasn't replied. | Hâlâ cevap vermedi.
    respond | yanıt vermek | Please respond by Friday. | Lütfen cuma gününe kadar yanıt verin.
    attach | eklemek (dosya), iliştirmek | I've attached the photos. | Fotoğrafları ekledim.
    forward | iletmek / ileri | Can you forward me that email? | O e-postayı bana iletir misin?
    request | istek, rica etmek | I sent a friend request. | Arkadaşlık isteği gönderdim.
    confirm | onaylamak, teyit etmek | Please confirm your booking. | Lütfen rezervasyonunuzu onaylayın.
    cancel | iptal etmek | The flight was canceled. | Uçuş iptal edildi.
    register | kayıt olmak | Register for free. | Ücretsiz kaydol.
    detail | ayrıntı | Send me the details. | Ayrıntıları bana gönder.
    summary | özet | Can you give me a quick summary? | Kısa bir özet verebilir misin?
    summarize | özetlemek | Let me summarize the main points. | Ana noktaları özetleyeyim.
    report | rapor, bildirmek | I'll write the report tonight. | Raporu bu akşam yazarım.
    note | not | I left a note on the fridge. | Buzdolabına bir not bıraktım.
    list | liste | Make a shopping list. | Bir alışveriş listesi yap.
    draft | taslak | This is just a first draft. | Bu sadece ilk taslak.
    edit | düzenlemek | Can you edit my essay? | Kompozisyonumu düzenleyebilir misin?
    title | başlık, unvan | What's the title of the book? | Kitabın adı ne?
    chapter | bölüm (kitap) | I've read the first chapter. | İlk bölümü okudum.
    page | sayfa | Turn to page ten. | Onuncu sayfayı açın.
    paragraph | paragraf | Read the second paragraph. | İkinci paragrafı oku.
    text | metin, mesaj atmak | Text me when you get home. | Eve varınca mesaj at.
    message | mesaj | Leave a message after the beep. | Bip sesinden sonra mesaj bırakın.
    letter | mektup, harf | I got a letter from the bank. | Bankadan bir mektup geldi.
    address | adres | What's your email address? | E-posta adresin ne?
    signature | imza | We need your signature here. | Burada imzanıza ihtiyacımız var.
    label | etiket | Read the label before washing. | Yıkamadan önce etiketi oku.
    reference | referans, gönderme | Do you have any references? | Referansların var mı?
    record | kayıt, kaydetmek | Keep a record of your expenses. | Masraflarının kaydını tut.
    official | resmi, yetkili | Is that the official website? | Resmi web sitesi bu mu?
    formal | resmi (dil, kıyafet) | It's a formal dinner, wear a suit. | Resmi bir yemek, takım elbise giy.
    informal | gayriresmi, samimi | Texting is informal. | Mesajlaşma samimi bir dil.
    permission | izin | You need permission to enter. | Girmek için izin gerekiyor.
    permit | izin belgesi, izin vermek | You need a parking permit. | Park izni gerekiyor.
    requirement | gereklilik, şart | What are the requirements? | Şartlar neler?
    """
}
