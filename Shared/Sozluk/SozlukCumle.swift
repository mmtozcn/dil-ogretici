import Foundation

/// Sözlük 9: günlük hayatta hazır kullanılan tam cümleler. Hepsi . ? ! ile biter (tür bundan anlaşılır).
/// Biçim: `ingilizce | türkçe | örnek | örneğin türkçesi`. Kaynak ve kurallar: WordList.swift.
extension WordList {
    static let sentencesText = """
    # Cümleler: selamlaşma ve sohbet
    How have you been? | Nasılsın, ne var ne yok? | Hey, long time! How have you been? | Hey, uzun zaman oldu! Nasılsın, ne var ne yok?
    What have you been up to? | Bu aralar neler yapıyorsun? | So, what have you been up to lately? | Eee, bu aralar neler yapıyorsun?
    Nice to meet you. | Tanıştığımıza memnun oldum. | Hi, I'm Alex. Nice to meet you. | Selam, ben Alex. Tanıştığımıza memnun oldum.
    It was nice talking to you. | Seninle konuşmak güzeldi. | I gotta go. It was nice talking to you. | Gitmem lazım. Seninle konuşmak güzeldi.
    How was your day? | Günün nasıl geçti? | Hey, you're home! How was your day? | Hey, gelmişsin! Günün nasıl geçti?
    How was your weekend? | Hafta sonun nasıl geçti? | Morning! How was your weekend? | Günaydın! Hafta sonun nasıl geçti?
    What do you do for a living? | Ne iş yapıyorsun? | So, what do you do for a living? | Peki, ne iş yapıyorsun?
    Where are you from? | Nerelisin? | Your accent is cool. Where are you from? | Aksanın hoş. Nerelisin?
    How's it going? | Nasıl gidiyor? | Hey man, how's it going? | Selam dostum, nasıl gidiyor?
    Not bad, thanks. | Fena değil, sağ ol. | How are you? Not bad, thanks. | Nasılsın? Fena değil, sağ ol.
    I'm doing great. | Çok iyiyim. | Thanks for asking, I'm doing great. | Sorduğun için sağ ol, çok iyiyim.
    Have a nice day. | İyi günler. | Thanks for your help. Have a nice day! | Yardımınız için teşekkürler. İyi günler!
    Have a good weekend. | İyi hafta sonları. | See you Monday. Have a good weekend! | Pazartesi görüşürüz. İyi hafta sonları!
    See you tomorrow. | Yarın görüşürüz. | Okay, see you tomorrow. Don't be late! | Tamam, yarın görüşürüz. Geç kalma!
    Say hi to your family. | Ailene selam söyle. | Bye! Say hi to your family. | Hoşça kal! Ailene selam söyle.
    Welcome back! | Tekrar hoş geldin! | Welcome back! How was the trip? | Tekrar hoş geldin! Gezi nasıldı?
    Make yourself at home. | Kendi evin gibi rahat ol. | Come in! Make yourself at home. | Gel! Kendi evin gibi rahat ol.
    It's been a long time. | Uzun zaman oldu. | Wow, it's been a long time! | Vay, uzun zaman oldu!
    What's new? | Ne var ne yok? | Hey! What's new with you? | Selam! Sende ne var ne yok?
    I have to go. | Gitmem lazım. | Sorry, I have to go. My bus is here. | Kusura bakma, gitmem lazım. Otobüsüm geldi.

    # Cümleler: rica, yardım ve teşekkür
    Can you give me a hand? | Bana bir el atar mısın? | This box is heavy. Can you give me a hand? | Bu kutu ağır. Bana bir el atar mısın?
    Can you do me a favor? | Bana bir iyilik yapar mısın? | Can you do me a favor and feed my cat? | Bana bir iyilik yapıp kedimi besler misin?
    Could you say that again? | Tekrar söyler misin? | Sorry, it's loud here. Could you say that again? | Pardon, burası gürültülü. Tekrar söyler misin?
    Could you speak more slowly? | Daha yavaş konuşur musun? | Sorry, could you speak more slowly? | Pardon, daha yavaş konuşur musun?
    What does this word mean? | Bu kelime ne demek? | Sorry, what does this word mean? | Pardon, bu kelime ne demek?
    How do you say this in English? | Bunu İngilizce nasıl söylersin? | Wait, how do you say this in English? | Dur, bunu İngilizce nasıl söylersin?
    Do you mind if I sit here? | Buraya oturmamın sakıncası var mı? | Excuse me, do you mind if I sit here? | Afedersiniz, buraya oturmamın sakıncası var mı?
    Can I ask you something? | Sana bir şey sorabilir miyim? | Hey, can I ask you something? | Hey, sana bir şey sorabilir miyim?
    Let me know if you need anything. | Bir şeye ihtiyacın olursa haber ver. | I'm next door. Let me know if you need anything. | Yan kapıdayım. Bir şeye ihtiyacın olursa haber ver.
    I really appreciate it. | Gerçekten minnettarım. | Thanks for the ride. I really appreciate it. | Bıraktığın için sağ ol. Gerçekten minnettarım.
    Thanks for everything. | Her şey için teşekkürler. | We're leaving now. Thanks for everything! | Şimdi çıkıyoruz. Her şey için teşekkürler!
    I owe you one. | Sana bir borcum var. | Thanks for covering for me. I owe you one. | Beni idare ettiğin için sağ ol. Sana borçluyum.
    Don't mention it. | Lafı bile olmaz. | Thanks! Oh, don't mention it. | Teşekkürler! Aa, lafı bile olmaz.
    It's my pleasure. | Benim için zevkti. | Thanks for dinner! It was my pleasure. | Yemek için teşekkürler! Benim için zevkti.
    Can you help me with this? | Bana bunda yardım eder misin? | I don't get it. Can you help me with this? | Anlamadım. Bana bunda yardım eder misin?
    Could you pass me the salt? | Tuzu uzatır mısın? | Excuse me, could you pass me the salt? | Pardon, tuzu uzatır mısın?
    Can I borrow your pen? | Kalemini ödünç alabilir miyim? | Sorry, can I borrow your pen for a second? | Pardon, bir saniye kalemini alabilir miyim?
    Is it okay if I open the window? | Pencereyi açsam olur mu? | It's hot. Is it okay if I open the window? | Hava sıcak. Pencereyi açsam olur mu?

    # Cümleler: özür ve sorun
    I'm sorry I'm late. | Geç kaldığım için özür dilerim. | I'm sorry I'm late. The traffic was terrible. | Geç kaldığım için özür dilerim. Trafik berbattı.
    Sorry to bother you. | Rahatsız ettiğim için kusura bakma. | Sorry to bother you, but is this your car? | Rahatsız ettiğim için kusura bakmayın ama bu sizin arabanız mı?
    It was my fault. | Benim hatamdı. | Don't blame him. It was my fault. | Onu suçlama. Benim hatamdı.
    I didn't mean to. | Bilerek yapmadım. | Sorry! I didn't mean to. | Pardon! İstemeden oldu.
    It's not a big deal. | Önemli bir şey değil. | Relax, it's not a big deal. | Rahatla, önemli bir şey değil.
    Don't worry about it. | Hiç dert etme. | You broke a glass? Don't worry about it. | Bardak mı kırdın? Hiç dert etme.
    It doesn't matter. | Fark etmez, önemli değil. | Red or blue? It doesn't matter. | Kırmızı mı mavi mi? Fark etmez.
    What's wrong? | Ne oldu, sorun ne? | You look sad. What's wrong? | Üzgün görünüyorsun. Ne oldu?
    What happened? | Ne oldu? | Your phone is broken! What happened? | Telefonun kırılmış! Ne oldu?
    Something's wrong with my phone. | Telefonumda bir sorun var. | Something's wrong with my phone. It keeps restarting. | Telefonumda bir sorun var. Sürekli yeniden başlıyor.
    It doesn't work. | Çalışmıyor. | I tried to turn it on, but it doesn't work. | Açmaya çalıştım ama çalışmıyor.
    I lost my wallet. | Cüzdanımı kaybettim. | Oh no, I think I lost my wallet. | Eyvah, sanırım cüzdanımı kaybettim.
    I can't find my keys. | Anahtarlarımı bulamıyorum. | Wait, I can't find my keys! | Dur, anahtarlarımı bulamıyorum!
    I'm stuck in traffic. | Trafikte kaldım. | Start without me, I'm stuck in traffic. | Bensiz başlayın, trafikte kaldım.
    My phone is about to die. | Telefonumun şarjı bitmek üzere. | I'll text you later, my phone is about to die. | Sana sonra yazarım, şarjım bitmek üzere.
    I forgot. | Unuttum. | Your birthday? Oh no, I forgot! | Doğum günün mü? Eyvah, unuttum!
    That's not what I meant. | Demek istediğim o değildi. | No, no, that's not what I meant. | Yok yok, demek istediğim o değildi.

    # Cümleler: fikir ve tepki
    I think so. | Sanırım öyle. | Is she coming? I think so. | O da geliyor mu? Sanırım öyle.
    I don't think so. | Sanmıyorum. | Will it rain today? I don't think so. | Bugün yağmur yağar mı? Sanmıyorum.
    I agree with you. | Sana katılıyorum. | You're right. I agree with you. | Haklısın. Sana katılıyorum.
    I'm not sure. | Emin değilim. | Is it open on Sunday? I'm not sure. | Pazar açık mı? Emin değilim.
    That's a good idea. | Bu iyi bir fikir. | Let's take a taxi. That's a good idea. | Taksiye binelim. Bu iyi bir fikir.
    That makes sense. | Bu mantıklı. | Oh, now that makes sense. | Haa, şimdi mantıklı oldu.
    It depends. | Duruma göre değişir. | Are you coming? It depends on the weather. | Geliyor musun? Havaya bağlı.
    Sounds good. | Kulağa hoş geliyor, olur. | Dinner at eight? Sounds good. | Sekizde akşam yemeği mi? Olur.
    That sounds great! | Harika olur! | A trip to the beach? That sounds great! | Plaja gezi mi? Harika olur!
    I can't believe it! | İnanamıyorum! | We won? I can't believe it! | Kazandık mı? İnanamıyorum!
    Are you serious? | Ciddi misin? | You quit your job? Are you serious? | İşini mi bıraktın? Ciddi misin?
    Are you kidding me? | Dalga mı geçiyorsun? | It's sold out? Are you kidding me? | Tükendi mi? Dalga mı geçiyorsun?
    That's too bad. | Çok yazık. | You missed the concert? That's too bad. | Konseri kaçırdın mı? Çok yazık.
    Good for you! | Aferin sana, ne güzel! | You got the job? Good for you! | İşi aldın mı? Ne güzel!
    Well done! | Aferin, tebrikler! | You passed the exam? Well done! | Sınavı geçtin mi? Tebrikler!
    That's amazing! | Bu harika! | You're moving to Spain? That's amazing! | İspanya'ya mı taşınıyorsun? Bu harika!
    I don't care. | Umurumda değil. | Say what you want. I don't care. | Ne istersen söyle. Umurumda değil.
    I don't mind. | Benim için fark etmez. | Pizza or burgers? I don't mind. | Pizza mı hamburger mi? Benim için fark etmez.
    It's up to you. | Sana kalmış. | Where should we eat? It's up to you. | Nerede yiyelim? Sana kalmış.
    I have no idea. | Hiçbir fikrim yok. | Where's Tom? I have no idea. | Tom nerede? Hiçbir fikrim yok.
    I changed my mind. | Fikrimi değiştirdim. | Actually, I changed my mind. I'll stay. | Aslında fikrimi değiştirdim. Kalacağım.
    That's not fair! | Bu haksızlık! | He got two pieces? That's not fair! | O iki parça mı aldı? Bu haksızlık!
    I knew it! | Biliyordum! | They're dating? I knew it! | Çıkıyorlar mı? Biliyordum!
    Me too. | Ben de. | I'm so hungry. Me too. | Çok açım. Ben de.
    Me neither. | Ben de değil. | I don't like horror movies. Me neither. | Korku filmlerini sevmem. Ben de.
    You're right. | Haklısın. | You're right, I should apologize. | Haklısın, özür dilemeliyim.
    I'm just kidding. | Şaka yapıyorum. | Relax, I'm just kidding! | Rahatla, şaka yapıyorum!
    What do you think? | Sence? Ne düşünüyorsun? | I like this jacket. What do you think? | Bu ceketi beğendim. Sence?
    Why not? | Neden olmasın? | Want to try sushi? Sure, why not? | Suşi denemek ister misin? Tabii, neden olmasın?
    Let's see. | Bakalım. | Will it work? Let's see. | İşe yarayacak mı? Bakalım.
    It's not worth it. | Değmez. | Don't fight about it. It's not worth it. | Bunun için kavga etme. Değmez.
    That's the point. | Mesele de bu. | It's hard? That's the point. | Zor mu? Mesele de bu.

    # Cümleler: plan ve zaman
    What time is it? | Saat kaç? | Excuse me, what time is it? | Afedersiniz, saat kaç?
    Are you free tonight? | Bu akşam boş musun? | Are you free tonight? Let's get dinner. | Bu akşam boş musun? Yemeğe çıkalım.
    What are you doing this weekend? | Bu hafta sonu ne yapıyorsun? | What are you doing this weekend? Any plans? | Bu hafta sonu ne yapıyorsun? Planın var mı?
    Let's meet at six. | Altıda buluşalım. | Let's meet at six in front of the cinema. | Altıda sinemanın önünde buluşalım.
    I'll be there in ten minutes. | On dakikaya oradayım. | Don't leave! I'll be there in ten minutes. | Gitme! On dakikaya oradayım.
    I'm on my way. | Yoldayım. | Hold on, I'm on my way. | Bekle, yoldayım.
    I'll be right back. | Hemen dönerim. | Wait here. I'll be right back. | Burada bekle. Hemen dönerim.
    Let's do it again sometime. | Bir ara yine yapalım. | That was fun! Let's do it again sometime. | Çok eğlenceliydi! Bir ara yine yapalım.
    Maybe next time. | Belki bir dahaki sefere. | I can't come tonight. Maybe next time. | Bu akşam gelemem. Belki bir dahaki sefere.
    I'm running late. | Geç kalıyorum. | Sorry, I'm running late. Start without me. | Kusura bakma, geç kalıyorum. Bensiz başlayın.
    We're going to be late. | Geç kalacağız. | Hurry up! We're going to be late. | Acele et! Geç kalacağız.
    There's no rush. | Acelesi yok. | Take your time. There's no rush. | Acele etme. Acelesi yok.
    I'll let you know. | Sana haber veririm. | I'm not sure yet. I'll let you know. | Henüz emin değilim. Sana haber veririm.
    Keep me posted. | Beni haberdar et. | Good luck with the interview. Keep me posted! | Mülakatta bol şans. Beni haberdar et!
    It's getting late. | Geç oluyor. | It's getting late. We should go home. | Geç oluyor. Eve gitmeliyiz.
    I'm busy right now. | Şu an meşgulüm. | Can I call you back? I'm busy right now. | Seni sonra arayabilir miyim? Şu an meşgulüm.
    When are you leaving? | Ne zaman gidiyorsun? | When are you leaving for London? | Londra'ya ne zaman gidiyorsun?
    How long does it take? | Ne kadar sürüyor? | How long does it take to get there? | Oraya gitmek ne kadar sürüyor?
    Is it far from here? | Buradan uzak mı? | The museum? Is it far from here? | Müze mi? Buradan uzak mı?
    I'll pick you up at eight. | Seni sekizde alırım. | Get ready. I'll pick you up at eight. | Hazırlan. Seni sekizde alırım.

    # Cümleler: yemek ve alışveriş
    I'm starving. | Açlıktan ölüyorum. | Let's eat. I'm starving! | Yemek yiyelim. Açlıktan ölüyorum!
    What do you want to eat? | Ne yemek istersin? | What do you want to eat tonight? | Bu akşam ne yemek istersin?
    I'll have the same. | Ben de aynısından alayım. | That looks good. I'll have the same. | Güzel görünüyor. Ben de aynısından alayım.
    Can we get the check, please? | Hesabı alabilir miyiz lütfen? | We're done. Can we get the check, please? | Bitirdik. Hesabı alabilir miyiz lütfen?
    Could I have some water? | Biraz su alabilir miyim? | Excuse me, could I have some water? | Pardon, biraz su alabilir miyim?
    This is delicious! | Bu çok lezzetli! | Did you make this? This is delicious! | Bunu sen mi yaptın? Çok lezzetli!
    I'm full. | Doydum. | No more for me, thanks. I'm full. | Bana daha yok, teşekkürler. Doydum.
    How much is this? | Bu ne kadar? | Excuse me, how much is this? | Afedersiniz, bu ne kadar?
    Do you have this in a smaller size? | Bunun daha küçük bedeni var mı? | It's too big. Do you have this in a smaller size? | Çok büyük. Bunun daha küçük bedeni var mı?
    Can I pay by card? | Kartla ödeyebilir miyim? | I don't have cash. Can I pay by card? | Nakdim yok. Kartla ödeyebilir miyim?
    I'm just looking. | Sadece bakıyorum. | Can I help you? No thanks, I'm just looking. | Yardımcı olabilir miyim? Yok teşekkürler, sadece bakıyorum.
    It's too expensive. | Çok pahalı. | I like it, but it's too expensive. | Beğendim ama çok pahalı.
    Keep the change. | Üstü kalsın. | Here's twenty. Keep the change. | Buyurun yirmi. Üstü kalsın.
    Is breakfast included? | Kahvaltı dahil mi? | Is breakfast included in the price? | Kahvaltı fiyata dahil mi?
    I'd like to make a reservation. | Rezervasyon yaptırmak istiyorum. | Hello, I'd like to make a reservation for two. | Merhaba, iki kişilik rezervasyon yaptırmak istiyorum.

    # Cümleler: yol ve seyahat
    Excuse me, where is the restroom? | Afedersiniz, tuvalet nerede? | Excuse me, where is the restroom? Over there. | Afedersiniz, tuvalet nerede? Şurada.
    How do I get to the station? | İstasyona nasıl giderim? | Excuse me, how do I get to the station? | Afedersiniz, istasyona nasıl giderim?
    Is this the right way? | Doğru yol bu mu? | Is this the right way to the beach? | Plaja giden doğru yol bu mu?
    I think we're lost. | Sanırım kaybolduk. | Wait, I think we're lost. | Dur, sanırım kaybolduk.
    Can you show me on the map? | Bana haritada gösterebilir misin? | I don't know this area. Can you show me on the map? | Bu bölgeyi bilmiyorum. Bana haritada gösterebilir misin?
    Which bus goes downtown? | Hangi otobüs merkeze gidiyor? | Sorry, which bus goes downtown? | Pardon, hangi otobüs merkeze gidiyor?
    Is this seat taken? | Bu koltuk dolu mu? | Excuse me, is this seat taken? | Afedersiniz, bu koltuk dolu mu?
    My flight is delayed. | Uçuşum rötarlı. | I'll be late, my flight is delayed. | Geç kalacağım, uçuşum rötarlı.
    I have a reservation. | Rezervasyonum var. | Hi, I have a reservation under Smith. | Merhaba, Smith adına rezervasyonum var.
    What time is check-out? | Çıkış saati kaçta? | Sorry, what time is check-out? | Pardon, çıkış saati kaçta?
    Can you call me a taxi? | Bana bir taksi çağırır mısınız? | Excuse me, can you call me a taxi? | Afedersiniz, bana bir taksi çağırır mısınız?
    It's just around the corner. | Hemen köşede. | The pharmacy? It's just around the corner. | Eczane mi? Hemen köşede.
    Go straight and turn left. | Düz git ve sola dön. | Go straight and turn left at the lights. | Düz git ve ışıklardan sola dön.

    # Cümleler: duygu ve sağlık
    I'm so tired. | Çok yorgunum. | I'm so tired. I'm going to bed. | Çok yorgunum. Yatmaya gidiyorum.
    I don't feel well. | Kendimi iyi hissetmiyorum. | I'm going home. I don't feel well. | Eve gidiyorum. Kendimi iyi hissetmiyorum.
    I have a headache. | Başım ağrıyor. | Turn it down, please. I have a headache. | Sesini kıs lütfen. Başım ağrıyor.
    I think I'm getting sick. | Sanırım hastalanıyorum. | My throat hurts. I think I'm getting sick. | Boğazım ağrıyor. Sanırım hastalanıyorum.
    I need to see a doctor. | Doktora görünmem lazım. | It still hurts. I need to see a doctor. | Hâlâ acıyor. Doktora görünmem lazım.
    Are you okay? | İyi misin? | You fell! Are you okay? | Düştün! İyi misin?
    I'm fine, thanks. | İyiyim, sağ ol. | Are you hurt? No, I'm fine, thanks. | Bir yerin acıdı mı? Yok, iyiyim, sağ ol.
    I'm so happy for you! | Senin adına çok mutluyum! | You're getting married? I'm so happy for you! | Evleniyor musun? Senin adına çok mutluyum!
    I miss you. | Seni özledim. | Come home soon. I miss you. | Çabuk eve gel. Seni özledim.
    I'm proud of you. | Seninle gurur duyuyorum. | You did it! I'm so proud of you. | Başardın! Seninle çok gurur duyuyorum.
    I'm bored. | Sıkıldım. | There's nothing to do. I'm bored. | Yapacak bir şey yok. Sıkıldım.
    I'm in a hurry. | Acelem var. | Sorry, I can't talk. I'm in a hurry. | Kusura bakma, konuşamam. Acelem var.
    I'm so stressed out. | Çok stresliyim. | Exams next week. I'm so stressed out. | Gelecek hafta sınavlar var. Çok stresliyim.
    Don't give up. | Pes etme. | You're so close. Don't give up! | Çok yaklaştın. Pes etme!
    Everything will be fine. | Her şey yoluna girecek. | Don't worry. Everything will be fine. | Merak etme. Her şey yoluna girecek.
    Take care of yourself. | Kendine iyi bak. | Get some rest and take care of yourself. | Biraz dinlen ve kendine iyi bak.
    Get well soon. | Geçmiş olsun. | I heard you're sick. Get well soon! | Hasta olduğunu duydum. Geçmiş olsun!
    Bless you! | Çok yaşa! | Achoo! Bless you! | Hapşu! Çok yaşa!

    # Cümleler: iş, okul ve teknoloji
    I'll send you an email. | Sana bir e-posta gönderirim. | I'll send you an email with the details. | Ayrıntıları e-postayla gönderirim.
    Did you get my message? | Mesajımı aldın mı? | Did you get my message? You didn't reply. | Mesajımı aldın mı? Cevap vermedin.
    I'm working from home today. | Bugün evden çalışıyorum. | Call me, I'm working from home today. | Beni ara, bugün evden çalışıyorum.
    Let's take a short break. | Kısa bir mola verelim. | We've been working for hours. Let's take a short break. | Saatlerdir çalışıyoruz. Kısa bir mola verelim.
    Can we talk later? | Sonra konuşabilir miyiz? | I'm in a meeting. Can we talk later? | Toplantıdayım. Sonra konuşabilir miyiz?
    I'll get back to you. | Sana dönüş yaparım. | Let me check and I'll get back to you. | Bir bakayım, sana dönüş yaparım.
    Can you send me the link? | Linki bana gönderir misin? | I can't find the video. Can you send me the link? | Videoyu bulamıyorum. Linki bana gönderir misin?
    The internet is down. | İnternet gitti. | I can't send it. The internet is down. | Gönderemiyorum. İnternet gitti.
    What's the Wi-Fi password? | Wi-Fi şifresi ne? | Excuse me, what's the Wi-Fi password? | Afedersiniz, Wi-Fi şifresi ne?
    Have you tried restarting it? | Yeniden başlatmayı denedin mi? | It's frozen? Have you tried restarting it? | Dondu mu? Yeniden başlatmayı denedin mi?
    I didn't get that. | Onu anlayamadım. | Sorry, I didn't get that. Can you repeat it? | Pardon, anlayamadım. Tekrar eder misin?
    Let me think about it. | Bir düşüneyim. | It's a big decision. Let me think about it. | Büyük bir karar. Bir düşüneyim.
    I'm working on it. | Üzerinde çalışıyorum. | Is it done yet? I'm working on it. | Bitti mi? Üzerinde çalışıyorum.
    I did my best. | Elimden geleni yaptım. | I didn't win, but I did my best. | Kazanamadım ama elimden geleni yaptım.
    Practice makes perfect. | Pratik mükemmelleştirir. | Keep trying. Practice makes perfect. | Denemeye devam et. Pratik mükemmelleştirir.
    """
}
