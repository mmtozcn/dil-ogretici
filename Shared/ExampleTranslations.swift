import Foundation

/// Varsayılan listedeki örnek cümlelerin doğal Türkçe çevirileri (kelimesi kelimesine değil).
/// Biçim: `ingilizce | örnek cümlenin çevirisi`
extension WordList {
    static let exampleTranslationsText = """
    gonna | Bir kahve alacağım.
    wanna | Bizimle gelmek ister misin?
    gotta | Gitmem lazım, sonra görüşürüz.
    figure out | Bir yolunu buluruz.
    hang out | Bu hafta sonu takılalım.
    freak out | Panik yapma, sorun yok.
    screw up | Bu sefer gerçekten berbat ettim.
    mess up | Kusura bakma, siparişini karıştırdım.
    come on | Hadi, geç kalacağız!
    no way | Yok artık! Onunla tanıştın mı?
    I'm in | Bu akşam pizza mı? Ben varım.
    my bad | Ay, benim hatam. Seni görmedim.
    hold on | Bekle, hemen geliyorum.
    get it | Şimdi anladın mı?
    hang on | Dayan, geliyorum!
    calm down | Sakin ol, derin nefes al.
    knock it off | Kesin şunu ikiniz de!
    cut it out | Kes artık, hiç komik değil.
    chill | Rahat ol be dostum.
    awkward | Eee, bu biraz garip oldu.
    weird | O adam çok tuhaf.
    creepy | Bu ev insanı ürpertiyor.
    gross | Iyy, iğrenç!
    awesome | Muhteşemdi!
    dude | Kanka, ne yapıyorsun?
    buddy | Sağ ol ahbap.
    guy | Şu adam kim?
    kid | Şaka mı yapıyorsun?
    deal | Peki. Anlaştık.
    whatever | Neyse, umurumda değil.
    anyway | Neyse, nerede kalmıştım?
    seriously | Cidden mi? Yine mi?
    totally | Kesinlikle haklısın.
    pretty | Aslında gayet iyi.
    actually | Aslında fikrimi değiştirdim.
    basically | Kısacası, meteliğe kurşun atıyoruz.
    pal | Geri çekil, ahbap.
    get out of here | Hadi oradan! Gerçekten mi?
    what's up | Selam, naber?
    bail | Bizi yine ekti.
    broke | Gelemem, hiç param yok.
    busted | Fena yakalandın!
    cops | Biri polisi arasın!
    a big deal | Büyütülecek bir şey değil.
    give up | Şimdi pes etme.
    show up | Gelmedi.
    make up | Bunu sen uydurdun!
    pick up | Seni sekizde alırım.
    run into | Dün annene rastladım.
    look forward to | İple çekiyorum.
    get over | Onu artık unutman lazım.
    blow it | Bu sefer fırsatı kaçırma.
    hit on | Sana mı asılıyor?
    set up | Bu bir tuzaktı!
    take off | Ben artık kaçıyorum.
    work out | Her şey yoluna girecek.
    you know | Durum, işte, biraz karışık.
    I mean | Yani, fena değil.
    for real | Cidden mi? Bu çılgınca.
    I swear | Yemin ederim ben yapmadım.
    never mind | Boş ver, unut gitsin.
    it's up to you | Pizza mı burger mi? Sana kalmış.
    you bet | Tabii ki geliyorum!
    I owe you | Sağ ol, sana bir borcum var.
    Shut up! | Yok artık! İşi aldın mı?
    sketchy | Burası pek güven vermiyor.
    crap | Hay aksi, anahtarlarımı unuttum.
    damn | Of be, kıl payı kurtulduk.
    scared | Korkuyor musun?
    sneak | Yemekten sonra gizlice kaçalım.
    grab | Bir şeyler atıştıralım.
    a bite | Bir şeyler yiyelim mi?
    stuff | Eşyalarını al, gidiyoruz.
    thing is | Mesele şu ki ondan hoşlanıyorum.
    hassle | Çok fazla uğraş.
    nuts | Kafayı mı yedin?
    cool | Tamamdır, yarın görüşürüz.
    sucks | Bu gerçekten berbat.
    make it | Başardık!
    trust me | Güven bana, işe yarayacak.
    I'm on it | Merak etme, hemen hallediyorum.
    you're kidding | Şaka yapıyorsun! Evet mi dedi?
    are you serious? | Ciddi misin? Bu harika.
    no kidding | Yok artık? İşinden mi ayrıldın?
    screw it | Boş ver, pizza söyleyelim.
    what the hell | Burada neler oluyor ya?
    give me a break | Yapma ya, daha yeni geldim.
    cut me some slack | Biraz anlayış göster, daha ilk günüm.
    hang in there | Dayan, daha iyi olacak.
    keep it down | Sesini alçalt, bebek uyuyor.
    spill it | Tamam, anlat hadi. Ne oldu?
    oh my god | Aman tanrım, şuna bak!
    big time | Fena halde batırdım.
    for sure | Kesin orada olacağım.
    sure thing | Tabii, seni sonra ararım.
    no problem | Sorun değil, ne demek.
    you got it | Tamamdır patron.
    got it | Anladım, sağ ol.
    fair enough | Haklısın, senin dediğin gibi yapalım.
    good call | Şemsiye almak iyi fikirdi.
    my pleasure | Teşekkürler! Ne demek, rica ederim.
    no worries | Dert etme, olur öyle.
    all set | Her şey hazır, gidelim.
    I'm good | Biraz daha kahve? Yok, sağ ol.
    beats me | Tom nerede? Hiç bilmiyorum.
    who cares | Ne düşündükleri kimin umurunda?
    so what | Geç kaldıysam ne olmuş yani?
    big deal | Bir maç kazandın. Ne var bunda?
    no big deal | Merak etme, önemli değil.
    good for you | İşi aldın mı? Çok sevindim!
    tell me about it | Bu trafik berbat. Bana mı anlatıyorsun.
    you wish | Ben mi ödeyeceğim? Hayal et sen.
    whatever you say | Peki, sen nasıl istersen.
    I'm all ears | Hadi anlat, dinliyorum.
    my treat | Cüzdanını kaldır, benden.
    it's on me | Bu akşam yemek benden.
    I'm sorry? | Efendim? Anlayamadım.
    come again? | Ne dedin? Ne yaptın?
    sounds good | Sekizde pizza mı? Olur.
    deal with it | Adil değil ama kabullen.
    I get it | Anlıyorum, meşgulsün.
    way to go | Helal olsun şampiyon!
    nice try | İyi denemeydi ama yemezler.
    get real | Gerçekçi ol, buna paramız yetmez.
    I doubt it | Gelir mi? Sanmıyorum.
    that's it | Tamam, bu kadar, gidiyorum.
    here we go | Yine başladık.
    there you go | İşte, her şey düzeldi.
    you never know | Bir bilet al, belli olmaz.
    shoot | Hay aksi, anahtarlarımı unuttum.
    yikes | Eyvah, çok acıtmış gibi.
    oops | Hay aksi, döktüm.
    ouch | Ah! Acıdı.
    phew | Oh be, kıl payı kurtulduk.
    duh | Su ıslak mı? Yok artık, tabii ki.
    sort of | Ondan bir nevi hoşlanıyorum.
    kind of | Biraz yorgunum.
    like | Şey, gerçekten çok tuhaftı.
    well | Şey, bilmiyorum.
    so | Eee, bu akşam ne yapıyoruz?
    okay so | Tamam bak, plan şu.
    right? | Çılgınca, değil mi?
    or something | Bir şeyler içelim falan.
    and stuff | İş falan filan konuştuk.
    I guess | Sanırım haklısın.
    I suppose | Herhalde deneyebiliriz.
    to be honest | Açıkçası hiç beğenmedim.
    no offense | Alınma ama bu kötü bir fikir.
    just saying | Biraz pahalı. Öylesine söylüyorum.
    by the way | Bu arada annen aradı.
    speaking of | Yemek demişken, açlıktan ölüyorum.
    as a matter of fact | Aslına bakarsan ben oradaydım.
    the thing is | Mesele şu ki hiç param yok.
    at the end of the day | Sonuçta karar senin.
    after all | Ne de olsa o senin kardeşin.
    in a way | Bir bakıma haklı.
    more or less | Aşağı yukarı bitti.
    let me think | Hmm, dur bir düşüneyim.
    how should I put it | O, nasıl desem, biraz farklı.
    piece of cake | Sınav çocuk oyuncağıydı.
    out of the blue | Durup dururken beni aradı.
    break the ice | Buzları eritmek için bir şaka yaptı.
    hit the road | Geç oldu, yola koyulalım.
    hit the sack | Bittim, yatmaya gidiyorum.
    call it a day | İşimiz bitti, bugünlük bu kadar.
    on the same page | Aynı şeyi düşündüğümüzden emin olalım.
    under the weather | Bugün biraz keyifsizim.
    once in a blue moon | Kırk yılda bir dışarı çıkıyoruz.
    cost an arm and a leg | O araba servete mal oldu.
    a piece of work | Patronun tam bir baş belası.
    bite the bullet | Dişini sık ve ona söyle.
    get cold feet | Düğünden önce son anda korktu.
    let the cat out of the bag | Kim ağzından kaçırdı?
    the last straw | Bu bardağı taşıran son damlaydı.
    spill the beans | Hadi, anlat artık!
    no hard feelings | Aramız iyi, kırgınlık yok.
    my lips are sealed | Merak etme, ağzım sıkıdır.
    break a leg | Bu akşam bol şans!
    in hot water | Patronuyla arası bozuk, başı dertte.
    pull someone's leg | Rahat ol, seninle dalga geçiyorum.
    keep an eye on | Çantama göz kulak olur musun?
    a long shot | Zayıf ihtimal ama deneyelim.
    by the book | Her şeyi kurallara göre yapıyoruz.
    on thin ice | Dikkat et dostum, ince buz üstündesin.
    the elephant in the room | Herkesin bildiği ama konuşmadığı konuyu konuşalım.
    up in the air | Planlarımız hâlâ belirsiz.
    get the hang of | Zamanla alışırsın.
    in the middle of nowhere | Issız bir yerde arabamız bozuldu.
    out of my mind | Endişeden aklımı kaçıracağım.
    sleep on it | Şimdi karar verme, bir gece düşün.
    it's not rocket science | Hadi ama, o kadar da zor değil.
    a no-brainer | Bedava pizza mı? Düşünmeye gerek yok.
    what goes around comes around | İyi ol. Ne ekersen onu biçersin.
    better late than never | Geldin! Geç olsun, güç olmasın.
    long story short | Uzun lafın kısası, evlendik.
    back to square one | Plan tutmadı, başa döndük.
    the ball is in your court | Ben üstüme düşeni yaptım. Top sende.
    figure it out | Merak etme, bir yolunu buluruz.
    find out | Bunu kimin yaptığını öğrenmem lazım.
    hang up | Sakın telefonu yüzüme kapatma!
    pass out | Partiden sonra sızdı kaldı.
    throw up | Sanırım kusacağım.
    break up | Geçen ay ayrıldılar.
    make out | Arabada öpüşüyorlardı.
    ask out | Sonunda ona çıkma teklif etti.
    show off | Hava atmayı bırak.
    back off | Bulaşma, bu seni ilgilendirmez.
    turn down | Teklifi reddetti.
    look up | İnternetten bakarım.
    look out | Dikkat et! Araba!
    watch out | O adama dikkat et.
    check out | Şu videoya bir bak.
    hang around | Bütün gün öylece takıldık.
    chill out | Sakin ol, büyütecek bir şey yok.
    cheer up | Neşelen, bugün cuma!
    hurry up | Acele et, geç kaldık!
    shut up | Yok artık, olamaz!
    sit down | Otur ve rahatla.
    stick around | Biraz daha kal, eğlence yeni başlıyor.
    run out of | Sütümüz bitti.
    put up with | Buna artık katlanamıyorum.
    come up with | Harika bir fikir buldu.
    catch up | Bir kahve içip hasret giderelim.
    get along | Kız kardeşinle iyi geçinir misin?
    fall for | Buna kandığına inanamıyorum.
    go through | Zor bir dönemden geçiyor.
    let down | Beni hayal kırıklığına uğratma.
    figure on | Yağmuru hesaba katmamıştım.
    drop by | İşten sonra uğrarım.
    swing by | Markete bir uğrayabilir misin?
    end up | Sonunda bütün gece kaldık.
    turn out | Meğer yalan söylüyormuş.
    mess with | Benimle uğraşma.
    kick out | Onu bardan kapı dışarı ettiler.
    knock out | O film beni bayılttı resmen.
    wrap up | Hadi şunu toparlayalım.
    cover for | Yarın beni idare edebilir misin?
    count on | Bana güvenebilirsin.
    take it easy | Rahat ol dostum.
    hold up | Dur bir dakika, ne dedin?
    move on | Artık geride bırakma zamanı.
    get away with | Bunu yanına bırakmam.
    look after | Köpeğime bakabilir misin?
    pull over | Kenara çek, inmem lazım.
    zone out | Pardon, bir an dalmışım.
    sell out | Biletler birkaç dakikada tükendi.
    let's get out of here | Bu parti berbat. Hadi gidelim buradan.
    what's going on? | Selam, neler oluyor?
    how's it going? | Selam dostum, nasıl gidiyor?
    what's the matter? | Sorun ne? Üzgün görünüyorsun.
    what are you up to? | Bu hafta sonu ne yapıyorsun?
    long time no see | Görüşmeyeli çok oldu! Nasılsın?
    see you around | Görüşürüz kanka.
    take care | Görüşürüz, kendine iyi bak!
    catch you later | Koşmam lazım, sonra görüşürüz.
    I gotta go | Kusura bakma, gitmem lazım.
    I'm off | Ben kaçtım, yarın görüşürüz.
    I'm done | Bu işten bıktım.
    I'm starving | Yemek yiyelim, açlıktan ölüyorum.
    I'm beat | Çok yorgunum, yatmaya gidiyorum.
    I'm broke | Gelemem, meteliğe kurşun atıyorum.
    I'm stuffed | Bana tatlı yok, patlayacağım.
    I'm in trouble | Annem öğrenirse başım belada.
    I can't help it | Elimde değil, çikolataya bayılıyorum.
    I can't stand it | Bu gürültüye dayanamıyorum.
    I don't buy it | Hasta olduğunu söylüyor. Yemezler.
    I have no idea | Nerede olduğu hakkında hiçbir fikrim yok.
    I didn't mean it | Özür dilerim, öyle demek istemedim.
    I'll be right back | Burada bekle, hemen dönerim.
    I'm just looking | Yardımcı olabilir miyim? Sadece bakıyorum.
    it's not a big deal | Rahat ol, büyütecek bir şey değil.
    it's not your fault | Ağlama, senin suçun değil.
    it's about time | Geldin! Nihayet.
    it's a deal | Tamam, anlaştık.
    it doesn't matter | Fark etmez, unut gitsin.
    it's no use | Faydası yok, kapı kilitli.
    it's been a while | Vay, epey zaman olmuş.
    that makes sense | Haa, şimdi mantıklı geldi.
    that's the spirit | Tekrar mı deneyeceksin? İşte bu!
    that's not the point | Mesele o değil.
    that was close | Oh be, kıl payı kurtulduk.
    that's what I'm saying | Aynen, ben de onu diyorum.
    you look great | Vay, harika görünüyorsun!
    you made my day | Sağ ol, günümü güzelleştirdin.
    you don't say | Kışın hava soğuk mu? Yok canım.
    you're right | Haklısın, özür dilerim.
    you've got a point | Tamam, haklılık payın var.
    you scared me | Bir daha yapma, ödümü kopardın!
    you're welcome | Teşekkürler! Rica ederim.
    mind your own business | Sen kendi işine bak.
    none of your business | Nerede miydim? Seni ilgilendirmez.
    don't get me wrong | Yanlış anlama, ondan hoşlanıyorum.
    don't mention it | Çok sağ ol! Lafı bile olmaz.
    don't bother | Zahmet etme, kendim yaparım.
    don't push it | Bir gün izin aldın. Zorlama.
    don't worry about it | Hiç dert etme, ben öderim.
    don't even think about it | Aklından bile geçirme.
    let me know | Bir şeye ihtiyacın olursa haber ver.
    let's do this | Pekâlâ, hadi yapalım şunu!
    let it go | Boş ver dostum, takma.
    leave me alone | Beni rahat bırak!
    get lost | Kaybol ufaklık.
    get a life | Bana mesaj atmayı kes. Kendine bir hayat bul.
    get over it | Yıllar önceydi, artık aş bunu.
    give it a shot | Bir dene bence.
    make yourself at home | Gel içeri, evinde gibi ol.
    help yourself | Mutfakta pizza var, kendin al.
    keep in touch | Görüşelim ama, tamam mı?
    keep it up | Harika iş, böyle devam!
    take your time | Acele etme, hiç acelesi yok.
    no rush | Yarın bitirirsin, acelesi yok.
    in a sec | Bir saniyeye oradayım.
    so far so good | Yeni iş nasıl? Şimdilik iyi.
    same here | Yorgunum. Ben de.
    me neither | Ben beğenmedim. Ben de beğenmedim.
    me too | Acıktım. Ben de.
    you too | İyi günler! Sana da.
    good luck | Mülakatında bol şans!
    bless you | Hapşu! Çok yaşa.
    cheers | Şerefe dostum!
    hooked | Bu diziye fena bağlandım.
    pissed | Bana çok sinirli.
    wasted | Dün gece zil zurna sarhoştu.
    hammered | Partide kafayı bulduk.
    loaded | Babası çok zengin.
    lame | O şaka çok yavandı.
    epic | O parti efsaneydi.
    sick | O hareket müthişti!
    legit | Bu site güvenilir mi?
    shady | O adam şüpheli görünüyor.
    clueless | Hiçbir şeyden haberi yok.
    cheesy | O film çok klişeydi.
    bummed | Konseri kaçırdığım için moralim bozuk.
    stoked | Gezi için çok heyecanlıyım!
    jerk | Bu kadar kaba olma.
    loser | Tam bir ezik.
    nerd | Tam bir film meraklısıyım.
    crush | Ondan hoşlanıyorum.
    date | Bu akşam bir randevum var.
    ex | Dün eski sevgilime rastladım.
    roommate | Ev arkadaşım çok dağınık.
    hangover | Berbat bir akşamdan kalmalığım var.
    rip-off | Bunun için yirmi dolar mı? Tam kazık.
    bucks | Elli dolar tutuyor.
    a couple of | Birkaç dakikaya dönerim.
    a bunch of | Yapacak bir sürü işimiz var.
    a little bit | Biraz gerginim.
    respawn | Beş saniye içinde yeniden doğacağım.
    lag | Oyun bu akşam sürekli takılıyor.
    laggy | Sunucu fena kasıyor.
    nerf | En sevdiğim silahı zayıflattılar.
    buff | Şifacı büyük bir güçlendirme aldı.
    grind | Seviye atlamak için bütün gece kastım.
    loot | Çıkmadan önce ganimeti topla.
    cooldown | Ultim bekleme süresinde.
    spawn camping | Doğma noktasında beklemeyi bırak, çok ucuz.
    carry the team | O raundu takımı tek başına sırtladı.
    rage quit | Kaybedince sinirlenip oyunu bıraktı.
    GG | İyi oyundu herkese, sonraki maçta görüşürüz.
    AFK | Pardon, bir dakika başında değildim.
    patch notes | Güncelleme notlarını okudun mu?
    level up | Sonunda seviye atladım!
    boss fight | Bu boss savaşı imkânsız.
    side quest | Şimdilik yan görevleri geçelim.
    checkpoint | Kayıt noktasının hemen önünde öldüm.
    noob | Dert etme, ben de acemiydim.
    tryhard | Rahat ol, bu kadar kasma.
    clutch | Son anda inanılmaz kurtardın!
    teammate | Takım arkadaşlarım oyundan çıktı.
    matchmaking | Bugün eşleşme çok uzun sürüyor.
    ranked | Biraz dereceli atalım mı?
    queue up | Beraber sıraya girelim.
    heal | Biri bana can basabilir mi?
    low HP | Canım az, beni koru!
    on my way | Bekle, geliyorum.
    cover me | Beni koru, giriyorum.
    flank | Yandan dolanmaya çalışıyorlar.
    push | Sol taraftan ilerleyelim.
    fall back | Geri çekilin, çok kalabalıklar!
    save point | Yakınlarda kayıt noktası var mı?
    unlock | Bu kostümü 20. seviyede açıyorsun.
    skin | Yeni bir kostüm aldım.
    servers are down | Oynayamıyorum, sunucular çökmüş.
    sign up | E-postanla kaydol.
    log in | Hesabıma giriş yapamıyorum.
    log out | Çıkış yapmayı unutma.
    settings | Bunu ayarlardan değiştirebilirsin.
    update | Lütfen uygulamayı güncelle.
    download | Dosyayı indirip aç.
    upload | Fotoğrafını buraya yükle.
    terms and conditions | Şartlar ve koşulları kimse okumaz.
    subscribe | Daha fazla video için abone ol.
    unsubscribe | Abonelikten çıkmak için buraya tıkla.
    deadline | Son teslim tarihi cuma.
    attachment | E-postamdaki eke bak.
    feedback | Geri bildirimin için teşekkürler.
    troubleshoot | Bağlantı sorununu çözelim.
    workaround | Bu hata için geçici bir çözüm var.
    issue | Giriş sorununu düzelttik.
    bug | Oyunda bir hata buldum.
    requirement | Sistem gereksinimleri neler?
    by default | Varsayılan olarak kapalı.
    optional | Bu alan isteğe bağlı.
    required | E-posta adresin zorunlu.
    available | Güncelleme şu an mevcut.
    provide | Lütfen telefon numaranı gir.
    ensure | Cihazın şarjlı olduğundan emin ol.
    however | Ucuz. Ancak yavaş.
    therefore | Başarısız oldu, bu yüzden yeniden başlattık.
    regarding | Siparişimle ilgili bir sorum var.
    according to | Belgelere göre ücretsiz.
    instead | Onun yerine uygulamayı kullan.
    in order to | Güncellemeyi bitirmek için yeniden başlat.
    as soon as possible | Lütfen en kısa sürede cevap ver.
    FYI | Bilgin olsun, toplantı üçe alındı.
    ASAP | Buna acilen ihtiyacım var.
    password | Şifremi unuttum.
    reset | Şifreni buradan sıfırla.
    account | Ücretsiz bir hesap oluştur.
    profile | Profil fotoğrafını güncelle.
    notification | Bildirimleri kapat.
    privacy | Gizlilik ayarlarına bak.
    free trial | Ücretsiz denemeni bugün başlat.
    cancel anytime | Aylık, istediğin zaman iptal edebilirsin.
    loading | Sayfa hâlâ yükleniyor.
    error | Sürekli hata alıyorum.
    try again | Bir şeyler ters gitti, tekrar dene.
    screenshot | Bana bir ekran görüntüsü at.
    link | E-postadaki bağlantıya tıkla.
    share | Arkadaşlarınla paylaş.
    search | Google'da ara.
    tab | Çok fazla sekmem açık.
    shortcut | Kopyalamanın kısayolu ne?
    file | Önce dosyayı kaydet.
    folder | Ortak klasöre koy.
    draft | Taslak olarak kaydettim.
    due date | Son tarih ne zaman?
    meeting | Saat onda toplantım var.
    schedule | Bir görüşme ayarlayalım.
    reminder | Bir hatırlatma kurarım.
    follow up | Haftaya dönüş yaparım.
    out of office | Pazartesiye kadar ofiste değilim.
    as mentioned | Belirtildiği gibi ofis kapalı.
    please note | Lütfen yeni adrese dikkat edin.
    in advance | Şimdiden teşekkürler!
    run errands | Birkaç ufak işi halletmem lazım.
    grab groceries | Eve dönerken market alışverişi yaparım.
    running late | Kusura bakma, biraz gecikiyorum.
    heads up | Haberin olsun, yağmur yağıyor.
    take a rain check | Yemeği başka zamana erteleyebilir miyiz?
    appointment | Dişçi randevum var.
    reservation | İki kişilik rezervasyon yaptım.
    refund | Paramı geri alabilir miyim?
    receipt | Fişi sakla.
    check in | Saat ikide otele giriş yapabiliriz.
    checkout | Sepete ekle ve ödemeye geç.
    to go | Bir kahve, paket lütfen.
    for here | Burada mı, paket mi?
    the bill | Hesabı alabilir miyiz lütfen?
    tip | Bahşişi unutma.
    on sale | Bu ayakkabılar indirimde.
    out of stock | Kusura bakmayın, stokta kalmadı.
    rush hour | İş çıkış saatinde metroya binme.
    commute | İşe gidip gelmem bir saat sürüyor.
    day off | Yarın izin alıyorum.
    weekend plans | Hafta sonu için bir planın var mı?
    sleep in | Cumartesi geç kalkacağım.
    stay up | Çok geç yattım.
    work from home | Cumaları evden çalışıyorum.
    pick you up | Seni sekizde alırım.
    drop you off | Seni okula bırakabilirim.
    on the way | Yoldayım, beş dakikaya oradayım.
    no rush at all | Ne zaman istersen cevap ver, hiç acelesi yok.
    what's the plan? | Eee, bu akşam plan ne?
    sounds like a plan | Dokuzda film mi? Anlaştık.
    I'll let you know | Yarın sana haber veririm.
    keep me posted | Sonuçlardan beni haberdar et.
    get back to you | Sana en kısa sürede dönerim.
    hang out later | Sonra takılmak ister misin?
    grab a coffee | Bir ara kahve içelim.
    I'm full | Yeter, teşekkürler. Doydum.
    leftovers | Bu akşam dünden kalanları yiyoruz.
    chores | Ev işlerinden nefret ediyorum.
    laundry | Çamaşır yıkamam lazım.
    do the dishes | Bulaşık sırası sende.
    take out the trash | Çöpü çıkarabilir misin?
    rent | Kira ayın birinde ödeniyor.
    bills | Bütün faturaları ödedim.
    budget | Bütçemiz çok kısıtlı.
    save up | Yeni bir laptop için para biriktiriyorum.
    afford | Ona param yetmez.
    worth it | Pahalı ama değer.
    not worth it | Güven bana, değmez.
    how much is it? | İki kişi için ne kadar?
    """

    /// İngilizce → örnek cümle çevirisi.
    static let exampleTranslations: [String: String] = {
        var map: [String: String] = [:]
        for line in exampleTranslationsText.split(separator: "\n") {
            let parts = line.split(separator: "|", maxSplits: 1).map { $0.trimmingCharacters(in: .whitespaces) }
            guard parts.count == 2, !parts[0].isEmpty, !parts[1].isEmpty else { continue }
            map[parts[0].lowercased()] = parts[1]
        }
        return map
    }()
}
