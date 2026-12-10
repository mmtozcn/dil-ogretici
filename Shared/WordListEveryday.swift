import Foundation

/// Varsayılan listenin günlük kullanım ekleri: oyun, internet / belge / teknoloji ve günlük hayat.
/// Biçim: `ingilizce | türkçe | örnek cümle`
extension WordList {
    static let everydayText = """
    # Oyun
    respawn | yeniden doğmak (oyunda) | I'll respawn in five seconds.
    lag | gecikme, takılma | The game keeps lagging tonight.
    laggy | kasan, gecikmeli | The server is so laggy.
    nerf | zayıflatmak (oyunda) | They nerfed my favorite weapon.
    buff | güçlendirmek (oyunda) | The healer got a huge buff.
    grind | kasmak, durmadan tekrar etmek | I grinded all night to level up.
    loot | ganimet, düşen eşya | Grab the loot before you leave.
    cooldown | bekleme süresi | My ultimate is on cooldown.
    spawn camping | doğma noktasında beklemek | Stop spawn camping, it's lame.
    carry the team | takımı sırtlamak | She carried the team that round.
    rage quit | sinirlenip oyunu bırakmak | He lost and rage quit.
    GG | iyi oyundu | GG everyone, see you next match.
    AFK | klavye başında değil | Sorry, I was AFK for a minute.
    patch notes | güncelleme notları | Did you read the patch notes?
    level up | seviye atlamak | I finally leveled up!
    boss fight | boss savaşı | This boss fight is impossible.
    side quest | yan görev | Let's skip the side quests for now.
    checkpoint | kayıt noktası | I died right before the checkpoint.
    noob | acemi | Don't worry, I was a noob too.
    tryhard | aşırı kasan oyuncu | Chill, don't be such a tryhard.
    clutch | son anda kurtarmak | That was an insane clutch!
    teammate | takım arkadaşı | My teammates left the game.
    matchmaking | eşleştirme | Matchmaking takes forever today.
    ranked | dereceli (maç) | Wanna play some ranked?
    queue up | sıraya girmek, maç aramak | Let's queue up together.
    heal | iyileştirmek, can basmak | Can someone heal me?
    low HP | canı az | I'm low HP, cover me!
    on my way | geliyorum, yoldayım | Hold on, I'm on my way.
    cover me | beni koru | Cover me, I'm going in.
    flank | yandan dolanmak | They're trying to flank us.
    push | ilerlemek, saldırmak | Let's push the left side.
    fall back | geri çekilmek | Fall back, there are too many!
    save point | kayıt noktası | Is there a save point nearby?
    unlock | kilidini açmak | You unlock this skin at level 20.
    skin | kostüm, görünüm | I bought a new skin.
    servers are down | sunucular çöktü | Can't play, the servers are down.
    # İnternet, belge ve teknoloji
    sign up | kaydolmak | Sign up with your email.
    log in | giriş yapmak | I can't log in to my account.
    log out | çıkış yapmak | Don't forget to log out.
    settings | ayarlar | You can change it in the settings.
    update | güncelleme / güncellemek | Please update the app.
    download | indirmek | Download the file and open it.
    upload | yüklemek | Upload your photo here.
    terms and conditions | şartlar ve koşullar | Nobody reads the terms and conditions.
    subscribe | abone olmak | Subscribe for more videos.
    unsubscribe | abonelikten çıkmak | Click here to unsubscribe.
    deadline | son teslim tarihi | The deadline is Friday.
    attachment | ek dosya | Check the attachment in my email.
    feedback | geri bildirim | Thanks for your feedback.
    troubleshoot | sorunu gidermek | Let's troubleshoot the connection.
    workaround | geçici çözüm | There's a workaround for this bug.
    issue | sorun, mesele | We fixed the login issue.
    bug | hata (yazılım) | I found a bug in the game.
    requirement | gereksinim | What are the system requirements?
    by default | varsayılan olarak | It's turned off by default.
    optional | isteğe bağlı | This field is optional.
    required | zorunlu | Your email is required.
    available | mevcut, müsait | The update is available now.
    provide | sağlamak | Please provide your phone number.
    ensure | emin olmak, sağlamak | Ensure the device is charged.
    however | ancak, fakat | It's cheap. However, it's slow.
    therefore | bu yüzden | It failed, therefore we restarted.
    regarding | hakkında, ile ilgili | I have a question regarding my order.
    according to | -e göre | According to the docs, it's free.
    instead | onun yerine | Use the app instead.
    in order to | -mek için | Restart in order to finish the update.
    as soon as possible | en kısa sürede | Please reply as soon as possible.
    FYI | bilgin olsun | FYI, the meeting moved to 3.
    ASAP | en kısa sürede | I need it ASAP.
    password | şifre | I forgot my password.
    reset | sıfırlamak | Reset your password here.
    account | hesap | Create a free account.
    profile | profil | Update your profile picture.
    notification | bildirim | Turn off notifications.
    privacy | gizlilik | Check your privacy settings.
    free trial | ücretsiz deneme | Start your free trial today.
    cancel anytime | istediğin zaman iptal et | It's monthly, cancel anytime.
    loading | yükleniyor | The page is still loading.
    error | hata | I keep getting an error.
    try again | tekrar dene | Something went wrong, try again.
    screenshot | ekran görüntüsü | Send me a screenshot.
    link | bağlantı | Click the link in the email.
    share | paylaşmak | Share it with your friends.
    search | aramak | Search for it on Google.
    tab | sekme | I have too many tabs open.
    shortcut | kısayol | What's the shortcut for copy?
    file | dosya | Save the file first.
    folder | klasör | Put it in the shared folder.
    draft | taslak | I saved it as a draft.
    due date | son tarih | What's the due date?
    meeting | toplantı | I have a meeting at ten.
    schedule | program, planlamak | Let's schedule a call.
    reminder | hatırlatma | I'll set a reminder.
    follow up | takip etmek, dönüş yapmak | I'll follow up next week.
    out of office | ofis dışında | I'm out of office until Monday.
    as mentioned | belirtildiği gibi | As mentioned, the office is closed.
    please note | lütfen dikkat edin | Please note the new address.
    in advance | şimdiden, önceden | Thanks in advance!
    # Günlük hayat
    run errands | ufak işleri halletmek | I need to run some errands.
    grab groceries | market alışverişi yapmak | I'll grab groceries on the way home.
    running late | gecikiyorum | Sorry, I'm running late.
    heads up | önceden haber, uyarı | Just a heads up, it's raining.
    take a rain check | başka zamana ertelemek | Can I take a rain check on dinner?
    appointment | randevu | I have a dentist appointment.
    reservation | rezervasyon | I made a reservation for two.
    refund | para iadesi | Can I get a refund?
    receipt | fiş, makbuz | Keep the receipt.
    check in | giriş yapmak (otel vb.) | We can check in at 2 pm.
    checkout | ödeme adımı, kasa | Add it to your cart and go to checkout.
    to go | paket (götürmek için) | One coffee to go, please.
    for here | burada (yemek için) | For here or to go?
    the bill | hesap | Can we get the bill, please?
    tip | bahşiş | Don't forget the tip.
    on sale | indirimde | These shoes are on sale.
    out of stock | stokta yok | Sorry, it's out of stock.
    rush hour | iş çıkış saati, trafik | Avoid the subway at rush hour.
    commute | işe gidip gelmek | My commute takes an hour.
    day off | izin günü | I'm taking a day off tomorrow.
    weekend plans | hafta sonu planları | Any weekend plans?
    sleep in | geç kalkmak | I'm gonna sleep in on Saturday.
    stay up | geç yatmak | I stayed up too late.
    work from home | evden çalışmak | I work from home on Fridays.
    pick you up | seni almak (arabayla) | I'll pick you up at eight.
    drop you off | seni bırakmak | I can drop you off at school.
    on the way | yolda | I'm on the way, five minutes.
    no rush at all | hiç acelesi yok | Reply whenever, no rush at all.
    what's the plan? | plan ne? | So, what's the plan for tonight?
    sounds like a plan | anlaştık, iyi plan | Movie at nine? Sounds like a plan.
    I'll let you know | sana haber veririm | I'll let you know tomorrow.
    keep me posted | beni haberdar et | Keep me posted on the results.
    get back to you | sana dönüş yapmak | I'll get back to you soon.
    hang out later | sonra takılmak | Wanna hang out later?
    grab a coffee | kahve içmek | Let's grab a coffee sometime.
    I'm full | doydum | No more, thanks. I'm full.
    leftovers | artık yemek | We're having leftovers tonight.
    chores | ev işleri | I hate doing chores.
    laundry | çamaşır | I have to do the laundry.
    do the dishes | bulaşık yıkamak | It's your turn to do the dishes.
    take out the trash | çöpü çıkarmak | Can you take out the trash?
    rent | kira | The rent is due on the first.
    bills | faturalar | I paid all the bills.
    budget | bütçe | We're on a tight budget.
    save up | para biriktirmek | I'm saving up for a new laptop.
    afford | (parası) yetmek | I can't afford that.
    worth it | değer | It's expensive, but worth it.
    not worth it | değmez | Trust me, it's not worth it.
    how much is it? | ne kadar? | How much is it for two?
    """
}
