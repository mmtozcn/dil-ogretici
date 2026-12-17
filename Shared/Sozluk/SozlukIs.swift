import Foundation

/// Sözlük 3: iş, okul ve öğrenme, teknoloji ve internet, belgeler ve yazışma.
/// Biçim: `ingilizce | türkçe | örnek | örneğin türkçesi`. Kaynak ve kurallar: WordList.swift.
extension WordList {
    static let workText = """
    # İş ve kariyer
    profession | meslek | Teaching is a hard profession. | Öğretmenlik zor bir meslek.
    professional | profesyonel | He's a professional photographer. | Profesyonel bir fotoğrafçı.
    employ | istihdam etmek, çalıştırmak | The company employs 200 people. | Şirket 200 kişi çalıştırıyor.
    employee | çalışan | All employees get a bonus. | Bütün çalışanlar ikramiye alıyor.
    employer | işveren | My employer pays for the course. | Kursun parasını işverenim ödüyor.
    employment | istihdam, iş | It's hard to find employment here. | Burada iş bulmak zor.
    unemployment | işsizlik | Unemployment is rising. | İşsizlik artıyor.
    hire | işe almak / kiralamak | They hired a new designer. | Yeni bir tasarımcı işe aldılar.
    quit | bırakmak, istifa etmek | I'm thinking of quitting my job. | İşimi bırakmayı düşünüyorum.
    retire | emekli olmak | My dad retired last year. | Babam geçen yıl emekli oldu.
    boss | patron | My boss is on vacation. | Patronum tatilde.
    manager | müdür, yönetici | Can I speak to the manager? | Müdürle konuşabilir miyim?
    manage | yönetmek / başarmak | How did you manage to finish so fast? | Bu kadar hızlı bitirmeyi nasıl başardın?
    management | yönetim | The new management changed everything. | Yeni yönetim her şeyi değiştirdi.
    staff | personel | The staff are really friendly. | Personel gerçekten güler yüzlü.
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
    firm | firma / sağlam | She works for a law firm. | Bir hukuk firmasında çalışıyor.
    industry | sektör, sanayi | He works in the gaming industry. | Oyun sektöründe çalışıyor.
    agency | ajans | I booked it through a travel agency. | Bir seyahat acentesi üzerinden ayarladım.
    client | müşteri (hizmet) | I have a meeting with a client. | Bir müşteriyle toplantım var.
    conference | konferans | She's speaking at a conference. | Bir konferansta konuşma yapıyor.
    agenda | gündem | What's on the agenda today? | Bugün gündemde ne var?
    presentation | sunum | I have to give a presentation tomorrow. | Yarın sunum yapmam lazım.
    deadline | son teslim tarihi | The deadline is Friday. | Son teslim tarihi cuma.
    schedule | program, takvim | My schedule is full this week. | Bu hafta programım dolu.
    task | görev, iş | I have a few tasks to finish. | Bitirmem gereken birkaç iş var.
    goal | hedef / gol | What's your goal for this year? | Bu yılki hedefin ne?
    target | hedef | We hit our sales target. | Satış hedefimizi tutturduk.
    aim | amaç, hedeflemek | Our aim is to finish by June. | Amacımız hazirana kadar bitirmek.
    strategy | strateji | We need a better strategy. | Daha iyi bir stratejiye ihtiyacımız var.
    priority | öncelik | Safety is our top priority. | Güvenlik önceliğimiz.
    responsibility | sorumluluk | It's your responsibility. | Bu senin sorumluluğun.
    duty | görev, vazife | It's my duty to tell you. | Sana söylemek benim görevim.
    effort | çaba | Thanks for all your effort. | Bütün emeğin için teşekkürler.
    achieve | başarmak | We achieved a lot this year. | Bu yıl çok şey başardık.
    achievement | başarı | Finishing the marathon was a big achievement. | Maratonu bitirmek büyük bir başarıydı.
    succeed | başarmak, başarılı olmak | If you work hard, you'll succeed. | Çok çalışırsan başarırsın.
    fail | başarısız olmak, kalmak | I failed my driving test. | Ehliyet sınavından kaldım.
    failure | başarısızlık, arıza | The project was a total failure. | Proje tam bir başarısızlıktı.
    promotion | terfi / tanıtım | She got a promotion last month. | Geçen ay terfi aldı.
    experience | deneyim, tecrübe | Do you have any work experience? | İş deneyimin var mı?
    apply | başvurmak / uygulamak | I applied for three jobs. | Üç işe başvurdum.
    application | başvuru / uygulama | Fill in the application form. | Başvuru formunu doldur.
    candidate | aday | There are five candidates for the job. | İş için beş aday var.
    qualification | nitelik, diploma | What qualifications do you need? | Hangi niteliklere ihtiyaç var?
    contract | sözleşme | Read the contract before you sign. | İmzalamadan önce sözleşmeyi oku.
    sign | imzalamak / işaret, tabela | Sign here, please. | Buraya imza atın lütfen.
    shift | vardiya / kaydırmak | I work the night shift. | Gece vardiyasında çalışıyorum.
    overtime | fazla mesai | I worked overtime all week. | Bütün hafta fazla mesai yaptım.
    trade | ticaret, takas | Trade between the two countries grew. | İki ülke arasındaki ticaret arttı.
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
    pupil | öğrenci (okul) / göz bebeği | The school has 500 pupils. | Okulun 500 öğrencisi var.
    graduate | mezun, mezun olmak | She graduated last summer. | Geçen yaz mezun oldu.
    degree | diploma, derece | He has a degree in history. | Tarih diploması var.
    professor | profesör | Our professor is really strict. | Profesörümüz çok katı.
    lecture | ders (konferans), ders vermek | I missed the morning lecture. | Sabahki dersi kaçırdım.
    assignment | ödev, görev | The assignment is due Monday. | Ödev pazartesi teslim.
    essay | kompozisyon, deneme | I have to write a 1,000-word essay. | Bin kelimelik bir kompozisyon yazmam lazım.
    grade | not (sınav), sınıf | I got a good grade in English. | İngilizceden iyi not aldım.
    score | puan, skor | What's the score? | Skor kaç?
    pass | geçmek (sınav) / uzatmak | I passed the test! | Sınavı geçtim!
    revise | tekrar etmek (ders) / düzeltmek | I'm revising for my finals. | Final sınavlarım için tekrar yapıyorum.
    memorize | ezberlemek | I can't memorize all these words. | Bütün bu kelimeleri ezberleyemiyorum.
    knowledge | bilgi | He has a lot of knowledge about cars. | Arabalar hakkında çok bilgisi var.
    research | araştırma, araştırmak | Do some research before you buy. | Almadan önce biraz araştır.
    experiment | deney | We did an experiment in chemistry class. | Kimya dersinde bir deney yaptık.
    laboratory | laboratuvar | The samples are in the laboratory. | Örnekler laboratuvarda.
    scientific | bilimsel | There's no scientific proof. | Bilimsel bir kanıt yok.
    theory | teori, kuram | It's just a theory. | Sadece bir teori.
    mathematics | matematik | She's brilliant at mathematics. | Matematikte harika.
    vocabulary | kelime bilgisi | Reading improves your vocabulary. | Okumak kelime bilgini geliştirir.
    pronounce | telaffuz etmek | How do you pronounce this word? | Bu kelimeyi nasıl telaffuz ediyorsun?
    accent | aksan | She has a strong Scottish accent. | Belirgin bir İskoç aksanı var.
    translate | çevirmek (dil) | Can you translate this for me? | Bunu benim için çevirebilir misin?
    definition | tanım | Look up the definition. | Tanımına bak.
    instruction | talimat | Read the instructions first. | Önce talimatları oku.
    explanation | açıklama | There must be an explanation. | Bir açıklaması olmalı.
    concentrate | odaklanmak | I can't concentrate with this noise. | Bu gürültüyle odaklanamıyorum.
    attention | dikkat | Pay attention, please. | Dikkat edin lütfen.
    error | hata | There's an error in the code. | Kodda bir hata var.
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
    password | şifre | I forgot my password again. | Şifremi yine unuttum.
    user | kullanıcı | Create a new user account. | Yeni bir kullanıcı hesabı oluştur.
    profile | profil | Update your profile picture. | Profil fotoğrafını güncelle.
    comment | yorum | Read the comments. | Yorumları oku.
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
    engine | motor | The engine won't start. | Motor çalışmıyor.
    cable | kablo | Do you have a USB cable? | USB kablon var mı?
    monitor | monitör / izlemek | I use two monitors at work. | İşte iki monitör kullanıyorum.

    # Belgeler ve yazışma
    document | belge | Sign the document and send it back. | Belgeyi imzalayıp geri gönder.
    reply | cevap, cevap vermek | He still hasn't replied. | Hâlâ cevap vermedi.
    respond | yanıt vermek | Please respond by Friday. | Lütfen cuma gününe kadar yanıt verin.
    attach | eklemek (dosya), iliştirmek | I've attached the photos. | Fotoğrafları ekledim.
    forward | iletmek / ileri | Can you forward me that email? | O e-postayı bana iletir misin?
    request | istek, rica etmek | I sent a friend request. | Arkadaşlık isteği gönderdim.
    confirm | onaylamak, teyit etmek | Please confirm your booking. | Lütfen rezervasyonunuzu onaylayın.
    cancel | iptal etmek | The flight was canceled. | Uçuş iptal edildi.
    register | kayıt olmak | Register for free. | Ücretsiz kaydol.
    summary | özet | Can you give me a quick summary? | Kısa bir özet verebilir misin?
    summarize | özetlemek | Let me summarize the main points. | Ana noktaları özetleyeyim.
    draft | taslak | This is just a first draft. | Bu sadece ilk taslak.
    edit | düzenlemek | Can you edit my essay? | Kompozisyonumu düzenleyebilir misin?
    chapter | bölüm (kitap) | I've read the first chapter. | İlk bölümü okudum.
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
