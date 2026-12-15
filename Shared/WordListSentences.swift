import Foundation

/// Soru türleri için ek içerik: günlük konuşmada kullanılan tam cümleler ve tek kelimeler.
/// Biçim: `ingilizce | türkçe | örnek | örneğin türkçesi`. Cümleler . ? ! ile biter (tür bundan anlaşılır).
extension WordList {
    static let sentencesText = """
    # Cümleler: selamlaşma ve sohbet
    How have you been? | Nasılsın, ne var ne yok? | Hey, long time! How have you been? | Hey, görüşmeyeli uzun zaman oldu! Nasılsın, ne var ne yok?
    What have you been up to? | Bu aralar neler yapıyorsun? | So, what have you been up to lately? | Eee, bu aralar neler yapıyorsun?
    Nice to meet you. | Tanıştığımıza memnun oldum. | Hi, I'm Alex. Nice to meet you. | Selam, ben Alex. Tanıştığımıza memnun oldum.
    It was nice talking to you. | Seninle konuşmak güzeldi. | Anyway, I gotta run. It was nice talking to you. | Neyse, kaçmam lazım. Seninle konuşmak güzeldi.
    Say hi to your mom for me. | Annene benden selam söyle. | See you soon! Say hi to your mom for me. | Görüşürüz! Annene benden selam söyle.
    I'll see you tomorrow. | Yarın görüşürüz. | Okay, I'll see you tomorrow. Don't be late! | Tamam, yarın görüşürüz. Geç kalma!
    Have a good one. | İyi günler, kolay gelsin. | Thanks for your help. Have a good one! | Yardımın için sağ ol. İyi günler!
    How was your day? | Günün nasıl geçti? | Hey, you're home! How was your day? | Hey, eve gelmişsin! Günün nasıl geçti?
    What do you do for a living? | Ne iş yapıyorsun? | So, what do you do for a living? | Peki, ne iş yapıyorsun?
    Where are you from? | Nerelisin? | Your accent is cool. Where are you from? | Aksanın çok hoş. Nerelisin?

    # Cümleler: rica ve yardım
    Can you give me a hand? | Bana bir el atar mısın? | This box is heavy. Can you give me a hand? | Bu kutu ağır. Bana bir el atar mısın?
    Can you do me a favor? | Bana bir iyilik yapar mısın? | Can you do me a favor and feed my cat? | Bana bir iyilik yapıp kedimi besler misin?
    Could you say that again? | Tekrar söyler misin? | Sorry, it's loud here. Could you say that again? | Pardon, burası gürültülü. Tekrar söyler misin?
    Could you speak a little slower? | Biraz daha yavaş konuşur musun? | Sorry, could you speak a little slower? | Pardon, biraz daha yavaş konuşur musun?
    What do you mean? | Ne demek istiyorsun? | What do you mean? I don't get it. | Ne demek istiyorsun? Anlamadım.
    How do you say this in English? | Bunu İngilizce nasıl söylersin? | Wait, how do you say this in English? | Dur, bunu İngilizce nasıl söylersin?
    Do you mind if I sit here? | Buraya oturmamın sakıncası var mı? | Excuse me, do you mind if I sit here? | Afedersiniz, buraya oturmamın sakıncası var mı?
    Can I ask you something? | Sana bir şey sorabilir miyim? | Hey, can I ask you something? It's kind of personal. | Hey, sana bir şey sorabilir miyim? Biraz kişisel.
    Let me know if you need anything. | Bir şeye ihtiyacın olursa haber ver. | I'm right next door. Let me know if you need anything. | Hemen yan kapıdayım. Bir şeye ihtiyacın olursa haber ver.
    I'd really appreciate it. | Çok sevinirim, minnettar olurum. | If you could help me move, I'd really appreciate it. | Taşınmama yardım edersen çok sevinirim.
    Thanks for having me. | Beni ağırladığın için teşekkürler. | Dinner was amazing. Thanks for having me! | Yemek harikaydı. Beni ağırladığın için teşekkürler!
    I can't thank you enough. | Sana ne kadar teşekkür etsem az. | You saved my life. I can't thank you enough. | Hayatımı kurtardın. Sana ne kadar teşekkür etsem az.
    I'll take care of it. | Ben hallederim. | Don't worry about the tickets. I'll take care of it. | Biletleri dert etme. Ben hallederim.

    # Cümleler: duygular ve tepkiler
    I'm so happy for you. | Senin adına çok sevindim. | You got the job? I'm so happy for you! | İşi aldın mı? Senin adına çok sevindim!
    I'm sorry to hear that. | Buna çok üzüldüm. | Your dog is sick? I'm sorry to hear that. | Köpeğin hasta mı? Buna çok üzüldüm.
    I can't believe it. | İnanamıyorum. | We won? I can't believe it! | Kazandık mı? İnanamıyorum!
    I'm not in the mood. | Hiç havamda değilim. | Let's not go out tonight. I'm not in the mood. | Bu akşam dışarı çıkmayalım. Hiç havamda değilim.
    I'm so tired of this. | Bundan bıktım artık. | The printer broke again. I'm so tired of this. | Yazıcı yine bozuldu. Bundan bıktım artık.
    It drives me crazy. | Beni deli ediyor. | He's always late. It drives me crazy. | Hep geç kalıyor. Beni deli ediyor.
    I'm proud of you. | Seninle gurur duyuyorum. | You finished the marathon? I'm proud of you! | Maratonu bitirdin mi? Seninle gurur duyuyorum!
    That's so sweet of you. | Ne kadar naziksin. | You brought me soup? That's so sweet of you. | Bana çorba mı getirdin? Ne kadar naziksin.
    I didn't see that coming. | Bunu hiç beklemiyordum. | They broke up? Wow, I didn't see that coming. | Ayrıldılar mı? Vay, bunu hiç beklemiyordum.
    You're making me nervous. | Beni geriyorsun. | Stop staring at me. You're making me nervous. | Bana bakıp durma. Beni geriyorsun.
    I feel much better now. | Şimdi çok daha iyiyim. | Thanks for the tea. I feel much better now. | Çay için sağ ol. Şimdi çok daha iyiyim.
    I'm kind of busy right now. | Şu an biraz meşgulüm. | Can I call you back? I'm kind of busy right now. | Seni sonra arayabilir miyim? Şu an biraz meşgulüm.
    I miss you. | Seni özledim. | It's been months. I miss you so much. | Aylar oldu. Seni çok özledim.
    I'm worried about you. | Senin için endişeleniyorum. | You haven't eaten all day. I'm worried about you. | Bütün gün bir şey yemedin. Senin için endişeleniyorum.
    I'm really sorry. | Gerçekten çok özür dilerim. | I'm really sorry, I forgot your birthday. | Gerçekten çok özür dilerim, doğum gününü unuttum.
    It's not that bad. | O kadar da kötü değil. | Relax, it's not that bad. We can fix it. | Rahatla, o kadar da kötü değil. Düzeltebiliriz.
    It's getting late. | Geç oluyor. | It's getting late. We should head home. | Geç oluyor. Eve gitsek iyi olur.
    I was just kidding. | Sadece şaka yapıyordum. | Relax, I was just kidding! | Rahatla, sadece şaka yapıyordum!
    You can't be serious. | Ciddi olamazsın. | You spent all your money? You can't be serious. | Bütün paranı mı harcadın? Ciddi olamazsın.

    # Cümleler: planlar
    Are you free tonight? | Bu akşam boş musun? | Are you free tonight? Let's grab dinner. | Bu akşam boş musun? Hadi bir şeyler yiyelim.
    What time works for you? | Sana hangi saat uyar? | Let's meet tomorrow. What time works for you? | Yarın buluşalım. Sana hangi saat uyar?
    Let's meet at the usual place. | Her zamanki yerde buluşalım. | Let's meet at the usual place at seven. | Saat yedide her zamanki yerde buluşalım.
    I'll be there in ten minutes. | On dakikaya oradayım. | Traffic is bad, but I'll be there in ten minutes. | Trafik kötü ama on dakikaya oradayım.
    Something came up. | Bir işim çıktı. | Sorry, I can't come tonight. Something came up. | Kusura bakma, bu akşam gelemiyorum. Bir işim çıktı.
    Can we do it another time? | Başka zaman yapsak olur mu? | I'm exhausted. Can we do it another time? | Çok yorgunum. Başka zaman yapsak olur mu?
    Count me in. | Ben de varım, beni de say. | A road trip? Count me in! | Yolculuk mu? Ben de varım!
    I can't make it. | Gelemeyeceğim, yetişemeyeceğim. | Sorry, I can't make it to the party. | Kusura bakma, partiye gelemeyeceğim.
    What should we do this weekend? | Bu hafta sonu ne yapalım? | What should we do this weekend? Movies? | Bu hafta sonu ne yapalım? Sinema?
    Let's play it by ear. | Duruma göre bakarız. | I don't know the plan yet. Let's play it by ear. | Planı henüz bilmiyorum. Duruma göre bakarız.
    Are we still on for tomorrow? | Yarınki plan hâlâ geçerli mi? | Hey, are we still on for tomorrow? | Hey, yarınki plan hâlâ geçerli mi?
    Text me when you get home. | Eve varınca mesaj at. | Be careful. Text me when you get home. | Dikkatli ol. Eve varınca mesaj at.
    Don't wait up for me. | Beni beklemeden yat. | I'll be home late. Don't wait up for me. | Eve geç geleceğim. Beni beklemeden yat.

    # Cümleler: kafe, restoran, alışveriş
    Can I get the check, please? | Hesabı alabilir miyim? | Excuse me, can I get the check, please? | Afedersiniz, hesabı alabilir miyim?
    I'll have the same. | Ben de aynısından alayım. | That looks good. I'll have the same. | O güzel görünüyor. Ben de aynısından alayım.
    Can I get a coffee to go? | Paket bir kahve alabilir miyim? | Hi, can I get a large coffee to go? | Merhaba, büyük boy paket bir kahve alabilir miyim?
    Is this seat taken? | Bu koltuk dolu mu? | Excuse me, is this seat taken? | Afedersiniz, bu koltuk dolu mu?
    Do you take credit cards? | Kredi kartı geçiyor mu? | Do you take credit cards, or is it cash only? | Kredi kartı geçiyor mu, yoksa sadece nakit mi?
    Keep the change. | Üstü kalsın. | Here's twenty. Keep the change. | Buyurun yirmi. Üstü kalsın.
    I'm allergic to nuts. | Kuruyemişe alerjim var. | Does this have peanuts? I'm allergic to nuts. | Bunda yer fıstığı var mı? Kuruyemişe alerjim var.
    Can I try this on? | Bunu deneyebilir miyim? | I like this jacket. Can I try this on? | Bu ceketi beğendim. Deneyebilir miyim?
    Do you have this in a smaller size? | Bunun küçük bedeni var mı? | It's too big. Do you have this in a smaller size? | Çok büyük. Bunun küçük bedeni var mı?
    It's too expensive for me. | Benim için çok pahalı. | I love it, but it's too expensive for me. | Bayıldım ama benim için çok pahalı.
    Where's the restroom? | Tuvalet nerede? | Excuse me, where's the restroom? | Afedersiniz, tuvalet nerede?
    Can we get a table for two? | İki kişilik bir masa alabilir miyiz? | Hi, can we get a table for two? | Merhaba, iki kişilik bir masa alabilir miyiz?
    What do you recommend? | Ne önerirsiniz? | It's my first time here. What do you recommend? | Buraya ilk gelişim. Ne önerirsiniz?
    This isn't what I ordered. | Bu benim sipariş ettiğim şey değil. | Sorry, this isn't what I ordered. | Pardon, bu benim sipariş ettiğim şey değil.

    # Cümleler: ev ve günlük hayat
    I'm gonna take a shower. | Duş alacağım. | I'm gonna take a quick shower. | Hızlıca bir duş alacağım.
    Did you lock the door? | Kapıyı kilitledin mi? | Wait, did you lock the door? | Dur, kapıyı kilitledin mi?
    We're out of milk. | Süt bitmiş. | We're out of milk. Can you grab some? | Süt bitmiş. Biraz alabilir misin?
    What's for dinner? | Akşam yemeğinde ne var? | I'm starving. What's for dinner? | Açlıktan ölüyorum. Akşam yemeğinde ne var?
    Can you turn it down? | Sesini kısar mısın? | The TV is too loud. Can you turn it down? | Televizyon çok yüksek. Sesini kısar mısın?
    I overslept. | Uyuyakaldım. | Sorry I'm late, I overslept. | Geç kaldığım için kusura bakma, uyuyakaldım.
    My phone is dying. | Telefonumun şarjı bitiyor. | Can I borrow your charger? My phone is dying. | Şarj aletini ödünç alabilir miyim? Telefonumun şarjı bitiyor.
    I can't find my keys. | Anahtarlarımı bulamıyorum. | Have you seen them? I can't find my keys. | Gördün mü? Anahtarlarımı bulamıyorum.
    It's your turn. | Sıra sende. | I did the dishes yesterday. It's your turn. | Dün bulaşıkları ben yıkadım. Sıra sende.
    Who's gonna clean this up? | Bunu kim temizleyecek? | Great party, but who's gonna clean this up? | Parti harikaydı ama bunu kim temizleyecek?
    I need some fresh air. | Biraz temiz havaya ihtiyacım var. | It's so stuffy in here. I need some fresh air. | İçerisi çok havasız. Biraz temiz havaya ihtiyacım var.
    I'm going to bed. | Ben yatıyorum. | Good night, I'm going to bed. | İyi geceler, ben yatıyorum.
    Did you sleep well? | İyi uyudun mu? | Morning! Did you sleep well? | Günaydın! İyi uyudun mu?

    # Cümleler: iş ve okul
    I'll get back to you on that. | Bu konuda sana dönerim. | Good question. I'll get back to you on that. | Güzel soru. Bu konuda sana dönerim.
    Can we reschedule? | Başka bir zamana alabilir miyiz? | Something came up. Can we reschedule? | Bir işim çıktı. Başka bir zamana alabilir miyiz?
    Let's take a short break. | Kısa bir mola verelim. | We've been at it for hours. Let's take a short break. | Saatlerdir uğraşıyoruz. Kısa bir mola verelim.
    I'm running a bit late. | Biraz gecikiyorum. | Start without me, I'm running a bit late. | Bensiz başlayın, biraz gecikiyorum.
    Can you send me the file? | Dosyayı bana gönderebilir misin? | Can you send me the file before the meeting? | Toplantıdan önce dosyayı bana gönderebilir misin?
    I'm working on it. | Üzerinde çalışıyorum. | The report? Don't worry, I'm working on it. | Rapor mu? Merak etme, üzerinde çalışıyorum.
    Does that make sense? | Anlaşılır mı? | So that's the plan. Does that make sense? | Plan bu. Anlaşılır mı?
    Let's get started. | Hadi başlayalım. | Everyone's here, so let's get started. | Herkes burada, hadi başlayalım.
    I didn't get your email. | E-postanı almadım. | Did you send it? I didn't get your email. | Gönderdin mi? E-postanı almadım.
    Sorry, I was on mute. | Pardon, mikrofonum kapalıydı. | Sorry, I was on mute. Can you hear me now? | Pardon, mikrofonum kapalıydı. Şimdi duyuyor musun?
    You're breaking up. | Sesin kesik kesik geliyor. | Hello? You're breaking up. Can you call me back? | Alo? Sesin kesik kesik geliyor. Beni geri arar mısın?
    Can you hear me? | Sesimi duyabiliyor musun? | Hello? Can you hear me? | Alo? Sesimi duyabiliyor musun?
    I have a lot on my plate. | İşim başımdan aşkın. | I can't help this week. I have a lot on my plate. | Bu hafta yardım edemem. İşim başımdan aşkın.

    # Cümleler: fikir ve sohbet
    What do you think? | Sen ne düşünüyorsun? | Pizza or sushi? What do you think? | Pizza mı suşi mi? Sen ne düşünüyorsun?
    I couldn't agree more. | Sonuna kadar katılıyorum. | You're right. I couldn't agree more. | Haklısın. Sonuna kadar katılıyorum.
    I'm not so sure about that. | Ondan pek emin değilim. | It'll be easy? I'm not so sure about that. | Kolay mı olacak? Ondan pek emin değilim.
    I see what you mean. | Ne demek istediğini anlıyorum. | I see what you mean, but I still disagree. | Ne demek istediğini anlıyorum ama yine de katılmıyorum.
    That's a good point. | Güzel bir noktaya değindin. | Hmm, that's a good point. I didn't think of that. | Hmm, güzel bir noktaya değindin. Bunu düşünmemiştim.
    It depends. | Duruma bağlı. | Will I go? It depends on the weather. | Gidecek miyim? Havaya bağlı.
    I changed my mind. | Fikrimi değiştirdim. | Actually, I changed my mind. Let's stay home. | Aslında fikrimi değiştirdim. Evde kalalım.
    Let me think about it. | Bir düşüneyim. | Sounds interesting. Let me think about it. | Kulağa ilginç geliyor. Bir düşüneyim.
    I'm not sure yet. | Henüz emin değilim. | Am I coming? I'm not sure yet. | Geliyor muyum? Henüz emin değilim.
    Why didn't you tell me? | Neden bana söylemedin? | You quit your job? Why didn't you tell me? | İşi mi bıraktın? Neden bana söylemedin?
    What happened? | Ne oldu? | You look upset. What happened? | Üzgün görünüyorsun. Ne oldu?
    Are you okay? | İyi misin? | You fell pretty hard. Are you okay? | Fena düştün. İyi misin?
    Is everything all right? | Her şey yolunda mı? | You've been quiet all day. Is everything all right? | Bütün gün sessizdin. Her şey yolunda mı?
    I'll think of something. | Bir yolunu bulurum. | Don't worry, I'll think of something. | Merak etme, bir yolunu bulurum.
    You'll get used to it. | Alışırsın. | The first week is hard, but you'll get used to it. | İlk hafta zor ama alışırsın.
    It's easier said than done. | Söylemesi kolay. | Just relax? It's easier said than done. | Rahatla mı? Söylemesi kolay.
    What's wrong with you? | Senin derdin ne? | Why are you yelling? What's wrong with you? | Neden bağırıyorsun? Senin derdin ne?
    Mind if I join you? | Size katılabilir miyim? | That looks fun. Mind if I join you? | Eğlenceli görünüyor. Size katılabilir miyim?
    Take it or leave it. | İster al ister alma. | Fifty bucks, final offer. Take it or leave it. | Elli dolar, son teklif. İster al ister alma.
    I'll keep that in mind. | Bunu aklımda tutarım. | Thanks for the tip. I'll keep that in mind. | Tavsiye için sağ ol. Aklımda tutarım.

    # Cümleler: oyun ve internet
    Can you send me the link? | Linki bana atar mısın? | That video sounds funny. Can you send me the link? | O video komik görünüyor. Linki bana atar mısın?
    My internet is so slow today. | İnternetim bugün çok yavaş. | Sorry for the lag, my internet is so slow today. | Gecikme için kusura bakma, internetim bugün çok yavaş.
    Did you see my message? | Mesajımı gördün mü? | Hey, did you see my message? | Hey, mesajımı gördün mü?
    Wanna play a round? | Bir el oynamak ister misin? | I'm bored. Wanna play a round? | Canım sıkıldı. Bir el oynamak ister misin?
    Wait for me, I'm reloading. | Bekle, şarjör değiştiriyorum. | Don't push yet! Wait for me, I'm reloading. | Daha ilerleme! Bekle, şarjör değiştiriyorum.
    We almost had them. | Az kalsın yeniyorduk. | Ugh, so close! We almost had them. | Of, çok yakındı! Az kalsın yeniyorduk.
    One more game, then I'm done. | Bir oyun daha, sonra bırakıyorum. | Okay, one more game, then I'm done. | Tamam, bir oyun daha, sonra bırakıyorum.
    Turn on your mic. | Mikrofonunu aç. | We can't hear you. Turn on your mic. | Seni duyamıyoruz. Mikrofonunu aç.
    Can you share your screen? | Ekranını paylaşabilir misin? | I can't see it. Can you share your screen? | Göremiyorum. Ekranını paylaşabilir misin?
    Did you try restarting it? | Yeniden başlatmayı denedin mi? | It froze again? Did you try restarting it? | Yine mi dondu? Yeniden başlatmayı denedin mi?

    # Kelimeler: günlük konuşma
    literally | resmen, kelimenin tam anlamıyla | I literally just got here. | Resmen daha yeni geldim.
    honestly | açıkçası | Honestly, I don't care. | Açıkçası umurumda değil.
    definitely | kesinlikle | I'm definitely coming tonight. | Bu akşam kesinlikle geliyorum.
    probably | muhtemelen | It'll probably rain later. | Sonra muhtemelen yağmur yağar.
    obviously | belli ki, tabii ki | Obviously, she's mad at me. | Belli ki bana kızgın.
    apparently | anlaşılan, söylenene göre | Apparently, the store is closed today. | Anlaşılan dükkân bugün kapalı.
    eventually | eninde sonunda | You'll get it eventually. | Eninde sonunda anlarsın.
    kinda | biraz, bir nevi | I'm kinda tired. | Biraz yorgunum.
    super | çok, aşırı | It's super easy. | Çok kolay.
    gimme | ver bana (give me) | Gimme a second. | Bana bir saniye ver.
    lemme | izin ver (let me) | Lemme see that. | Şuna bir bakayım.
    y'all | hepiniz | Are y'all coming tonight? | Bu akşam hepiniz geliyor musunuz?
    bro | kanka | Bro, you have to see this. | Kanka, bunu görmen lazım.
    bestie | en yakın arkadaş | Me and my bestie went shopping. | En yakın arkadaşımla alışverişe gittik.
    exhausted | bitkin, çok yorgun | I'm exhausted after that hike. | O yürüyüşten sonra bitkinim.
    starving | açlıktan ölmek üzere | Let's eat, I'm starving. | Hadi yiyelim, açlıktan ölüyorum.
    upset | üzgün, kırgın | Are you upset with me? | Bana kırgın mısın?
    confused | kafası karışık | I'm a little confused. | Kafam biraz karıştı.
    embarrassed | mahcup, utanmış | I was so embarrassed. | Çok utandım.
    relieved | rahatlamış | I'm so relieved it's over. | Bittiğine çok rahatladım.
    jealous | kıskanç | Are you jealous? | Kıskandın mı?
    nervous | gergin | I'm nervous about the interview. | Mülakat için gerginim.
    excited | heyecanlı | I'm so excited for the trip! | Gezi için çok heyecanlıyım!
    bored | canı sıkılmış | I'm bored. Let's do something. | Canım sıkıldı. Bir şey yapalım.
    annoying | sinir bozucu | That noise is so annoying. | O ses çok sinir bozucu.
    hilarious | çok komik | That movie was hilarious. | O film çok komikti.
    ridiculous | saçma | This price is ridiculous. | Bu fiyat saçma.
    gorgeous | çok güzel, muhteşem | The view is gorgeous. | Manzara muhteşem.
    cozy | sıcacık, rahat | This café is so cozy. | Bu kafe çok sıcacık.
    fancy | şık, lüks | We went to a fancy restaurant. | Lüks bir restorana gittik.
    messy | dağınık | Sorry, my room is messy. | Kusura bakma, odam dağınık.
    picky | seçici, titiz | My son is a picky eater. | Oğlum yemek konusunda çok seçici.
    nosy | meraklı, burnunu sokan | Don't be so nosy. | Bu kadar meraklı olma.
    clumsy | sakar | I'm so clumsy, I dropped it again. | Çok sakarım, yine düşürdüm.
    grumpy | huysuz | He's always grumpy in the morning. | Sabahları hep huysuzdur.
    moody | aksi, dengesiz | She's been moody all week. | Bütün hafta aksiydi.
    tipsy | çakırkeyif | I'm a little tipsy. | Biraz çakırkeyifim.
    pricey | pahalıca | That place is a bit pricey. | Orası biraz pahalı.
    handy | kullanışlı | This app is really handy. | Bu uygulama gerçekten kullanışlı.
    random | alakasız, rastgele | That was so random. | Bu çok alakasızdı.
    cringe | utanç verici | That video was so cringe. | O video çok utanç vericiydi.
    vibe | hava, atmosfer | I love the vibe here. | Buranın havasına bayılıyorum.
    sus | şüpheli (argo) | That guy is acting kinda sus. | O adam biraz şüpheli davranıyor.
    lowkey | içten içe, biraz | I lowkey want to stay home. | İçten içe evde kalmak istiyorum.
    salty | bozulmuş, alınmış | He's still salty about losing. | Kaybettiği için hâlâ bozuk.
    ghost | birden yazmayı kesmek | She ghosted me after our date. | Buluşmamızdan sonra bana yazmayı kesti.
    binge | bir oturuşta izlemek | I binged the whole series. | Bütün diziyi bir oturuşta izledim.
    spoiler | sürprizi bozan bilgi | No spoilers, I haven't seen it yet! | Spoiler verme, daha izlemedim!
    overrated | abartılmış | Honestly, that movie is overrated. | Açıkçası o film abartılıyor.
    underrated | hak ettiği değeri görmeyen | This song is so underrated. | Bu şarkı hak ettiği değeri görmüyor.
    obsessed | kafayı takmış, bayılan | I'm obsessed with this show. | Bu diziye kafayı taktım.
    hype | heyecan, abartılı ilgi | Is it worth the hype? | Bu kadar heyecana değer mi?
    flex | hava atmak | He's just flexing his new car. | Yeni arabasıyla hava atıyor.
    hangry | açlıktan sinirli | Feed me before I get hangry. | Açlıktan sinirlenmeden beni doyur.
    overthink | fazla kafaya takmak | Don't overthink it. | Fazla kafaya takma.
    procrastinate | işi ertelemek | Stop procrastinating and start. | Ertelemeyi bırak da başla.
    nap | şekerleme, kısa uyku | I need a quick nap. | Kısa bir şekerleme yapmam lazım.
    snack | atıştırmalık | Want a snack? | Atıştırmalık ister misin?
    takeout | paket yemek | Let's just get takeout tonight. | Bu akşam paket yemek söyleyelim.
    charger | şarj aleti | Can I borrow your charger? | Şarj aletini ödünç alabilir miyim?
    selfie | özçekim | Let's take a selfie! | Hadi bir selfie çekelim!
    deal-breaker | kabul edilemez şey | Smoking is a deal-breaker for me. | Sigara içmek benim için kabul edilemez.
    """
}
