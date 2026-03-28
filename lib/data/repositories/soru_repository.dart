import '../../models/soru.dart';
import 'dart:math';

class SoruRepository {

  final List<Soru> sorular = [

    Soru(
      soruMetni: "1789 Fransız İhtilali hangi dönemde meydana gelmiştir?",
      secenekler: {
        "A": "Orta Çağ",
        "B": "Yeni Çağ",
        "C": "Yakın Çağ",
        "D": "İlk Çağ",
        "E": "Sanayi Çağı",
      },
      dogruCevap: "C",
      aciklama: "Fransız İhtilali 1789 yılında başlamış ve Yakın Çağ'ı başlatan olaydır.",
      ipucu: "İstanbulun Fethinden sonraki çağdır",
    ),

    Soru(
        soruMetni : "İstanbul'un fethi hangi padişah döneminde gerçekleşmiştir?",
        secenekler : {
            "A" : "I. Murad",
            "B" : "Yıldırım Bayezid",
            "C" : "II. Murad",
            "D" : "Fatih Sultan Mehmet",
            "E" : "Kanuni Sultan Süleyman"
        },
        dogruCevap : "D",
        aciklama : "İstanbul, 1453 yılında Fatih Sultan Mehmet tarafından fethedilmiştir.",
        ipucu : "İstanbulun Fethinden sonraki çağdır"
    ),
    Soru(
        soruMetni : "Aşağıdakilerden hangisi Türklerin İslamiyet'i kabulünden öncedir?",
        secenekler : {
            "A" : "Malazgirt Savaşı",
            "B" : "Talas Savaşı",
            "C" : "Miryokefalon Savaşı",
            "D" : "Haçlı Seferleri",
            "E" : "Ankara Savaşı"
        },
        dogruCevap : "B",
        aciklama : "751 Talas Savaşı, Türklerin Müslüman Araplarla birlikte Çinlilere karşı savaştığı ve İslamiyet'in yayılmasını kolaylaştıran savaş olarak kabul edilir.",
        ipucu: "1 savaş osmanlı dönemine aitken diğer savaşlar selçuklu dönemine, haçlı seferleri zaten islamiyetten önce olması mantıklı olmaz :)"
    ),
    Soru(
        soruMetni : "İslamiyet öncesi Türk devletlerinde fermanlar 'Hakan ve Hatun emrediyor' biçiminde başlardı. Bu durum aşağıdakilerden hangisinin göstergesidir?",
        secenekler : {
            "A" : "Demokratik bir yönetimin olduğunun",
            "B" : "Hatunların yönetimde söz sahibi olduğunun",
            "C" : "Teokratik bir yönetim anlayışının",
            "D" : "İç karışıklıklarının yaşandığının",
            "E" : "İkili bir yönetimin bulunduğunun"
        },
        dogruCevap : "B",
        aciklama : "Orta Asya Türklerinde bu durumdan hatunların söz sahibi olduğu anlaşılmaktadır.",
        ipucu : "Demek ki hatunsuz iş yapılmaz onun da hükmü geçerli :)"
    ),
    Soru(
        soruMetni : "Mısır’da piramitlerin yapıldığı dönem hangi çağ içinde kabul edilir?",
        secenekler : {
            "A" : "Tunç Çağı",
            "B" : "İlk Çağ",
            "C" : "Orta Çağ",
            "D" : "Yeni Çağ",
            "E" : "Yakın Çağ"
        },
        dogruCevap : "B",
        aciklama : "Piramitler M.Ö. 3. binyılda, İlk Çağ’da inşa edilmiştir.",
        ipucu : "Tunç Çağı bu seviyede bir çağ değilse sonraki ilk çağ ne olur sizce :)"
    ),
    Soru(
        soruMetni : "Roma ne zaman ikiye bölündü?",
        secenekler : {
            "A" : "330",
            "B" : "476",
            "C" : "395",
            "D" : "527",
            "E" : "610"
        },
        dogruCevap : "C",
        aciklama : "395'te Theodosius’un ölümüyle Roma ikiye bölündü.",
        ipucu : "400-5 yılında ikiye bölündü :)"
    ),
    Soru(
        soruMetni : "Çin Seddi’nin yapılma amacı aşağıdakilerden hangisidir?",
        secenekler : {
            "A" : "Ticaret yollarını geliştirmek",
            "B" : "Tarımı korumak",
            "C" : "İpek üretimini artırmak",
            "D" : "Hun akınlarını durdurmak",
            "E" : "Şehirleri birleştirmek"
        },
        dogruCevap : "D",
        aciklama : "Çin Seddi’nin temel amacı Hun akınlarını engellemekti.",
        ipucu : "Türklerden korktuğu için de diyebiliriz :)"
    ),
    Soru(
        soruMetni : "İslamiyet’te ilk hicret nereye yapılmıştır?",
        secenekler : {
            "A" : "Kudüs",
            "B" : "Medine",
            "C" : "Habeşistan",
            "D" : "Taif",
            "E" : "Şam"
        },
        dogruCevap : "C",
        aciklama : "İlk hicret 615 yılında Müslümanların Habeşistan’a yaptığı hicrettir.",
        ipucu : "Peygamberimiz göndermiştir hatta Habeşistan kralı.. aa cevabı söyledik :)"
    ),
    Soru(
        soruMetni : "Talas Savaşı’nın sonucunda Türkler hangi medeniyetle yakınlaşmıştır?",
        secenekler : {
            "A" : "Bizans",
            "B" : "Çin",
            "C" : "Araplar",
            "D" : "Persler",
            "E" : "Moğollar"
        },
        dogruCevap : "C",
        aciklama : "Talas Savaşı Türk-Arap ilişkilerini güçlendirmiştir.",
        ipucu : "Türkler bu savaşta Araplar ile birlikte olmuştur "
    ),
    Soru(
        soruMetni : "Orhun Abideleri hangi Türk devletine aittir?",
        secenekler : {
            "A" : "Göktürkler",
            "B" : "Hunlar",
            "C" : "Uygular",
            "D" : "Avarlar",
            "E" : "Hazarlar"
        },
        dogruCevap : "A",
        aciklama : "Türklerin bilinen ilk alfabesi olan Orhun alfabesi ile II. Köktürk Kağanlığı döneminde Göktürkler tarafından yazılmış yapıtlardır. Birçok kişi ilk Türkçe yapıt olarak bilse de ilk Türkçe yapıt Çoyr Yazıtıdır.",
        ipucu : "İlk türk alfabesi ile aynı devlet :)"
    ),
    Soru(
        soruMetni : "Malazgirt Savaşı’nda Bizans ordusuna komuta eden kişi kimdir?",
        secenekler : {
            "A" : "Herakleios",
            "B" : "VII. Konstantinos",
            "C" : "IX. Konstantinos",
            "D" : "Romen Diyojen",
            "E" : "Justinyen"
        },
        dogruCevap : "D",
        aciklama : "Malazgirt Savaşı’nda Bizans ordusuna komuta eden kişi Romen Diyojendir.",
        ipucu : "Hatta gözlerine mil çekilmişti diyojen döndüğünde :)"
    ),
    Soru(
        soruMetni : "Hangi Türk devleti Orta Asyadaki ilk Müslüman Türk devleti kabul edilir?",
        secenekler : {
            "A" : "Karahanlılar",
            "B" : "Gazneliler",
            "C" : "Selçuklular",
            "D" : "Harzemşahlar",
            "E" : "Bulgarlar"
        },
        dogruCevap : "A",
        aciklama : "islamiyet'i kabul eden ilk Türk boyu Karluklardır. Avrupa'da kurulan ilk Türk-islam devleti idil (Volga) Bulgarlarıdır. Orta Asya'da kurulan ilk Türk-islam devleti Karahanlılardır.",
        ipucu : "Kutadgu Bilig de bu devlette yazılmıştır"
    ),
    Soru(
        soruMetni : "Haçlı Seferleri’nin başlamasındaki temel neden nedir?",
        secenekler : {
            "A" : "Vergi :plamak",
            "B" : "Ticaret yollarını genişletmek",
            "C" : "Kudüs'ü ele geçirmek",
            "D" : "Moğol istilasını durdurmak",
            "E" : "Yeni tarım alanları bulmak"
        },
        dogruCevap : "C",
        aciklama : "Haçlı Seferleri veya Haçlı Akınları, Orta Çağ döneminde Hristiyan Latin Kilisesi tarafından başlatılan, desteklenen ve bazen de yönetilen bir dizi dini savaştı. Bu askeri seferlerin en iyi bilinenleri, 1095 ile 1291 yılları arasında Kudüs ve çevresini Müslüman yönetiminden geri almayı amaçlayan Kutsal :praklara yapılan seferlerdir.",
        ipucu : "3 semavi dinin ortak bölgesini ele geçirmek"
    ),
    Soru(
        soruMetni : "İlk Türk alfabesi aşağıdakilerden hangisidir?",
        secenekler : {
            "A" : "Arap Alfabesi",
            "B" : "Uygur Alfabesi",
            "C" : "Kiril Alfabesi",
            "D" : "Latin Alfabesi",
            "E" : "Göktürk Alfabesi"
        },
        dogruCevap : "E",
        aciklama : "Türkler bu alfabelerin tamamını kullanmıştır ancak ilk olarak kullanılan Göktürk alfabesidir.",
        ipucu : "Orhun abidelerinin dikildiği devlet ile aynı dile sahiptir"
    ),
    Soru(
        soruMetni : "Yazının icadı hangi uygarlığa aittir?",
        secenekler : {
            "A" : "Hititler",
            "B" : "Çinliler",
            "C" : "Sümerler",
            "D" : "Persler",
            "E" : "Mısırlılar"
        },
        dogruCevap : "C",
        aciklama : "Çivi yazısı M.Ö. 3200 civarında Sümerler tarafından bulundu.",
        ipucu : "İnsanlık biliminin atası olarak bilinirler ve pagan dinleri ona dayandırılır"
    ),
    Soru(
        soruMetni : "İlkçağ’da “Felsefenin doğduğu yer” olarak bilinen kent hangisidir?",
        secenekler : {
            "A" : "Roma",
            "B" : "Atina",
            "C" : "İskenderiye",
            "D" : "Milet",
            "E" : "Gordon"
        },
        dogruCevap : "D",
        aciklama : "Thales ve Anaksimandros’un yaşadığı Milet, felsefenin başlangıç noktası kabul edilir.",
        ipucu : "Genelde Yunanlara atfedilir"
    ),
    Soru(
        soruMetni : "Pers İmpara:rluğu’nun ünlü “Kral Yolu” hangi hükümdar tarafından yaptırılmıştır?",
        secenekler : {
            "A" : "Kserkses",
            "B" : "Darius",
            "C" : "Kambyses",
            "D" : "I. Artaserhas",
            "E" : "Kuruş"
        },
        dogruCevap : "B",
        aciklama : "Kral Yolu, Darius döneminde ticareti hızlandırmak için inşa edildi.",
        ipucu : "Yunanlılar ile de savaşa girmiştir "
    ),
    Soru(
        soruMetni : "Roma’da “Pax Romana” dönemi hangi hükümdar zamanında başlamıştır?",
        secenekler : {
            "A" : "Sezar",
            "B" : "Nero",
            "C" : "Augustus",
            "D" : "Trajan",
            "E" : "Konstantin"
        },
        dogruCevap : "C",
        aciklama : "Augustus döneminde yaklaşık 200 yıl süren barış dönemi yaşandı.",
        ipucu : "Bir ay adı da bu impara:r ile aynıdır"
    ),
    Soru(
        soruMetni : "Kavimler Göçü’nü başlatan kavim hangisidir?",
        secenekler : {
            "A" : "Gotlar",
            "B" : "Franklar",
            "C" : "Vandallar",
            "D" : "Alanlar",
            "E" : "Hunlar"
        },
        dogruCevap : "E",
        aciklama : "Avrupa’ya giren Hunlar 375’te Kavimler Göçü’nü başlattı.",
        ipucu : "Ah ah yine Türklerin başının altından çıkıyor böyle maceralar :)"
    ),
    Soru(
        soruMetni : "İlk Türk devletlerinden hangisi İpek Yolu’na tamamen hâkim olmuştur?",
        secenekler : {
            "A" : "Avarlar",
            "B" : "Uygurlar",
            "C" : "Göktürkler",
            "D" : "Hazarlar",
            "E" : "Bulgarlar"
        },
        dogruCevap : "C",
        aciklama : "Göktürkler, İpek Yolu’nu kontrol eden güçlü bozkır devletidir.",
        ipucu : "İlk alfabemiz de bu devlete aittir"
    ),
    Soru(
        soruMetni : "Hicret’ten sonra Medine’de kurulan ilk siyasi belge hangisidir?",
        secenekler : {
            "A" : "Hudeybiye",
            "B" : "Tebük",
            "C" : "Medine Sözleşmesi",
            "D" : "Veda Hutbesi",
            "E" : "Akabe biatları"
        },
        dogruCevap : "C",
        aciklama : "Medine Sözleşmesi, farklı grupların haklarını düzenleyen ilk yazılı İslam belgesidir.",
        ipucu : "Aynı şehir adıyla anılır :)"
    ),
    Soru(
        soruMetni : "Türklerin Anadolu’ya “kesin olarak” yerleşmesini sağlayan savaş hangisidir?",
        secenekler : {
            "A" : "Malazgirt",
            "B" : "Kösedağ",
            "C" : "Miryokefalon",
            "D" : "Ankara",
            "E" : "Yassı Çemen"
        },
        dogruCevap : "C",
        aciklama : "Miryokefalon Savaşı (1176), Anadolu’nun Türk yurdu olduğunun tescillenmesidir.",
        ipucu : "Anadolu selçuklu döneminde olmuştur miryo :)"
    ),
    Soru(
        soruMetni : "İlk Türk-İslam devletlerinden Gaznelilerin en ünlü hükümdarı kimdir?",
        secenekler : {
            "A" : "Alptekin",
            "B" : "Arslan Yabgu",
            "C" : "Tuğrul Bey",
            "D" : "Gazneli Mahmut",
            "E" : "Selçuk Bey"
        },
        dogruCevap : "D",
        aciklama : "Gazneli Mahmut, Hindistan’a seferleriyle tanınır.",
        ipucu : "O kadar ünlü ki başının adında devletinin ismi var ünvan olarak :)"
    ),
    Soru(
        soruMetni : "Selçuklu Devleti’nin en parlak dönemi hangi hükümdar dönemidir?",
        secenekler : {
            "A" : "Sultan Sencer",
            "B" : "Tuğrul Bey",
            "C" : "Alparslan",
            "D" : "Melikşah",
            "E" : "Kutalmış"
        },
        dogruCevap : "D",
        aciklama : "Melikşah dönemi Büyük Selçukluların zirvesidir.",
        ipucu : "Sultan Alparslanın oğludur aynı zamanda"
    ),
    Soru(
        soruMetni : "Haçlı Seferleri'ni başlatan Papa kimdir?",
        secenekler : {
            "A" : "II. Leo",
            "B" : "II Urban ",
            "C" : "IV. Innocent",
            "D" : "I. Gregory",
            "E" : "II. Plus"
        },
        dogruCevap : "B",
        aciklama : "Papa Urban II, 1095 Clermont Konsili’nde sefer çağrısı yaptı.",
        ipucu : "Fatihin :pları döktürdüğü macar usta ile aynı isme sahiptir :)"
    ),
    Soru(
        soruMetni : "Moğol İmpara:rluğu’nun kurucusu kimdir?",
        secenekler : {
            "A" : "Kubilay",
            "B" : "İlhan",
            "C" : "Mengü",
            "D" : "Timuçin",
            "E" : "Batu"
        },
        dogruCevap : "D",
        aciklama : "Moğol kabilelerini birleştirip impara:rluğu kuran Timuçin (Cengiz Han)’dir.",
        ipucu : "Çoğunuz Cengizhan'ı aradı ama bu da onun asıl adıdır, Timuçin"
    ),
    Soru(
        soruMetni : "İstanbul’u kuşatan ilk Osmanlı padişahı kimdir?",
        secenekler : {
            "A" : "I. Murad",
            "B" : "II. Murad",
            "C" : "Yıldırım Bayezid",
            "D" : "Fatih Sultan Mehmet",
            "E" : "Kanuni Sultan Süleyman"
        },
        dogruCevap : "C",
        aciklama : "Orhan Bey ve I. Murat zamamnda henüz İstanbul'u kuşatacak güce erişememiş olan Osmanlılar bu gücü kendilerinde ilk defa Yıldırım Bayezit zamamnda buldu ve bu hükümdar zamamnda şehir iki kez kuşatıldı.",
        ipucu : "Yıldırım gibidir kendileri :)"
    ),
    Soru(
        soruMetni : "İstanbul’un fethinde kullanılan “Şahi :plarını” kim dökmüştür?",
        secenekler : {
            "A" : "Mimar Sinan",
            "B" : "Urban",
            "C" : "Davut Paşa",
            "D" : "Zaganos Paşa",
            "E" : "Şehzade Orhan"
        },
        dogruCevap : "B",
        aciklama : "Fatih döneminde Urban adlı bir :p döküm ustası görev aldı.",
        ipucu : "Macar ur.."
    ),
    Soru(
        soruMetni : "Osmanlı’da Lale Devri hangi padişah zamanında yaşanmıştır?",
        secenekler : {
            "A" : "II. Ahmet",
            "B" : "III. Selim",
            "C" : "II. Osman",
            "D" : "III. Ahmet",
            "E" : "I. Abdülhamid"
        },
        dogruCevap : "D",
        aciklama : "Lâle Devri, Osmanlı Devleti'nde, 1718 yılında Avusturya ile imzalanan Pasarofça Antlaşması ile başlayıp, 1730 yılındaki Patrona Halil İsyanı ile sona eren dönemdir. Bu dönemin padişahı III. Ahmet, sadrazamı Nevşehirli Damat İbrahim Paşa'dır.",
        ipucu : "Ahmetlerden biri :)"
    ),
    Soru(
        soruMetni : "Osmanlı Devleti’ndeki ilk büyük yenileşme hareketi hangisidir?",
        secenekler : {
            "A" : "Tanzimat",
            "B" : "Islahat",
            "C" : "III. Selim Reformları",
            "D" : "Lale Devri",
            "E" : "Meşrutiyet"
        },
        dogruCevap : "D",
        aciklama : "Modernleşmenin ilk belirgin adımı Lale Devri kabul edilir.",
        ipucu : "Çiçeklerle de arası iyidir hatta devrine bir çiçek adı verilmiştir :)"
    ),
    Soru(
        soruMetni : "Türkiye Büyük Millet Meclisi hangi tarihte açıldı?",
        secenekler : {
            "A" : "1919",
            "B" : "1920",
            "C" : "1921",
            "D" : "1922",
            "E" : "1923"
        },
        dogruCevap : "B",
        aciklama : "Türkiye Büyük Millet Meclisi, Türkiye Cumhuriyeti'nin yasama organıdır. 23 Nisan 1920'de Osmanlı Devleti'nin İtilaf Devletleri'nce işgaline ve Meclis-i Mebusan'ın İstanbul'un işgalinin ardından kapatılmasına direniş göstermek üzere kurulmuştur. Asli görevi yürütmeyi denetlemektir ve yasama erkini kullanır.",
        ipucu : "birinci dünya savaşı bitişinden 2 yıl sonra"
    ),
    Soru(
        soruMetni : "Sakarya Meydan Muharebesi’nde Mustafa Kemal’e hangi unvan verilmiştir?",
        secenekler : {
            "A" : "Paşa",
            "B" : "Ünvan verilmedi",
            "C" : "Mareşal",
            "D" : "Orgeneral",
            "E" : "Kumandan"
        },
        dogruCevap : "C",
        aciklama : "Sakarya’dan sonra Mustafa Kemal’e Mareşal ve Gazi unvanları verildi.",
        ipucu : "Verilebilecek en üst askeri ünvan"
    ),
    Soru(
        soruMetni : "Halifeliğin kaldırıldığı tarih nedir?",
        secenekler : {
            "A" : "1922",
            "B" : "1923",
            "C" : "1924",
            "D" : "1925",
            "E" : "1928"
        },
        dogruCevap : "C",
        aciklama : "3 Mart 1924'te TBMM'de kabul edilen bir kanunla halifelik kaldırıldı.",
        ipucu : "Cumhuriyet kurulduktan 1 yıl sonra"
    ),
    Soru(
        soruMetni : "Dünyanın bilinen ilk barışı olarak kabul edilen 'Kadeş Antlaşması' kimler arasında yapılmıştır?",
        secenekler : {
            "A" : "Hitit–Mısır",
            "B" : "Hitit–Babil",
            "C" : "Mısır–Asur",
            "D" : "Fenike–Hitit",
            "E" : "Lidya–Pers"
        },
        dogruCevap : "A",
        aciklama : "Antlaşma, Mısır firavunu II. Ramses ile Hitit İmpara:rluğu kralı III. Hattuşili arasında MÖ yaklaşık 1259'da imzalanmıştır.",
        ipucu : "Birisi anadolu diğeri de mısır piramitlerinin sahibi"
    ),
    Soru(
        soruMetni : "Magna Carta hangi ülkenin tarihinde önemli bir belgedir?",
        secenekler : {
            "A" : "Fransa",
            "B" : "Almanya",
            "C" : "İngiltere",
            "D" : "İspanya",
            "E" : "Portekiz"
        },
        dogruCevap : "C",
        aciklama : "Magna Carta Latince Büyük Sözleşme Magna Carta Libertatum Latince Büyük Özgürlükler Sözleşmesi 1215 yılında imzalanmış bir İngiliz belgesidir.",
        ipucu : "Sened-i İttifak'a benzetilir :)"
    ),
    Soru(
        soruMetni : "Rönesans hareketi ilk olarak hangi ülkede başlamıştır?",
        secenekler : {
            "A" : "Almanya",
            "B" : "Fransa",
            "C" : "İngiltere",
            "D" : "İtalya",
            "E" : "Hollanda"
        },
        dogruCevap : "D",
        aciklama : "İtalya, Rönesans'ın doğum yeridir ve İtalya'da Antik Yunan ve Latin edebiyatı ile felsefelerinin yeniden keşfi ve de hümanizm ile hümanist eğitim idealinin ortaya çıkmasıyla birlikte, Rönesans'ın etkisi İtalya sınırlarını aşarak Avrupa'nın dört bir yanına yayılmıştır.",
        ipucu : "Makarnalarıyla meşhur :)"
    ),
    Soru(
        soruMetni : "Coğrafi Keşifleri başlatan ülke aşağıdakilerden hangisidir?",
        secenekler : {
            "A" : "Almanya",
            "B" : "Portekiz",
            "C" : "İngiltere",
            "D" : "Fransa",
            "E" : "Rusya"
        },
        dogruCevap : "B",
        aciklama : "İlk olarak Portekizli kaptanlar tarafından, 1419 ile 1427 arasında Atlas Okyanusu'ndaki Madeira ve Azor takımadaları keşfedildi.",
        ipucu : "Ronaldonun memleketi :)"
    ),
    Soru(
        soruMetni : "Fransız İhtilali’nin sloganı üç kelimedir. Hangisi bunlardan biridir?",
        secenekler : {
            "A" : "Özgürlük",
            "B" : "Dayanışma",
            "C" : "Barış",
            "D" : "Vatan",
            "E" : "Adalet"
        },
        dogruCevap : "A",
        aciklama : "Liberté, égalité, fraternité, 1789'daki Fransız İhtilali'nin simgelerinden olan Fransızca özdeyiştir. Eski Fransız frangının arkasında da yazılıydı.",
        ipucu : "Serbest hareket etmeyi severler :)"
    ),
    Soru(
        soruMetni : "Napoleon’un 1812’de başarısız olmasına neden olan sefer hangisidir?",
        secenekler : {
            "A" : "Mısır",
            "B" : "Avusturya",
            "C" : "İngiltere",
            "D" : "Rusya",
            "E" : "Prusya"
        },
        dogruCevap : "D",
        aciklama : "Napoleon’un 1812’de başarısız olmasına neden olan sefer Rusya seferidir.",
        ipucu : "Çok da soğuk bir memlekettir :)"
    ),
    Soru(
        soruMetni : "Sanayi Devrimi’nin başladığı ülke hangisidir?",
        secenekler : {
            "A" : "Almanya",
            "B" : "Rusya",
            "C" : "Fransa",
            "D" : "İngiltere",
            "E" : "Belçika"
        },
        dogruCevap : "D",
        aciklama : "Sanayi Devrimi; 18. yüzyılda, önce İngiltere'de başlayan demir ve kömürün asıl enerji kaynağı ve hammaddeyi oluşturduğu bir makineleşme çağıdır. Kömür, buhar ve makinenin birleşiminin ortaya çıkardığı Sanayi Devrimi önemli ekonomik, siyasal ve :plumsal dönüşümlere neden olmuştur.",
        ipucu : "Kraliçe ile yönetilmeleriyle meşhurdur"
    ),
    Soru(
        soruMetni : "Amerika Birleşik Devletleri’nin kuruluş yılı nedir?",
        secenekler : {
            "A" : "1756",
            "B" : "1776",
            "C" : "1789",
            "D" : "1812",
            "E" : "1830"
        },
        dogruCevap : "B",
        aciklama : "4 Temmuz 1776'da Amerikalılar bağımsızlıklarını ilan ettiler. Kurulan bu devlete Amerika Birleşik Devletleri (ABD) adı verildi.",
        ipucu : "1800-24 :)"
    ),
    Soru(
        soruMetni : "Birinci Dünya Savaşı’nı başlatan olay nerede gerçekleşmiştir?",
        secenekler : {
            "A" : "Paris",
            "B" : "Berlin",
            "C" : "Varşova",
            "D" : "Saraybosna",
            "E" : "Prag"
        },
        dogruCevap : "D",
        aciklama : "Avusturya-Macaristan tacının varisi Arşidük Franz Ferdinand ve eşi Düşes Sophie'nin 28 Haziran 1914'te Saraybosna'da suikasta uğraması, düşmanlıkların fitilini ateşledi.",
        ipucu : "Bosna Hersek'e bağlı"
    ),
    Soru(
        soruMetni : "II. Dünya Savaşı’nı resmen bitiren olay hangisidir?",
        secenekler : {
            "A" : "Berlin’in Düşmesi",
            "B" : "Normandiya Çıkarması",
            "C" : "Hiroşima",
            "D" : "Japonya’nın teslim olması",
            "E" : "Mussolini’nin ölümü"
        },
        dogruCevap : "D",
        aciklama : "Japonya'nın 14 Ağus:s 1945'te koşulsuz teslimiyet prensiplerinde anlaşarak resmen teslim olmasıyla birlikte II. Dünya Savaşı sona erdi.",
        ipucu : "A:m bombası atılmasından sonra silah bırakılması ile"
    ),
    Soru(
        soruMetni : "Wilson İlkeleri hangi savaş sonrası yayınlanmıştır?",
        secenekler : {
            "A" : "I. Dünya Savaşı",
            "B" : "II. Dünya Savaşı",
            "C" : "Kore Savaşı",
            "D" : "Birinci Balkan",
            "E" : "İkinci Balkan"
        },
        dogruCevap : "A",
        aciklama : "Dönemin Amerikan Başkanı Thomas Woodrow Wilson tarafından açıklanan, ABD'nin Birinci Dünya Savaşı'na ilişkin ondört maddelik savaş amaçları bildirisi tarihe Wilson prensipleri olarak geçmiştir.",
        ipucu : "Türkiye ile girmekten kaçındığımız dünya savaşı :)"
    ),
    Soru(
        soruMetni : "Berlin Duvarı hangi yılda yıkılmıştır?",
        secenekler : {
            "A" : "1985",
            "B" : "1989",
            "C" : "1991",
            "D" : "1993",
            "E" : "1999"
        },
        dogruCevap : "B",
        aciklama : "Bu be:ndan sınır, 9 Kasım 1989'da Doğu Almanya'nın, isteyen vatandaşların Batı'ya gidebileceğini açıklamasının ardından tüm tesisleriyle birlikte yıkıldı.",
        ipucu : "1900 - 1 :)"
    ),
    Soru(
        soruMetni : "Osmanlı’da en uzun süre tahta kalan padişah kimdir?",
        secenekler : {
            "A" : "II. Abdülhamid",
            "B" : "I. Süleyman",
            "C" : "II. Mehmed",
            "D" : "I. Ahmed",
            "E" : "I. Selim"
        },
        dogruCevap : "B",
        aciklama : "I. Süleyman, impara:rluğu 16. yüzyılda doruk noktasına çıkaran ve 46 yıllık saltanatıyla Osmanlı tarihinin en uzun süre tahtta kalan padişahıydı.",
        ipucu : "Namı Kanuni diye anılır"
    ),
    Soru(
        soruMetni : "93 Harbi olarak bilinen savaş hangi devletler arasında olmuştur?",
        secenekler : {
            "A" : "Osmanlı–Rusya",
            "B" : "Osmanlı–Avusturya",
            "C" : "Osmanlı–İngiltere",
            "D" : "Osmanlı–İran",
            "E" : "Osmanlı–Fransa"
        },
        dogruCevap : "A",
        aciklama : "1877-1878 yıllarında Osmanlı Devleti ile Çarlık Rusyası arasında yapılan savaş Rumî takvimde 1293 yılına denk geldiği için tarihimize 93 Harbi olarak da geçmiştir.",
        ipucu : "Rusların saygı duyduğu tek devlet ile :)"
    ),
    Soru(
        soruMetni : "Türkiye’de çok partili hayata geçiş hangi yılda olmuştur?",
        secenekler : {
            "A" : "1927",
            "B" : "1930",
            "C" : "1946",
            "D" : "1950",
            "E" : "1961"
        },
        dogruCevap : "C",
        aciklama : "Türkiye'de çok partili dönem, 1945 yılında Cumhuriyet Halk Partisi (CHP) dışında ikinci bir partinin - Nuri Demirağ liderliğindeki Millî Kalkınma Partisi (MKP) - kurularak 1946 genel seçimlerine çok partili sistemle gidilmesi ile başlamıştır.",
        ipucu : "Açık oy gizli sayımı ile meşhurdur"
    ),
    Soru(
        soruMetni : "İlk TBMM Başkanı kimdir?",
        secenekler : {
            "A" : "İsmet İnönü",
            "B" : "Kazım Karabekir",
            "C" : "Rauf Orbay",
            "D" : "Mustafa Kemal Atatürk",
            "E" : "Fevzi Çakmak"
        },
        dogruCevap : "D",
        aciklama : "İlk TBMM Başkanı Mustafa Kemal Atatürktür.",
        ipucu : "Ülke kurucumuz......."
    ),
    Soru(
        soruMetni : "Lozan Antlaşması'nın imzalanmasında Türkiye'yi kim temsil etmiştir?",
        secenekler : {
            "A" : "İsmet İnönü",
            "B" : "Kazım Karabekir",
            "C" : "Fevzi Çakmak",
            "D" : "Rauf Orbay",
            "E" : "Salih Bozok"
        },
        dogruCevap : "A",
        aciklama : "Lozan Barış Antlaşması'nda Türkiye'yi Dışişleri Bakanı İsmet İnönü (İnönü) başkanlığındaki heyet temsil etmiştir.",
        ipucu : "2. cumhurbaşkanımızdır aynı zamanda"
    ),
    Soru(
        soruMetni : "Türkiye Cumhuriyeti’nin ilk anayasası hangisidir?",
        secenekler : {
            "A" : "1921",
            "B" : "1924",
            "C" : "1961",
            "D" : "1982",
            "E" : "1910"
        },
        dogruCevap : "B",
        aciklama : "Yeni Türk devletinin ilk anayasası 1924'de kabul edildi.",
        ipucu : "Cumhuriyetten sonraki ilk anayasa :)"

    ),
    Soru(
        soruMetni : "Aşağıdakilerden hangisi Mezopotamya uygarlıklarından biridir?",
        secenekler : {
            "A" : "Hititler",
            "B" : "Frigler",
            "C" : "Sümerler",
            "D" : "Lidyalılar",
            "E" : "Urartular"
        },
        dogruCevap : "C",
        aciklama : "Sümerler, Mezopotamya'nın en eski uygarlıklarındandır.",
        ipucu : "Hz. İbrahim dönemi ile aynı dönemdir"
    ),
    Soru(
        soruMetni : "Babil’in ünlü Asma Bahçeleri hangi hükümdarın dönemine aittir?",
        secenekler : {
            "A" : "Hammurabi",
            "B" : "Nabukadnezar",
            "C" : "Sargon",
            "D" : "Kiron",
            "E" : "Ramses"
        },
        dogruCevap : "B",
        aciklama : "Asma Bahçeleri, II. Nebukadnezar tarafından yaptırılmıştır.",
        ipucu : "Direkt Nabukadnezar diyebiliriz"
    ),
    Soru(
        soruMetni : "İlk yazılı kanunlar hangi devlete aittir?",
        secenekler : {
            "A" : "Asurlar",
            "B" : "Hititler",
            "C" : "Babil",
            "D" : "Mısır",
            "E" : "Urartular"
        },
        dogruCevap : "C",
        aciklama : "Hammurabi Yasaları tarihin ilk yazılı hukukudur.",
        ipucu : "Özellikle depremlerden sonra yasaları çok paylaşılır sosyal medyada"
    ),
    Soru(
        soruMetni : "Türeyiş Destanı hangi Türk :pluluğuna aittir?",
        secenekler : {
            "A" : "Uygurlar",
            "B" : "Göktürkler",
            "C" : "Hunlar",
            "D" : "Avarlar",
            "E" : "Hazarlar"
        },
        dogruCevap : "A",
        aciklama : "Uygur Devleti'ne ait olan bu destan Göktürk Devleti'nin yıkılmasından sonra Türklerin tekrar nasıl ayağa kalktığını anlatır.",
        ipucu : "Kutadgu Bilig'in yazıldığı dildir"
    ),
    Soru(
        soruMetni : "Kavimler Göçü’nün sonuçlarından biri aşağıdakilerden hangisidir?",
        secenekler : {
            "A" : "Haçlı seferlerinin başlaması",
            "B" : "Yeni Çağ’ın başlaması",
            "C" : "Göktürk devleti kurulmuştur",
            "D" : "İlkçağ’ın sona ermesi",
            "E" : "Endülüs Emevi Devleti'nin kurulması"
        },
        dogruCevap : "D",
        aciklama : "İlk Çağ sona ermiş, Orta Çağ başlamıştır. Roma İmpara:rluğu 395'te Ka:lik Batı Roma İmpara:rluğu ve Or:doks Doğu Roma İmpara:rluğu (Bizans) olarak ikiye ayrılmıştır.",
        ipucu : "Çağ değişmiştir"
    ),
    Soru(
        soruMetni : "Budizmi benimseyen ilk Türk devleti hangisidir?",
        secenekler : {
            "A" : "Göktürkler",
            "B" : "Uygurlar",
            "C" : "Hunlar",
            "D" : "Hazarlar",
            "E" : "Avarlar"
        },
        dogruCevap : "B",
        aciklama : "Budizmi benimseyen ilk Türk devleti Uygurlardır",
        ipucu : "Kutadgu Bilig'in yazıldığı dildir"
    ),
    Soru(
        soruMetni : "Türklerin Orta Asya’daki en eski merkezi devleti hangisidir?",
        secenekler : {
            "A" : "Göktürkler",
            "B" : "Uygurlar",
            "C" : "Asya Hun Devleti",
            "D" : "Kırgızlar",
            "E" : "Avarlar"
        },
        dogruCevap : "C",
        aciklama : "Asya Hun Devleti, tarihte bilinen ilk Türk devletidir ve Orta Asya'da yaşayan Türk boylarını bir araya getirerek, siyasî birliği sağlamıştır.",
        ipucu : "Metehan'ın kurduğu devlet olarak bilinir"
    ),
    Soru(
        soruMetni : "Orta Asyada ilk İslam-Türk sentezini oluşturan devlet hangisidir?",
        secenekler : {
            "A" : "Karahanlılar",
            "B" : "Selçuklular",
            "C" : "Gazneliler",
            "D" : "Memlükler",
            "E" : "Harzemşahlar"
        },
        dogruCevap : "A",
        aciklama : "Orta Asya'da kurulan ilk Türk-islam devleti Karahanlılardır.",
        ipucu : "Orta Asya'daki ilk Türk-İslam devleti de diyebiliriz"
    ),
    Soru(
        soruMetni : "Selçuklu Devletinde Divan-ı Arz hangi işlerden sorumludur?",
        secenekler : {
            "A" : "Eğitim",
            "B" : "Ekonomi",
            "C" : "Askerî işler",
            "D" : "Adalet",
            "E" : "Dış politika"
        },
        dogruCevap : "C",
        aciklama : "Selçuklu Devleti'nde askeri işlerden sorumlu Divan-ı Arz'ın başkanına Emir'i Arz ya da Arz'ül Ceyş denirdi.",
        ipucu : "O dönem hep savaş hep savaş :)"
    ),
    Soru(
        soruMetni : "İlk Türk denizcisi olarak kabul edilen kişi kimdir?",
        secenekler : {
            "A" : "Piri Reis",
            "B" : "Barbaros Hayreddin",
            "C" : "Çaka Bey",
            "D" : "Oruç Reis",
            "E" : "Kemal Reis"
        },
        dogruCevap : "C",
        aciklama : "Çaka BeyTürk Beyi, Devlet Adamı, İlk Türk Denizcisi. Çaka Bey, XI. yüzyılın ikinci yarısında Türk tarihinde Anadolu kıyılarında ilk donanmayı kuran Türk denizcisidir.",
        ipucu : "Çakı gibidir kendileri :)"
    ),
    Soru(
        soruMetni : "Aşağıdaki savaşlardan hangisi Türklere Anadolunun kapısını açmıştır?",
        secenekler : {
            "A" : "Malazgirt",
            "B" : "Otlukbeli",
            "C" : "Ankara",
            "D" : "Çaldıran",
            "E" : "Turnadağ"
        },
        dogruCevap : "A",
        aciklama : "1071 Malazgirt meydan muharebesiyle Bizans bu akınları durdurmaya çalışmışsa da başarılı olamamıştır. Malazgirt zaferi ile birlikte Anadolu kapıları Türklere açılmıştır.",
        ipucu : "1071 Sultan alparslan ile açıldı"
    ),
    Soru(
        soruMetni : "Osmanlı’da Defterdar hangi alanın sorumlusudur?",
        secenekler : {
            "A" : "Adalet",
            "B" : "Askeri Yönetim",
            "C" : "Eğitim",
            "D" : "Maliye",
            "E" : "Dış işler"
        },
        dogruCevap : "D",
        aciklama : "Osmanlı'da maliyeden sorumlu kişiye defterdar denilirdi",
        ipucu : "Defterlerin en bilineni veresiye defteridir desem :)"
    ),
    Soru(
        soruMetni : "Kosova Savaşı'nın en önemli sonucu nedir?",
        secenekler : {
            "A" : "İstanbul'un fethi",
            "B" : "Anadolu'nun Türk yurdu olması",
            "C" : "Balkanların Türkleşmesi hızlandı",
            "D" : "Yeniçeri Ocağı kuruldu",
            "E" : "Haçlıların tamamen yok olması"
        },
        dogruCevap : "C",
        aciklama : "Kosova savaşları ile Balkanların Osmanlının elinde kalması kesinleşerek bu :prakların Türkleşmesinin hızlanmasına neden oldu",
        ipucu : "Git dediler gitmeyiz dedik :)"
    ),
    Soru(
        soruMetni : "Küçük Kaynarca Antlaşması Osmanlı’yı hangi devletle yapmıştır?",
        secenekler : {
            "A" : "Avusturya",
            "B" : "Rusya",
            "C" : "İran",
            "D" : "İngiltere",
            "E" : "Fransa"
        },
        dogruCevap : "B",
        aciklama : "Küçük Kaynarca Antlaşması, Osmanlı İmpara:rluğu ile Rusya arasındaki 1768-1774 Osmanlı-Rus Savaşı'nı sona erdiren ve Osmanlı Devleti'nde önemli :prak kayıplarına yol açan antlaşmadır. Güney Dobruca'daki Küçük Kaynarca kasabasında imzalandığından bu adı almıştır.",
        ipucu : "Hep soğuk hep soğuk"
    ),
    Soru(
        soruMetni : "Lale Devri’nin sona ermesine yol açan olay hangisidir?",
        secenekler : {
            "A" : "Kabakçı Mustafa İsyanı",
            "B" : "Celali İsyanları",
            "C" : "Patrona Halil İsyanı",
            "D" : "Yeniçeri İsyanı",
            "E" : "Sırp İsyanı"
        },
        dogruCevap : "C",
        aciklama : "Patrona Halil İsyanı, Osmanlı Devleti'ndeki Lale Devri'nin sonunu getiren ayaklanmadır. Patrona Halil idaresindeki ayaklanma 28 Eylül 1730'da başlayıp günlerce sürmüştür. ",
        ipucu : "Kendini de pek patron sanır :)"
    ),
    Soru(
        soruMetni : "Nizam-ı Cedid ordusunu hangi padişah kurmuştur?",
        secenekler : {
            "A" : "III. Ahmet",
            "B" : "I. Abdülhamit",
            "C" : "III. Selim",
            "D" : "II. Mahmut",
            "E" : "IV. Mustafa"
        },
        dogruCevap : "C",
        aciklama : "Nizâm-ı Cedîd Ordusu, Osmanlı Devleti'nde III.Selim tarafından Nizâm-ı Cedîd (Yeni Düzen) faaliyetleri ile kurulan ordudur.",
        ipucu : "Kabakçı mustafa isyanı ile devrilmiştir"
    ),
    Soru(
        soruMetni : "Tanzimat Fermanı'nın ilan yılı hangisidir?",
        secenekler : {
            "A" : "1829",
            "B" : "1839",
            "C" : "1856",
            "D" : "1876",
            "E" : "1908"
        },
        dogruCevap : "B",
        aciklama : "II. Mahmud'un giriştiği yenilikler dizisinin devamı niteliğinde olan Tanzimat dönemi, bilindiği gibi 3 Kasım 1839'da ilan edilen Gülhane Hatt-ı Hümâyunu ile başlatılmaktadır.",
        ipucu : "1840 - 1 :)"
    ),
    Soru(
        soruMetni : "Balkan Savaşları'nın en önemli nedeni nedir?",
        secenekler : {
            "A" : "Ekonomik kriz",
            "B" : "Milliyetçilik",
            "C" : "Coğrafi keşifler",
            "D" : "Sanayi devrimi",
            "E" : "Dinsel sebepler"
        },
        dogruCevap : "B",
        aciklama : "Fransız ihtilalinin oluşturduğu milliyetçilik akımı Osmanlı :praklarına da sıçramış ve Balkan devletlerinin ayaklanmasına da neden olmuştur.",
        ipucu : "Fransız ihtilali ben devletini doğurmuştur"
    ),
    Soru(
        soruMetni : "I. Dünya Savaşı'nda Osmanlı’nın kazandığı tek cephe hangisidir?",
        secenekler : {
            "A" : "Kanal",
            "B" : "Kafkas",
            "C" : "Suriye-Filistin",
            "D" : "Irak",
            "E" : "Çanakkale"
        },
        dogruCevap : "E",
        aciklama : "Çanakkale cephesi Osmanlıların I. Dünya savaşında kazandığı tek cephedir. Ne yazık ki şıklarda olan diğer cephelerin tamamını kaybetmiştir.",
        ipucu : "Her yıl 18 martta kutlanır"
    ),
    Soru(
        soruMetni : "Mondros Ateşkes Antlaşması hangi yıl imzalandı?",
        secenekler : {
            "A" : "1916",
            "B" : "1917",
            "C" : "1918",
            "D" : "1919",
            "E" : "1920"
        },
        dogruCevap : "C",
        aciklama : "Birinci Dünya Harbinden yenik çıkan Osmanlı Devleti İngiltere ile 30 Ekim 1918'de Mondros Mütarekesini imzalamak zorunda kalmıştır.",
        ipucu : "Birinci Dünya savaşı bitiş tarihi"
    ),
    Soru(
        soruMetni : "Türkiye Cumhuriyetinin ilanı hangi tarihte yapılmıştır?",
        secenekler : {
            "A" : "1922",
            "B" : "1923",
            "C" : "1924",
            "D" : "1925",
            "E" : "1926"
        },
        dogruCevap : "B",
        aciklama : "Türkiye Cumhuriyetin ilanı 29 Ekim 1923'te olmuştur.",
        ipucu : "Buna da ipucu ayıptır :)"
    ),
    Soru(
        soruMetni : "Atatürk’ün ekonomik bağımsızlık ilkesi hangi kongrede belirginleşmiştir?",
        secenekler : {
            "A" : "İzmir İktisat Kongresi",
            "B" : "Sivas İktisat Kongresi",
            "C" : "Amasya İktisat Kongresi",
            "D" : "Erzurum İktisat Kongresi",
            "E" : "Mondros İktisat Kongresi"
        },
        dogruCevap : "A",
        aciklama : "Kazım Karabekir başkanlığında :planan İzmir İktisat kongresinde ekonomik ilkeler ele alınmıştır",
        ipucu : "Egeye kıyısı vardır :)"
    ),
    Soru(
        soruMetni : "Endülüs Emevileri Avrupa’da hangi alanda etki yaratmıştır?",
        secenekler : {
            "A" : "Ticaret",
            "B" : "Haçlı hareketleri",
            "C" : "Bilim ve Kültür",
            "D" : "Tarım",
            "E" : "Savaş taktikleri"
        },
        dogruCevap : "C",
        aciklama : "Bilim ve kültürde Avrupayı etkileyerek özellikle skolastik düşüncenin kırılarak ileride rönesans ve reform hareketlerinin temelini oluşturmuştur.",
        ipucu : "İlim Çin'de olsa dahi alın diyen bir din neyde etkiler :)"
    ),
    Soru(
        soruMetni : "Magna Carta’nın önemi nedir?",
        secenekler : {
            "A" : "Kralın yetkilerini sınırlaması",
            "B" : "İlk anayasa",
            "C" : "Din özgürlüğü",
            "D" : "Kadın hakları",
            "E" : "Krallığı güçlendirmesi"
        },
        dogruCevap : "A",
        aciklama : "Kralın bazı yetkilerinden feragat etmesini, kanunlara uygun davranmasını ve hukukun kralın arzu ve isteklerinden daha üstün olduğunu kabul etmesini zorunlu kılmıştır.",
        ipucu : "Krala sen dur bakalım demişlerdir"
    ),
    Soru(
        soruMetni : "Sanayi Devrimi’nin en büyük etkisi nedir?",
        secenekler : {
            "A" : "Tarımın güçlenmesi",
            "B" : "Köy nüfusunun artması",
            "C" : "Makineleşme",
            "D" : "Haritanın değişmesi",
            "E" : "Kralların güç kaybetmesi"
        },
        dogruCevap : "C",
        aciklama : "Sanayi Devrimi'nin en belirgin etkisi, üretim süreçlerinde makineleşmenin yaygınlaşmasıdır. El işçiliği ve tarıma dayalı üretimden, makine gücüne dayalı seri üretime geçiş, üretim hızını ve verimliliği olağanüstü artırdı.",
        ipucu : "Sanayi varsa makine artar"
    ),
    Soru(
        soruMetni : "1917 Bolşevik Devrimi nerede gerçekleşmiştir?",
        secenekler : {
            "A" : "Almanya",
            "B" : "Fransa",
            "C" : "Rusya",
            "D" : "İtalya",
            "E" : "İngiltere"
        },
        dogruCevap : "C",
        aciklama : "Bolşevik devrimi Rusya'da gerçekleşmiştir ve Çarlık Rusyasının yıkılarak Sovyetlerin kurulmasına neden olmuştur",
        ipucu : "Çarlık yıkılmıştır desem.."
    ),
    Soru(
        soruMetni : "II. Dünya Savaşı hangi olayla başlamıştır?",
        secenekler : {
            "A" : "Pearl Harbor",
            "B" : "Almanya’nın Polonya’yı işgali",
            "C" : "Japonya’nın Çin’e saldırması",
            "D" : "Fransa’nın teslim olması",
            "E" : "Rusya’nın Berlin’e girişi"
        },
        dogruCevap : "B",
        aciklama : "II. Dünya Savaşı, 1 Eylül 1939'da Almanya'nın Polonya'yı işgal etmesiyle başladı. İngiltere ve Fransa bu işgale Almanya'ya savaş ilan ederek karşılık verdi.",
        ipucu : "Almanlardan başka kimin başının altından çıkabilir ki"
    ),
    Soru(
        soruMetni : "Birleşmiş Milletler hangi yılda kuruldu?",
        secenekler : {
            "A" : "1942",
            "B" : "1943",
            "C" : "1944",
            "D" : "1945",
            "E" : "1946"
        },
        dogruCevap : "D",
        aciklama : "Birleşmiş Milletler uluslararası barış ve güvenliği sağlamak, devletler arasında dostane ilişkileri desteklemek, kalkınmayı ve insan haklarını geliştirmek amacıyla 1945 yılında kurulmuştur.",
        ipucu : "2. Dünya savaşı bitiş tarihi"
    ),
    Soru(
        soruMetni : "Avrupa Birliği'nin temeli sayılan antlaşma hangisidir?",
        secenekler : {
            "A" : "Lizbon",
            "B" : "Lozan",
            "C" : "Maastricht",
            "D" : "Schengen",
            "E" : "Berlin"
        },
        dogruCevap : "C",
        aciklama : "Diğer adıyla Avrupa Birliği Antlaşması olarak da bilinen Maastricht Antlaşması, 1 Kasım 1993 tarihinde yürürlüğe girmiştir.",
        ipucu : "Antlaşma Hollanda’daki bir şehirle aynı ismi taşıyor."
    ),
    Soru(
        soruMetni : "İlk modern Olimpiyat Oyunları hangi şehirde yapılmıştır?",
        secenekler : {
            "A" : "Paris",
            "B" : "Londra",
            "C" : "Atina",
            "D" : "Roma",
            "E" : ":kyo"
        },
        dogruCevap : "C",
        aciklama : "Modern Olimpiyatların kurucusu Baron Pierre de Coubertın'dir. İlk Modern Olimpiyatlar ise 1896 yılında Atina'da düzenlendi ve ardından her 4 yılda bir yapılmaya başladı.",
        ipucu : "Antik olimpiyatların da yapıldığı, Yunanistan’ın başkentini düşün."
    ),
    Soru(
        soruMetni : "Dünyadaki ilk kâğıt hangi ülkede üretilmiştir?",
        secenekler : {
            "A" : "Hindistan",
            "B" : "Çin",
            "C" : "İran",
            "D" : "Mısır",
            "E" : "Yunanistan"
        },
        dogruCevap : "B",
        aciklama : "Kâğıda dair en eski kalıntılar Tibet'te bulunsa da milattan önce 2. yüzyıla tarihlendirilen bu kâğıt parçalarının kim tarafından yapıldığı belli değil. Bu nedenle MS 105 yılında kendi kâğıt yapma tekniğini geliştiren Çinli saray görevlisi Ts'ai Lun birçok kaynakta kâğıdın mucidi olarak anılıyor.",
        ipucu : "İpek, barut ve pusula ile de ünlenen uygarlığı düşün."
    ),
    Soru(
        soruMetni : "İstanbul’un en eski adı aşağıdakilerden hangisidir?",
        secenekler : {
            "A" : "Bizans",
            "B" : "Kostantiniyye",
            "C" : "Byzantion",
            "D" : "Dersaadet",
            "E" : "Antakya"
        },
        dogruCevap : "C",
        aciklama : "Yakın Çağ'ın başladığı dönemde İkinci Roma ve Yeni Roma adları ile anılan kent, daha sonra Byzantion ve geç devirlerde Konstantinopolis olarak adlandırılmıştır.",
        ipucu : "Şıklarda hem impara:r adından gelen isim var hem de daha eski, Yunanca kökenli olan."
    ),
    Soru(
        soruMetni : "Ayasofya hangi impara:r döneminde yaptırılmıştır?",
        secenekler : {
            "A" : "Nero",
            "B" : "Augustus",
            "C" : "I. Justinyen",
            "D" : "Konstantin",
            "E" : "Hadrian"
        },
        dogruCevap : "C",
        aciklama : "Bizans İmpara:ru I. Justinianus tarafından 532-537 yılları arasında İstanbul'un tarihî yarımadasındaki eski şehir merkezine inşa ettirilmiş bazilika planlı bir patrik katedrali olup 1453 yılında İstanbul'un Osmanlılar tarafından fethedilmesinden sonra Fatih Sultan Mehmed tarafından camiye dönüştürülmüştür.",
        ipucu : "Bu impara:run adı çoğu kaynakta ‘Justinyen/Justinianus’ olarak geçer."
    ),
    Soru(
        soruMetni : "Hititlerde yazılı antlaşmaların üzerine mühür basan görevli kimdir?",
        secenekler : {
            "A" : "Rahip",
            "B" : "Kral",
            "C" : "Komutan",
            "D" : "Vezir",
            "E" : "Tavananna"
        },
        dogruCevap : "E",
        aciklama : "Tavananna, Hititlerde kraliçedir ve antlaşmalara mühür basardı.",
        ipucu : "Hititlerde kraliçeye verilen özel unvanı hatırla."
    ),
    Soru(
        soruMetni : "Babil’in en ünlü kralı olan Hammurabi hangi alanda tanınmıştır?",
        secenekler : {
            "A" : "Astronomi",
            "B" : "Savaş taktikleri",
            "C" : "Denizcilik",
            "D" : "Kanunlar",
            "E" : "Tıp"
        },
        dogruCevap : "D",
        aciklama : " Hammurabi Kanunları olarak bilinen tarihteki ilk yazılı kanun metni stel üzerine Akkadça yazılmıştır. ",
        ipucu : "“Göze göz, dişe diş” deyince aklına gelen ünlü yasa koyucuyu düşün."
    ),
    Soru(
        soruMetni : "Perslerin ünlü posta ve yol sistemi hangi adla bilinmektedir?",
        secenekler : {
            "A" : "Kraliyet Yolu",
            "B" : "İpek Yolu",
            "C" : "İmpara:r Yolu",
            "D" : "Via Roma",
            "E" : "Kral Seddi"
        },
        dogruCevap : "A",
        aciklama : "Kral Yolu veya tam ismi ile Pers Kral Yolu Pers İmpara:rluğu kralı I. Darius zamanında MÖ 5. yüzyılda onarılmış ve yeniden düzenlenmiş bir antik anayoldur.",
        ipucu : "Adında hem ‘kral’ hem de ‘yol’ geçen seçeneğe odaklan."
    ),
    Soru(
        soruMetni : "Ünlü Mısır Firavunu Tutankhamun’un mezarı hangi vadide bulunmuştur?",
        secenekler : {
            "A" : "Firavun Vadisi",
            "B" : "Teb Vadisi",
            "C" : "Nil Vadisi",
            "D" : "Kutsal Vadi",
            "E" : "Krallar Vadisi"
        },
        dogruCevap : "E",
        aciklama : "Mezarı 1922 yılında Howard Carter tarafından bulunmuştur. Tutankhamun'un mezarı Krallar Vadisi'nde yer almaktadır. Tutankhamun'un mumyası haricinde mezardan çıkarılanlar Kahire müzesinde sergilenmektedir.",
        ipucu : "Mısır firavunlarının çoğunun gömüldüğü ‘kralların’ :plandığı yeri düşün."
    ),
    Soru(
        soruMetni : "Mete Han’ın kurduğu devlet aşağıdakilerden hangisidir?",
        secenekler : {
            "A" : "Göktürkler",
            "B" : "Uygurlar",
            "C" : "Avrupa Hunları",
            "D" : "Asya Hunları",
            "E" : "Avarlar"
        },
        dogruCevap : "D",
        aciklama : "Metehan Asya Hun devletini kurarak Türkleri ilk kez bir bayrak altında :plamıştır.",
        ipucu : "Mete Han, Orta Asya bozkırlarında Türkleri ilk defa tek çatı altında :playan hükümdardır."
    ),
    Soru(
        soruMetni : "Türkiye Selçuklu Devleti'nin kurucusu kimdir?",
        secenekler : {
            "A" : "Süleyman Şah",
            "B" : "Ertuğrul Gazi",
            "C" : "Kutalmış",
            "D" : "Alaaddin Keykubat",
            "E" : "Melikşah"
        },
        dogruCevap : "A",
        aciklama : "Selçuklu Hanedanı'ndan olan Kutalmışoğlu Süleyman Şah, Marmara Bölgesi'ndeki askerî faaliyetleri sonunda İznik'i alarak 1075 yılında Anadolu Selçuklu Devleti'ni kurmuştur.",
        ipucu : "İznik’i alarak Anadolu Selçuklu Devleti’ni kuran, Kutalmışoğlu olan kişiyi hatırla."
    ),
    Soru(
        soruMetni : "Osmanlı’da ilk medrese hangi padişah döneminde açılmıştır?",
        secenekler : {
            "A" : "Osman Bey",
            "B" : "Orhan Bey",
            "C" : "I. Murad",
            "D" : "II. Murad",
            "E" : "Fatih"
        },
        dogruCevap : "B",
        aciklama : "İlk Osmanlı medresesi, İznik'in fethinden sonra İznik'te 1330-31 yılında Orhan Gazi tarafından kurulmuş olan Orhan Gazi Medresesidir.",
        ipucu : "Osman Bey’in oğlu, İznik’i başkent yapan padişahı düşün."
    ),
    Soru(
        soruMetni : "I. Murad hangi savaşta şehit olmuştur?",
        secenekler : {
            "A" : "I. Kosova Savaşı",
            "B" : "Sırpsındığı Savaşı",
            "C" : "Varna Savaşı",
            "D" : "Çirmen Savaşı",
            "E" : "Niğbolu Savaşı"
        },
        dogruCevap : "A",
        aciklama : "I. Kosova Savaşı'nın ardından savaş alanını gezerken Sırp Miloş Obiliç tarafından hançerlenerek şehit edilmiştir.",
        ipucu : "Savaş 1389’da yapıldı ve Osmanlı padişahı savaş alanında şehit edilen ilk hükümdar oldu."
    ),
    Soru(
        soruMetni : "I. Murad hangi savaşta şehit olmuştur?",
        secenekler : {
            "A" : "I. Kosova Savaşı",
            "B" : "Sırpsındığı savaşı",
            "C" : "Varna Savaşı",
            "D" : "Çirmen Savaşı",
            "E" : "Niğbolu Savaşı"
        },
        dogruCevap : "A",
        aciklama : "I. Kosova Savaşının ardından savaş alanını dolaşırken Sırp Miloş Obilic tarafından sırtından hançerlenerek şehit edildi. ",
        ipucu : "Savaş sonrası Sırp Miloş Obiliç tarafından hançerlendiği muharebeyi hatırla."
    ),
    Soru(
        soruMetni : "Fatih Sultan Mehmet’in donanmayı Haliç’e sokmak için kullandığı yöntem hangisidir?",
        secenekler : {
            "A" : "Kuşatma kuleleri",
            "B" : "Deniz köprüsü",
            "C" : "Kara yolundan gemi geçmek",
            "D" : "Altın zinciri kesmen",
            "E" : "Tünel açmak"
        },
        dogruCevap : "C",
        aciklama : "Fatih Sultan Mehmet, Bizans'ın haliçe zincir çekilmesi dolayısıyla gemileri karadan yürüterek haliçe indirdi",
        ipucu : "“Gemileri karadan yürütmek” deyimini hatırlatan şıkkı düşün."
    ),
    Soru(
        soruMetni : "Osmanlı’da tımar sisteminin amacı nedir?",
        secenekler : {
            "A" : "Orduyu beslemek ve üretimi sağlamak",
            "B" : "Dini o:rite kurmak",
            "C" : "Vergi :plamak",
            "D" : "Yeniçeri almak",
            "E" : "Deniz ticaretini geliştirmek"
        },
        dogruCevap : "A",
        aciklama : "Tımar sistemi ile ordunun beslenme ihtiyacı ve üretimi sağlamak",
        ipucu : "Hem tarımsal üretimi hem de sipahilerin geçimini aynı anda sağlayan bir sistemdi."
    ),
    Soru(
        soruMetni : "Çanakkale Savaşı’nda Nusret Mayın Gemisi’nin komutanı kimdir?",
        secenekler : {
            "A" : "Seyit Onbaşı",
            "B" : "Cevat Paşa",
            "C" : "Yüzbaşı :phaneli Hakkı",
            "D" : "Enver Paşa",
            "E" : "Mustafa Kemal"
        },
        dogruCevap : "C",
        aciklama : "Çanakkale Deniz Zaferi'nin kazanılmasında büyük pay sahibi olan Kıdemli Yüzbaşı :phaneli İsmail Hakkı Bey",
        ipucu : "Nusret’in komutanı bir ‘yüzbaşıydı’; Seyit Onbaşı ise :pçu eri idi."
    ),
    Soru(
        soruMetni : "Misak-ı Milli kararları nerede alınmıştır?",
        secenekler : {
            "A" : "Amasya",
            "B" : "Erzurum",
            "C" : "Ankara",
            "D" : "İstanbul",
            "E" : "Sivas"
        },
        dogruCevap : "D",
        aciklama : "İstanbul'da :planan son Meclis-i Mebûsan tarafından 28 Ocak 1920'de oy birliği ile kabul edilmiş ve 17 Şubat'ta kamuoyuna açıklanmıştır.",
        ipucu : "Son Osmanlı Meclis-i Mebusanı’nın :plandığı şehri düşün."
    ),
    Soru(
        soruMetni : "TBMM’nin çıkardığı ilk yasa hangisidir?",
        secenekler : {
            "A" : "Teşkilat-ı Esasiye",
            "B" : "Ağnam Vergisi",
            "C" : "Hıyanet-i Vataniye",
            "D" : "Takrir-i Sükûn",
            "E" : "Medeni Kanun"
        },
        dogruCevap : "B",
        aciklama : "TBMM çıkardığı ilk yasa Ağnam Vergisidir.",
        ipucu : "‘Ağnam’, küçükbaş hayvan (koyun-keçi) vergisi anlamına gelir."
    ),
    Soru(
        soruMetni : "Hindistan’ın bağımsızlığında büyük rol oynayan lider kimdir?",
        secenekler : {
            "A" : "Nehru",
            "B" : "Patel",
            "C" : "Jinnah",
            "D" : "Gandhi",
            "E" : "Tagore"
        },
        dogruCevap : "D",
        aciklama : "Yaptığı tuz yürüyüşü ile Hindistan'ın bağımsızlığını sağlayan kişi Mahatma Gnadhi'dir.",
        ipucu : "Şiddetsiz direniş ve tuz yürüyüşüyle tanınan lideri düşün."
    ),
    Soru(
        soruMetni : "Dünya Sağlık Örgütü (WHO) hangi şehirde kurulmuştur?",
        secenekler : {
            "A" : "Paris",
            "B" : "Londra",
            "C" : "Berlin",
            "D" : "Cenevre",
            "E" : "Viyana"
        },
        dogruCevap : "D",
        aciklama : "Dünya Sağlık Örgütü 1948'de kurulmuş bir Birleşmiş Milletler (BM) uzmanlık kuruluşudur. Merkezi İsviçre'nin Cenevre şehrindedir",
        ipucu : "Birçok uluslararası kuruluşun merkezinin olduğu İsviçre şehrini hatırla."
    ),
    Soru(
        soruMetni : "Orta Çağ’ın sona erdiği tarihsel olay hangisidir?",
        secenekler : {
            "A" : "Rönesans’ın başlaması",
            "B" : "Fransız İhtilali",
            "C" : "İstanbul’un Fethi",
            "D" : "Reform Hareketleri",
            "E" : "Coğrafi Keşifler"
        },
        dogruCevap : "C",
        aciklama : "Fatih Sultan Mehmet'in İstanbul'u fethi ile Orta Çağ sona ermiş olup Yeni Çağ başlamıştır. Bazı Avrupa ülkelerinde ise Orta Çağın bitişi Coğrafi keşifler iledir diye anlatılır.",
        ipucu : "Avrupa tarih kitaplarında, yeni ticaret yollarının bulunması çağ değişiminin simgesi kabul edilir."
    ),
    Soru(
        soruMetni : "Dünyanın en eski yazılı destanlarından biri olan Gılgamış Destanı hangi uygarlığa aittir?",
        secenekler : {
            "A" : "Roma",
            "B" : "Mısır",
            "C" : "Hitit",
            "D" : "Sümer",
            "E" : "Pers"
        },
        dogruCevap : "D",
        aciklama : "Sümer şehir devleti Uruk'un tarihî kralı, antik Mezopotamya mi:lojisinin önemli bir kahramanı ve MÖ 2. binyılın sonlarında Akadca yazılan epik şiir Gılgamış Destanı'nın protagonistidir.",
        ipucu : "Mezopotamya’da çivi yazısını ilk kullanan uygarlığı hatırla."
    ),
    Soru(
        soruMetni : "İlk metal parayı basan uygarlık hangisidir?",
        secenekler : {
            "A" : "Sümerler",
            "B" : "Asurlar",
            "C" : "Hititler",
            "D" : "Lidyalılar",
            "E" : "Persler"
        },
        dogruCevap : "D",
        aciklama : "Lidyalılar ticarette devrim yaparak ilk madeni parayı bastı.",
        ipucu : "Ege Bölgesi’nde, Sardes başkentli ticaretçi bir uygarlık düşün."
    ),
    Soru(
        soruMetni : "Çin’de ilk impara:rluk hangi hanedan döneminde kurulmuştur?",
        secenekler : {
            "A" : "Han",
            "B" : "Zhou",
            "C" : "Ming",
            "D" : "Qin",
            "E" : "Tang"
        },
        dogruCevap : "D",
        aciklama : "Batıda yer alan Qin devleti MÖ 300'lerden itibaren küçük devletleri fethederek ve sınırlarını güneye genişleterek MÖ 221'de tüm Çin'i birleştirdi ve Qin Hanedanı kuruldu. Qin Hanedanı'nın kurulmasıyla Çin'de impara:rluklar dönemi başladı.",
        ipucu : "Adı, ‘Çin/China’ sözcüğünün kökeni kabul edilen hanedanı düşün."
    ),
    Soru(
        soruMetni : "Agora hangi uygarlığa ait bir kavramdır?",
        secenekler : {
            "A" : "Pers",
            "B" : "Roma",
            "C" : "Hitit",
            "D" : "Asur",
            "E" : "Antik Yunan"
        },
        dogruCevap : "E",
        aciklama : "Yunan klasik çağında, bir sitenin yönetim, siyasa ve ticaret işlerini görüşmek üzere yurttaşların :plandığı kent alanı demektir.",
        ipucu : "Polislerde halkın :plandığı, Antik Yunan şehir meydanını ifade eder."
    ),
    Soru(
        soruMetni : "Roma İmpara:rluğu’nun resmi dini Hristiyanlık hangi impara:r döneminde olmuştur?",
        secenekler : {
            "A" : "Nero",
            "B" : "Hadrian",
            "C" : "Augustus",
            "D" : "Theodosius",
            "E" : "Trajan"
        },
        dogruCevap : "D",
        aciklama : "Konstantin'in 313 Milan Fermanı ile Roma İmpara:rluğu'nda serbest bir din olma hakkını kazanan Hristiyanlık, 395 yılında İmpara:r Theodosius tarafından Roma'nın yegâne dini olarak ilân edilmiştir.",
        ipucu : "Milan Fermanı’nı çıkaran Konstantin değil, resmi din ilanını yapan impara:ru düşün."
    ),
    Soru(
        soruMetni : "Macaristan’ın Osmanlı hâkimiyetine girmesini sağlayan savaş hangisidir?",
        secenekler : {
            "A" : "Varna",
            "B" : "Niğbolu",
            "C" : "Ridaniye",
            "D" : "Mohaç",
            "E" : "Otlukbeli"
        },
        dogruCevap : "D",
        aciklama : "1526 Mohaç savaşı sonrasında Macaristan, Osmanlı hakimiyetine girmiştir.",
        ipucu : "“2 saat süren meydan savaşı” denince akla gelen, Kanuni dönemindeki savaşı hatırla."
    ),
    Soru(
        soruMetni : "Osmanlı’da Kafes Usulü hangi amacı taşırdı?",
        secenekler : {
            "A" : "Yeniçeri alımı",
            "B" : "Vergi düzeni",
            "C" : "Sarayın güvenliği",
            "D" : "Şehzadeleri korumak ve taht kavgalarını önlemek",
            "E" : "Donanmayı güçlendirmek"
        },
        dogruCevap : "D",
        aciklama : "Kafes Usulü ile amaç Osmanlı Şehzadeleri arasındaki taht kavgalarını ve şehzadelerin birbirlerini bu uğurda öldürmelerini engellemekti.",
        ipucu : "Şehzadeleri saray içinde gözaltında tutmaya yönelik bir uygulamaydı."
    ),
    Soru(
        soruMetni : "Osmanlı Devleti’nde ilk şeyhülislam kimdir?",
        secenekler : {
            "A" : "Ebu Suud Efendi",
            "B" : "Molla Gürani",
            "C" : "Molla Fenari",
            "D" : "Kadızade",
            "E" : "Taşköprülüzade"
        },
        dogruCevap : "C",
        aciklama : "İlk şeyhülislam, Molla Fenârî olup, bu ünvan kendisine 1424'te verilmiştir.",
        ipucu : "Fatih’ten önceki dönemde yaşamış, ‘Molla’ unvanlı fakihtir."
    ),
    Soru(
        soruMetni : "İlk Osmanlı mineli çiniciliği hangi şehirde gelişmiştir?",
        secenekler : {
            "A" : "Bursa",
            "B" : "İznik",
            "C" : "Konya",
            "D" : "Kütahya",
            "E" : "Edirne"
        },
        dogruCevap : "B",
        aciklama : "Osmanlıda mineli çinicilik İznik'te gelişme göstermiştir.",
        ipucu : "Yeşil ve mavi :nlu ünlü Osmanlı çinileriyle meşhur Marmara şehrini hatırla."
    ),
    Soru(
        soruMetni : "Sened-i İttifak hangi padişah döneminde imzalanmıştır?",
        secenekler : {
            "A" : "II. Mahmut",
            "B" : "III. Selim",
            "C" : "I. Abdülhamit",
            "D" : "II. Abdülhamit",
            "E" : "III. Ahmed"
        },
        dogruCevap : "A",
        aciklama : "Sened-i İttifak, 1808 yılında II. Mahmud döneminde, merkezî o:rite ile taşra ayanları arasında imzalanmış bir belgedir.",
        ipucu : "Yeniçeri Ocağı’nı kaldıran padişahın dönemine denk gelir."
    ),
    Soru(
        soruMetni : "Osmanlı’da modern ordunun temeli sayılan Asakir-i Mansure-i Muhammediye hangi padişah tarafından kurulmuştur?",
        secenekler : {
            "A" : "I. Süleyman",
            "B" : "III. Selim",
            "C" : "II. Mahmut",
            "D" : "I. Abdülmecid",
            "E" : "II. Abdülhamid"
        },
        dogruCevap : "C",
        aciklama : "II. Mahmut, Yeniçeri ocağını kaldırarak Asakir-i Mansure-i Muhammediye'yi kurmuştur",
        ipucu : "“Vaka-i Hayriye” olayıyla Yeniçeri Ocağı’nı kaldıran padişahı düşün."
    ),
    Soru(
        soruMetni : "Tanzimat Fermanı hangi sadrazam tarafından hazırlanmıştır?",
        secenekler : {
            "A" : "Mustafa Reşid Paşa",
            "B" : "Keçecizade Fuat Paşa",
            "C" : "Said Paşa",
            "D" : "Ali Paşa",
            "E" : "Mithat Paşa"
        },
        dogruCevap : "A",
        aciklama : "mustafa reşit paşa tarafından hazırlanmıştır, maalesef bu dönemde kendilerine eskisine göre hayal sayılabilecek haklar tanınan türk halkının aklında tanzimata ilişkin kalan temel fikir: artık gavura gavur denmeyecek olmuştur.",
        ipucu : "Gülhane Hatt-ı Hümayunu’nu İlan eden, Paris elçiliği de yapmış sadrazamı hatırla."
    ),
    Soru(
        soruMetni : "Kırım Savaşı’nda Osmanlı Devleti’nin yanında savaşan ülkelerden biri hangisidir?",
        secenekler : {
            "A" : "Rusya",
            "B" : "Avusturya",
            "C" : "isviçre",
            "D" : "İngiltere",
            "E" : "Bulgaristan"
        },
        dogruCevap : "D",
        aciklama : "1853-1856 yılları arasında Rusya'ya karşı Osmanlı Devleti'nin yanında yer alan devletler; savaşa bizzat katılan İngiltere, Fransa ve Piyomente ile diplomatik olarak destek veren Avusturya ve Prusya'dır.",
        ipucu : "Aynı zamanda deniz gücüyle meşhur bir ada devletidir."
    ),
    Soru(
        soruMetni : "Mondros Ateşkes Antlaşması'nın maddeleri arasında hangisi yoktur?",
        secenekler : {
            "A" : "Limanların denetlenmesi",
            "B" : "Ordunun terhisi",
            "C" : "Silahların :planması",
            "D" : "Kapitülasyonların kaldırılması",
            "E" : "Stratejik yerlerin gerekli görüldüğünde işgali"
        },
        dogruCevap : "D",
        aciklama : "Kapitülasyonların kaldırılması kazanan devletlerin çıkarlarına uymadığı için böyle bir madde konulmamıştır.",
        ipucu : "İtilaf Devletleri Osmanlı üzerindeki ekonomik ayrıcalıklarını kaybetmek istemezdi."
    ),
    Soru(
        soruMetni : "Kuvay-i Milliye birliklerinin başlıca özelliği nedir?",
        secenekler : {
            "A" : "Düzenli ordu olması",
            "B" : "Tamamen Balkan kökenli olması",
            "C" : "Gönüllü halk direnişinden oluşması",
            "D" : "Donanma birlikleri olması",
            "E" : "Askeri eğitim almamış olması"
        },
        dogruCevap : "C",
        aciklama : "Kuvay-i Milliye birlikleri Milli mücadele amaçlı halk tarafından gönüllü olarak oluşan birliklerdir.",
        ipucu : "Bu birlikler düzenli ordu değil, işgale karşı yerel direniş güçleriydi."
    ),
    Soru(
        soruMetni : "Amasya Görüşmeleri’nde İstanbul Hükümeti’ni kim temsil etmiştir?",
        secenekler : {
            "A" : "Kazım Karabekir",
            "B" : "Rauf Orbay",
            "C" : "Ali Fuat Cebesoy",
            "D" : "Salih Paşa",
            "E" : "Fevzi Çakmak"
        },
        dogruCevap : "D",
        aciklama : "Mustafa Kemal Paşa'nın başkanlığındaki Heyet-i Temsiliye ile İstanbul Hükûmeti temsilcisi Bahriye Nazırı Salih Paşa arasında yapılan Amasya Görüşmeleri, millet iradesine dayalı yeni bir düzenin ilk resmî ifadesi oldu.",
        ipucu : "Bahriye Nazırı (Denizcilik bakanı) olarak görevlendirilen paşayı hatırla."
    ),
    Soru(
        soruMetni : "Soğuk Savaş’ın simgesi olarak kabul edilen yapı hangisidir?",
        secenekler : {
            "A" : "Kremlin Sarayı",
            "B" : "Eiffel Kulesi",
            "C" : "Big Ben",
            "D" : "Berlin Duvarı",
            "E" : "Beyaz Saray"
        },
        dogruCevap : "D",
        aciklama : "Almanyayı Doğu ve Batı olarak ikiye ayıran Berlin Duvarı Soğuk savaşın simgesi olarak kabul edilmiştir.",
        ipucu : "Doğu ve Batı Almanya’yı onlarca yıl ayıran be:n engeli düşün."
    ),
    Soru(
        soruMetni : "Osmanlı’nın Akdeniz’deki en büyük deniz zaferi hangisidir?",
        secenekler : {
            "A" : "Navarin",
            "B" : "Çeşme",
            "C" : "Preveze",
            "D" : "İnebahtı",
            "E" : "Sakız"
        },
        dogruCevap : "C",
        aciklama : "Preveze Deniz Zaferi, büyük bir şeref ve gurur abidesi olarak Türk denizcilerine ışık tutmakta ve zaferin kazanıldığı 27 Eylül günü her yıl Deniz Kuvvetleri Günü olarak coşku ve heyecanla kutlanmaktadır.",
        ipucu : "Barbaros Hayreddin Paşa’nın komuta ettiği büyük deniz zaferini hatırla."
    ),
    Soru(
        soruMetni : "Anadolu Selçuklu Devleti’nin yıkılma sürecini hızlandıran savaş hangisidir?",
        secenekler : {
            "A" : "Miryokefalon Savaşı",
            "B" : "Malazgirt Savaşı",
            "C" : "Otlukbeli Savaşı",
            "D" : "Kösedağ Savaşı",
            "E" : "Mohaç Savaşı"
        },
        dogruCevap : "D",
        aciklama : "Kösedağ Muharebesi, 3 Temmuz 1243 tarihinde Anadolu Selçuklu Devleti ile Moğollar arasında gerçekleşen ve Selçuklu Devleti'nin yenilip Moğol tâbiiyetine girmesiyle sonuçlanan muharebedir.",
        ipucu : "Moğollar karşısında alınan ağır yenilgiyle Anadolu’da o:rite bozulmuştur."
    ),
    Soru(
        soruMetni : "Osmanlı'da ilk matbaa hangi padişah döneminde kurulmuştur?",
        secenekler : {
            "A" : "III. Selim",
            "B" : "III. Ahmed",
            "C" : "II. Mahmut",
            "D" : "II. Abdülhamit",
            "E" : "I. Mahmut"
        },
        dogruCevap : "B",
        aciklama : "Kuruluşu III. Ahmed döneminde gerçekleşmiştir.",
        ipucu : "Lale Devri’nin padişahı döneminde İbrahim Müteferrika’nın matbaası açılmıştır."
    ),
    Soru(
        soruMetni : "Darülfünun hangi yıl kapatılarak yerine İstanbul Üniversitesi açılmıştır??",
        secenekler : {
            "A" : "1928",
            "B" : "1930",
            "C" : "1933",
            "D" : "1935",
            "E" : "1937"
        },
        dogruCevap : "C",
        aciklama : "Türkiye Büyük Millet Meclisi tarafından alınan kararla, 31 Temmuz 1933'te kapatılan Darülfünun'un yerine 1 Ağus:s 1933'te İstanbul Üniversitesi kuruldu.",
        ipucu : "Cumhuriyet’in ilk üniversite reformu, 1930’lu yılların başında yapılmıştır."
    ),
    Soru(
        soruMetni : "Kurtuluş Savaşı’nda Ankara’nın başkent ilan edilmesinin temel nedeni nedir?",
        secenekler : {
            "A" : "Ekonomik merkez olması",
            "B" : "Liman şehri olması",
            "C" : "İşgal tehlikesinin az olması",
            "D" : "Daha kalabalık olması",
            "E" : "Yaşam koşullarının iyi olması"
        },
        dogruCevap : "C",
        aciklama : "Ankara'nın merkezde olması denizden uzak iç kısımda kalması ve işgale uğrama ihtimalinin daha az olması nedeniyle tercih edilmiştir.",
        ipucu : "İç kesimde, cephelere yakın ve güvenli bir karargâh şehri olması tercih sebebiydi."
    ),
    Soru(
        soruMetni : "Türkiye’nin ilk nüfus sayımı hangi yılda yapılmıştır?",
        secenekler : {
            "A" : "1923",
            "B" : "1925",
            "C" : "1927",
            "D" : "1932",
            "E" : "1935"
        },
        dogruCevap : "C",
        aciklama : "Cumhuriyet Dönemi'nin ilk nüfus sayımı 1927 yılında yapıldı",
        ipucu : "Cumhuriyet’in ilanından birkaç yıl sonra, tek dereceli seçim sistemine geçiş öncesinde yapıldı."
    ),
    Soru(
        soruMetni : "TBMM’nin ilk açılışında geçici başkan kimdi?",
        secenekler : {
            "A" : "İsmet Paşa",
            "B" : "Ali Fuat Paşa",
            "C" : "Fevzi Paşa",
            "D" : "Şerif Bey",
            "E" : "Rauf Bey"
        },
        dogruCevap : "D",
        aciklama : "Türkiye Büyük Millet Meclisi'nin ilk açılış konuşmasını, Mehmet Şerif Bey gerçekleştirdi. TBMM'nin bir geleneği olarak, Meclis konuşmasını, Meclis'in en yaşlı üyesi yapar. O dönemde Sinop Mebusu 1845 doğumlu olan Mehmet Şerif Bey, Meclis'in en yaşlı üyesi idi.",
        ipucu : "En yaşlı üye olması sebebiyle açılış konuşmasını yapan Sinop mebusunu hatırla."
    ),
    Soru(
        soruMetni : "İlk Türk uydusu Türksat 1B hangi yıl uzaya gönderilmiştir?",
        secenekler : {
            "A" : "1988",
            "B" : "1990",
            "C" : "1992",
            "D" : "1994",
            "E" : "1998"
        },
        dogruCevap : "D",
        aciklama : "Türksat 1B, 1994 ile 2006 yıllarında 12 yıl hizmet verdi ve Türkiye için uydu ve uzay teknolojileri açısından milat oldu.",
        ipucu : "1990’ların ortasında, özel televizyonların yaygınlaştığı döneme denk gelir."
    ),
    Soru(
        soruMetni : "Göbekli Tepe hangi il sınırları içindedir?",
        secenekler : {
            "A" : "Mardin",
            "B" : "Diyarbakır",
            "C" : "Gaziantep",
            "D" : "Şanlıurfa",
            "E" : "Adıyaman"
        },
        dogruCevap : "D",
        aciklama : "Göbeklitepe Arkeolojik Alanı, Şanlıurfa kent merkezinin 18 kilometre kuzeydoğusunda, Örencik Köyü yakınlarındadır.",
        ipucu : "Balıklıgöl’üyle meşhur peygamberler şehrini düşün."
    ),
    Soru(
        soruMetni : "Hitit Devleti’nin başkenti aşağıdakilerden hangisidir?",
        secenekler : {
            "A" : "Ninova",
            "B" : "Ur",
            "C" : "Gordion",
            "D" : "Hattuşa",
            "E" : "Babil"
        },
        dogruCevap : "D",
        aciklama : "Hititlerin başkenti, günümüzde Çorum yakınlarındaki Hattuşa’dır.",
        ipucu : "Bugün Çorum-Boğazkale civarında kalıntıları bulunan antik başkenti hatırla."
    ),
    Soru(
        soruMetni : "Lidyalıların başkenti neresidir?",
        secenekler : {
            "A" : "Sardes",
            "B" : "Efes",
            "C" : "Truva",
            "D" : "Milet",
            "E" : "Bergama"
        },
        dogruCevap : "A",
        aciklama : "Sardes, Lidya Devleti’nin başkentidir.",
        ipucu : "Bugün Manisa-Salihli civarında yer alan antik şehri düşün."
    ),
    Soru(
        soruMetni : "On İki Levha Kanunları hangi uygarlığa aittir?",
        secenekler : {
            "A" : "Antik Yunan",
            "B" : "Pers",
            "C" : "Mısır",
            "D" : "Roma",
            "E" : "Fenike"
        },
        dogruCevap : "D",
        aciklama : "Roma’da yazılı ilk kanunlar On İki Levha Kanunları’dır.",
        ipucu : "Forum ve sena: gibi kurumları olan cumhuriyet dönemine ait kanunları düşün."
    ),
    Soru(
        soruMetni : "Türklerin İslamiyet’i kitleler hâlinde yaygın olarak benimsediği savaş hangisiyle ilişkilendirilir?",
        secenekler : {
            "A" : "Malazgirt",
            "B" : "Bedir",
            "C" : "Hendek",
            "D" : "Talas",
            "E" : "Yermük"
        },
        dogruCevap : "D",
        aciklama : "751 Talas Savaşı, Türklerin Müslümanlarla yakınlaşmasını hızlandırmıştır.",
        ipucu : "Türkler ile Abbasi ordularının Çinlilere karşı birlikte savaşmasıyla bilinen muharebeyi hatırla."
    ),

    Soru(
        soruMetni : "Kutadgu Bilig hangi Türk devletinde yazılmıştır?",
        secenekler : {
            "A" : "Göktürkler",
            "B" : "Uygurlar",
            "C" : "Selçuklular",
            "D" : "Karahanlılar",
            "E" : "Harzemşahlar"
        },
        dogruCevap : "D",
        aciklama : "Kutadgu Bilig, Yusuf Has Hacip tarafından Karahanlı döneminde kaleme alınmıştır.",
        ipucu : "Yusuf Has Hacip, Doğu Türkistan merkezli ilk Müslüman Türk devletinin sarayında bu eseri yazmıştır."
    ),
    Soru(
        soruMetni : "Nizamülmülk aşağıdaki alanlardan hangisinde ün kazanmıştır?",
        secenekler : {
            "A" : "Askerlik",
            "B" : "Denizcilik",
            "C" : "Astronomi",
            "D" : "Devlet yönetimi / vezirlik",
            "E" : "Mimarlık"
        },
        dogruCevap : "D",
        aciklama : "Nizamülmülk, Büyük Selçukluların ünlü veziri ve Siyasetname’nin yazarıdır.",
        ipucu : "Siyasetnâme adlı eseriyle devlet idaresi alanında tanınmıştır."
    ),
    Soru(
        soruMetni : "Osmanlı’da ilk büyük Haçlı zaferi aşağıdakilerden hangisidir?",
        secenekler : {
            "A" : "Varna",
            "B" : "Niğbolu",
            "C" : "Kosova",
            "D" : "Sırpsındığı",
            "E" : "Çirmen"
        },
        dogruCevap : "D",
        aciklama : "Sırpsındığı Savaşı (1364), Osmanlı’nın ilk büyük Haçlı zaferidir.",
        ipucu : "Meriç Nehri kıyısında, I. Murad döneminde kazanılan ilk Haçlı bozgununu hatırla."
    ),
    Soru(
        soruMetni : "Osmanlı’da ilk kez halifelik unvanını resmen kullanan padişah kimdir?",
        secenekler : {
            "A" : "Fatih Sultan Mehmet",
            "B" : "II. Bayezid",
            "C" : "Kanuni Sultan Süleyman",
            "D" : "Yavuz Sultan Selim",
            "E" : "II. Mahmut"
        },
        dogruCevap : "D",
        aciklama : "Halifelik, Memlüklerden sonra Yavuz döneminde Osmanlı’ya geçti.",
        ipucu : "Mercidabık ve Ridaniye seferleriyle Mısır’ı alan padişahı düşün."
    ),
    Soru(
        soruMetni : "İlk altın para'yı bastıran Osmanlı padişahı kimdir?",
        secenekler : {
            "A" : "Orhan Bey",
            "B" : "I. Murad",
            "C" : "Yıldırım Bayezid",
            "D" : "Fatih Sultan Mehmet",
            "E" : "II. Murad"
        },
        dogruCevap : "D",
        aciklama : "Osmanlı Devleti'nde ilk altın para, yani sultani altını, Fatih Sultan Mehmed döneminde, 1460 yılında (Hicri 865) bastırılmıştır",
        ipucu : "İstanbul’u fetheden padişah döneminde ‘sultani’ denilen altın basılmıştır."
    ),
    Soru(
        soruMetni : "Kanuni Sultan Süleyman'ın Avrupa’da bilinen lakabı aşağıdakilerden hangisidir?",
        secenekler : {
            "A" : "The Wise",
            "B" : "The Great",
            "C" : "The Terrible",
            "D" : "The Magnificent",
            "E" : "The Just"
        },
        dogruCevap : "D",
        aciklama : "Batı’da Kanuni Muhteşem Süleyman olarak bilinir.",
        ipucu : "Avrupa kaynaklarında ‘Muhteşem’ anlamına gelen unvanla anılır."
    ),
    Soru(
        soruMetni : "Preveze Deniz Zaferi hangi komutanın önderliğinde kazanılmıştır?",
        secenekler : {
            "A" : "Piri Reis",
            "B" : "Oruç Reis",
            "C" : "Kemal Reis",
            "D" : "Barbaros Hayreddin Paşa",
            "E" : "Turgut Reis"
        },
        dogruCevap : "D",
        aciklama : "Preveze, Barbaros’un Akdeniz’de üstünlüğü sağladığı savaştır (1538).",
        ipucu : "Osmanlı donanmasının başındaki ünlü kaptan-ı deryayı düşün."
    ),
    Soru(
        soruMetni : "Osmanlı’da ilk kez denge politikası en belirgin hangi yüzyılda uygulanmaya başlanmıştır?",
        secenekler : {
            "A" : "15. yüzyıl",
            "B" : "16. yüzyıl",
            "C" : "17. yüzyıl",
            "D" : "18. yüzyıl",
            "E" : "19. yüzyıl"
        },
        dogruCevap : "E",
        aciklama : "Osmanlı İmpara:rluğu'nun 19. ve 20. yüzyılda Avrupa devletlerinin arasındaki çıkar çatışmalarından yararlanarak varlığını devam ettirme politikasına denge politikası denir.",
        ipucu : "“Şark Meselesi”nin gündemde olduğu ve Avrupa devletleri arasında siyaset izlenen yüzyılı düşün."
    ),
    Soru(
        soruMetni : "Osmanlı’da Islahat Fermanı’nın ilan edilme amacı aşağıdakilerden hangisine daha çok yöneliktir?",
        secenekler : {
            "A" : "Saltanatı güçlendirmek",
            "B" : "Tımar sistemini geri getirmek",
            "C" : "Yeniçerileri güçlendirmek",
            "D" : "Avrupa devletlerinin iç işlerimize karışmasını engellemek",
            "E" : "Halifeliği pekiştirmek"
        },
        dogruCevap : "D",
        aciklama : "Avrupalılar azınlıkları bahane ederek iç işlerimize karışmasını engellemek amacıyla Islahat fermanında gayrimüslimlere geniş haklar verilerek bu durumun engellenmesi düşünülmüştür.",
        ipucu : "Gayrimüslimlere yeni haklar verilerek özellikle azınlık bahanesiyle yapılan baskıları azaltma hedeflenmiştir."
    ),
    Soru(
        soruMetni : "I. Dünya Savaşı’na giren Osmanlı Devleti hangi blokta yer almıştır?",
        secenekler : {
            "A" : "Tarafsız",
            "B" : "İtilaf Devletleri",
            "C" : "Milletler Cemiyeti",
            "D" : "Bağımsız Cephe",
            "E" : "İttifak Devletleri"
        },
        dogruCevap : "E",
        aciklama : "Almanya, Avusturya-Macaristan ve Osmanlı; İttifak Bloku’ndadır.",
        ipucu : "Almanya ve Avusturya-Macaristan ile aynı grupta yer almıştır."
    ),
    Soru(
        soruMetni : "Milli Mücadele’de yayımlanan İrade-i Milliye gazetesi nerede çıkarılmıştır?",
        secenekler : {
            "A" : "Ankara",
            "B" : "İstanbul",
            "C" : "Sivas",
            "D" : "Erzurum",
            "E" : "İzmir"
        },
        dogruCevap : "C",
        aciklama : "Anadolu'da başlayan kurtuluş hareketinin yayın organı olan İrade-i Milliye Mustafa Kemal'in çalışmaları sonucunda Sivas'ta çıkmıştır.",
        ipucu : "Kongre kararlarının alındığı, Anadolu’nun ortasındaki şehirde çıkarılmıştır."
    ),
    Soru(
        soruMetni : "Kore Savaşı’ndan sonra Türkiye hangi savunma örgütüne üye olmuştur?",
        secenekler : {
            "A" : "Varşova Paktı",
            "B" : "CEN:",
            "C" : "SEA:",
            "D" : "NA:",
            "E" : "Birleşmiş Milletler"
        },
        dogruCevap : "D",
        aciklama : "Türkiye 1952’de NA:’ya katılmıştır.",
        ipucu : "Batı Bloku’nun askeri savunma paktına katılım sağlanmıştır."
    ),
    Soru(
        soruMetni : "Türkiye’de ilk televizyon yayını ilk kez nerede yapılmıştır?",
        secenekler : {
            "A" : "Orta Doğu Teknik Üniversitesi",
            "B" : "İstanbul Teknik Üniversitesi",
            "C" : "Yıldız Teknik Üniversitesi",
            "D" : "Karadeniz Teknik Üniversitesi",
            "E" : "Boğaziçi Üniversitesi"
        },
        dogruCevap : "B",
        aciklama : "Türkiye'de televizyon yayınları ilk kez İstanbul Teknik Üniversitesi tarafından 9 Temmuz 1952 günü başlatıldı.",
        ipucu : "1950’lerde İstanbul’da bir teknik üniversitenin deneme yayınıyla başlamıştır."
    ),
    Soru(
        soruMetni : "İstanbul, Avrupa Kültür Başkenti ünvanını hangi yılda almıştır?",
        secenekler : {
            "A" : "2008",
            "B" : "2009",
            "C" : "2010",
            "D" : "2011",
            "E" : "2012"
        },
        dogruCevap : "C",
        aciklama : "2010 yılında İstanbul, Avrupa Kültür Başkenti ilan edilmiştir.",
        ipucu : "2000’lerin ilk on yılının sonunda, ‘2010’ projeleriyle hatırlanır."
    ),
    Soru(
        soruMetni : "Güneş Dil Teorisi ve Türk Tarih Tezi hangi lider döneminde ortaya atılmıştır?",
        secenekler : {
            "A" : "İsmet İnönü",
            "B" : "Celal Bayar",
            "C" : "Adnan Menderes",
            "D" : "Mustafa Kemal Atatürk",
            "E" : "Süleyman Demirel"
        },
        dogruCevap : "D",
        aciklama : "Güneş Dil Teorisi, Türkçenin dünya tarihindeki ilk dillerden biri olduğunu savunan sözdebilimsel ve sözdedilbilimsel bir teoridir. Teori, 1930'lu yıllarda Mustafa Kemal Atatürk tarafından desteklendi ve bizzat geliştirildi, ancak dilbilimciler tarafından kabul görmedi ve kısa sürede önemini yitirdi.",
        ipucu : "1930’lu yıllarda dil ve tarih alanındaki çalışmaları destekleyen Cumhuriyet liderini hatırla."
    ),
    Soru(
        soruMetni : "Osmanlı’da ilk nüfus sayımı hangi padişah döneminde yapılmıştır?",
        secenekler : {
            "A" : "III. Selim",
            "B" : "II. Mahmut",
            "C" : "I. Abdülmecid",
            "D" : "II. Abdülhamit",
            "E" : "V. Murat"
        },
        dogruCevap : "B",
        aciklama : "II. Mahmut döneminde askeri ve vergi amacıyla ilk nüfus sayımı yapılmıştır.",
        ipucu : "Yeniçeri Ocağı’nı kaldıran ve birçok modernleşme yapan padişah döneminde yapılmıştır."
    ),
    Soru(
        soruMetni : "Osmanlı’da ilk posta teşkilatı hangi padişah zamanında kurulmuştur?",
        secenekler : {
            "A" : "I. Abdülmecid",
            "B" : "II. Mahmut",
            "C" : "II. Abdülhamit",
            "D" : "III. Selim",
            "E" : "V. Murat"
        },
        dogruCevap : "B",
        aciklama : "1840’ta posta nezareti I. Abdülmecid döneminde kurulmuştur.",
        ipucu : "19. yüzyılın başlarında, Tanzimat’a giden reform sürecinde posta işleri düzenlenmiştir."
    ),
    Soru(
        soruMetni : "Osmanlı'da vakıf sisteminin temel amacı aşağıdakilerden hangisidir?",
        secenekler : {
            "A" : "Sadece cami inşa etmek",
            "B" : "Padişahı zenginleştirmek",
            "C" : "Halktan vergi :plamak",
            "D" : "Orduyu beslemek",
            "E" : "Sosyal ve hayrî hizmetleri finanse etmek"
        },
        dogruCevap : "E",
        aciklama : "Vakıflar; eğitim, sağlık, imar gibi alanlara destek olurdu.",
        ipucu : "Yol, köprü, imaret, medrese gibi hizmetlerin masrafını karşılayan hayır kurumlarını düşün."
    ),
    Soru(
        soruMetni : "Seyahatnâme adlı eserin yazarı aşağıdakilerden hangisidir?",
        secenekler : {
            "A" : "Katip Çelebi",
            "B" : "Ahmet Cevdet Paşa",
            "C" : "Naima",
            "D" : "Evliya Çelebi",
            "E" : "Piri Reis"
        },
        dogruCevap : "D",
        aciklama : "Evliya Çelebi, 10 ciltlik Seyahatnâme’siyle ünlüdür.",
        ipucu : "Rüyasında Peygamber’e “Şefaat ya Resulallah” yerine “Seyahat ya Resulallah” dediği rivayet edilen kişiyi düşün."
    ),
    Soru(
        soruMetni : "Sümerlerde tapınaklara verilen ad aşağıdakilerden hangisidir?",
        secenekler : {
            "A" : "Agora",
            "B" : "Forum",
            "C" : "Pagoda",
            "D" : "Ziggurat",
            "E" : "Stupa"
        },
        dogruCevap : "D",
        aciklama : "Zigguratlar tapınak + gözlemevi + yönetim merkezi olarak kullanılırdı.",
        ipucu : "Basamaklı piramit şeklindeki çok katlı Mezopotamya tapınaklarını hatırla."
    ),
    Soru(
        soruMetni : "Antik Mısır’da yazı sistemi hangisidir?",
        secenekler : {
            "A" : "Çivi yazısı",
            "B" : "Fenike alfabesi",
            "C" : "Latin alfabesi",
            "D" : "Hiyeroglif",
            "E" : "Rünik alfabe"
        },
        dogruCevap : "D",
        aciklama : "Hiyeroglif, antik döneme ait bir yazı sistemi. Birçok türü olan hiyerogliflerin en bilinen türü Mısır hiyeroglifleridir.",
        ipucu : "Semboller ve resimlerle ifade edilen Mısır yazısını düşün."
    ),
    Soru(
        soruMetni : "Ege Göçleri sonunda zayıflayan uygarlık hangisidir?",
        secenekler : {
            "A" : "Hitit",
            "B" : "Fenike",
            "C" : "Mısır",
            "D" : "Mezopotamya",
            "E" : "Pers"
        },
        dogruCevap : "A",
        aciklama : "Ege göçleri Hititlerin yıkılmasına yol açmıştır.",
        ipucu : "Anadolu merkezli, başkenti Hattuşa olan uygarlığı hatırla."
    ),
    Soru(
        soruMetni : "Antik Yunan’da şehir devletlerine ne ad verilirdi?",
        secenekler : {
            "A" : "Koloni",
            "B" : "İmpara:rluk",
            "C" : "Vilayet",
            "D" : "Polis",
            "E" : "Eyalet"
        },
        dogruCevap : "D",
        aciklama : "Eski Yunanlarda bir şehri oluşturan insanlar :pluluğu polis teriminin en önemli anlamı haline geldi. Polis terimi şehrin :plumsal ve idari boyutuna değinirdi.",
        ipucu : "Atina ve Sparta gibi şehir-devletleri için kullanılan Grekçe terimi düşün."
    ),
    Soru(
        soruMetni : "Roma’da arenada gladyatör dövüşlerinin yapıldığı ünlü yapı hangisidir?",
        secenekler : {
            "A" : "Pantheon",
            "B" : "Forum",
            "C" : "Parthenon",
            "D" : "Kolezyum",
            "E" : "Agora"
        },
        dogruCevap : "D",
        aciklama : "İmpara:rlar burada Roma halkını eğlendirmek ve biraz da kendi eğlenceleri için gladyatör dövüşleri gibi çok acımasız eğlenceler düzenlerlerdi.",
        ipucu : "Bugün de Roma’nın simgesi olan büyük elips amfitiyatroyu düşün."
    ),
    Soru(
        soruMetni : "Çin’de barutun ilk olarak hangi amaçla kullanıldığı düşünülmektedir?",
        secenekler : {
            "A" : "İnşaat",
            "B" : "Savaş",
            "C" : "İlaç üretimi",
            "D" : "Dini törenler",
            "E" : "Ticaret"
        },
        dogruCevap : "D",
        aciklama : "Çin’de barut başlangıçta dini törenlerde kullanılmıştır.",
        ipucu : "Önce havai fişek ve törenlerde, daha sonra askeri amaçla kullanılmaya başlanmıştır."
    ),
    Soru(
        soruMetni : "İlk Türk-İslam medresesi olarak bilinen kurum hangisidir?",
        secenekler : {
            "A" : "Nizamiye Medresesi",
            "B" : "Karatay Medresesi",
            "C" : "Sahn-ı Seman",
            "D" : "Semerkant Medresesi",
            "E" : "Bursa Medresesi"
        },
        dogruCevap : "D",
        aciklama : "İlk Türk-İslam medreseleri Semerkant ve Buhara’da açılmıştır.",
        ipucu : "Türk-İslam dünyasının önemli ilim merkezlerinden biri olan Orta Asya şehrini hatırla."
    ),
    Soru(
        soruMetni : "Türklerde devlet yönetiminde :y neyi ifade eder?",
        secenekler : {
            "A" : "Ordu",
            "B" : "Vergi",
            "C" : "Yazı dili",
            "D" : "Tapınak",
            "E" : "Kurultay / meclis"
        },
        dogruCevap : "E",
        aciklama : ":y, hükümdarın katıldığı büyük meclistir.",
        ipucu : "Hakanın ve boy beylerinin bir araya geldiği büyük :plantıyı ifade eder."
    ),
    Soru(
        soruMetni : "Orhun Yazıtları hangi devlet dönemine aittir?",
        secenekler : {
            "A" : "Uygurlar",
            "B" : "Karahanlılar",
            "C" : "Selçuklular",
            "D" : "II. Göktürk Devleti",
            "E" : "Hunlar"
        },
        dogruCevap : "D",
        aciklama : "Yazıtlar, 1889 yılında Moğolistan'da Orhun Vadisi'nde bulunmuşlardır. Bu yazıtlar II. Göktürk Kağanlığı'na aittir. Yazılış tarihleri MS. 8. yüzyılın başlarına dayanmaktadır. Yazıtlardan Kül Tigin Yazıtı 732 yılında, Bilge Kağan Yazıtı 735 yılında yazılmışlardır.",
        ipucu : "Bilge Kağan ve Kül Tigin adlarının geçtiği yazıtların ait olduğu devleti düşün."
    ),
    Soru(
        soruMetni : "Büyük Selçuklu Devleti’nin en parlak dönemi hangi hükümdar zamanıdır?",
        secenekler : {
            "A" : "Tuğrul Bey",
            "B" : "Çağrı Bey",
            "C" : "Sencer",
            "D" : "Melikşah",
            "E" : "Behram"
        },
        dogruCevap : "D",
        aciklama : "Melikşah 1072'de sultan olduktan sonra babası zamanında vezirlik makamına getirilen Nizâmülmülk'ü görevinde bıraktı. Melikşah'ın hükümdar olduğu dönem Büyük Selçuklu Devleti'nin en parlak dönemidir.",
        ipucu : "Nizamülmülk’ün vezirlik yaptığı ve impara:rluğun en geniş sınırlara ulaştığı hükümdarı düşün."
    ),
    Soru(
        soruMetni : "Anadolu Selçuklularının başkenti neresidir?",
        secenekler : {
            "A" : "Konya",
            "B" : "Kayseri",
            "C" : "Niğde",
            "D" : "Erzurum",
            "E" : "Mardin"
        },
        dogruCevap : "A",
        aciklama : "Anadolu Selçuklu Devletinin başkentleri: 1077-1096 yıllarında İznik, 1096-1308 Yıllarında ise Konya'dır",
        ipucu : "Mevlana ile anılan ve uzun süre Anadolu Selçuklu başkenti olan şehri düşün."
    ),
    Soru(
        soruMetni : "Osmanlılarda Ahi Teşkilatı neyi düzenlerdi?",
        secenekler : {
            "A" : "Askerî teşkilatı",
            "B" : "Saray hayatını",
            "C" : "Deniz ticaretini",
            "D" : "Esnaf / zanaat sistemi",
            "E" : "Köylü haklarını"
        },
        dogruCevap : "D",
        aciklama : "Ahilik, esnaf örgütlenmesidir.",
        ipucu : "Lonca düzenini, çırak-kalfa-usta ilişkilerini kontrol eden teşkilattır."
    ),
    Soru(
        soruMetni : "İlk Osmanlı gümüş parasına ne ad verilir?",
        secenekler : {
            "A" : "Akçe",
            "B" : "Mangır",
            "C" : "Sikke",
            "D" : "Sultani",
            "E" : "Dirhem"
        },
        dogruCevap : "A",
        aciklama : "Osmanlı Devleti'nin resmi para birimi gümüşten kesilen ve akçe ya da akça denilen sikkeydi.",
        ipucu : "Osmanlı tarih kitaplarında sıkça geçen, gümüş para birimini hatırla."
    ),
    Soru(
        soruMetni : "Osmanlı’da Kazasker hangi görevle ilgilenirdi?",
        secenekler : {
            "A" : "Maliye",
            "B" : "Askerî istihbarat",
            "C" : "Eğitim ve yargı işleri",
            "D" : "Denizcilik",
            "E" : "Tımar sistemi"
        },
        dogruCevap : "C",
        aciklama : "Kazasker hem ilmiye sınıfı hem yargıyla ilgilenirdi.",
        ipucu : "Kadıların tayini, medreselerin düzeni ve yargı işlerinden sorumlu yüksek görevliyi düşün."
    ),
    Soru(
        soruMetni : "Osmanlı'da kapıkulu ocaklarının kaldırıldığı olay hangisidir?",
        secenekler : {
            "A" : "Tanzimat",
            "B" : "Islahat",
            "C" : "Sened-i İttifak",
            "D" : "Vaka-i Hayriye",
            "E" : "Meşrutiyet"
        },
        dogruCevap : "D",
        aciklama : "II. Mahmut döneminde Kapıkulu ocağı kaldırılmıştır. Bu olaya ise Vaka-i Hayriye denilmektedir.",
        ipucu : "“Hayırlı olay” anlamına gelen, Yeniçeri Ocağı’nın kaldırılmasını ifade eden kavramı düşün."
    ),
    Soru(
        soruMetni : "I. Dünya Savaşı’nda Osmanlı’nın savaştığı cephelerden biri değildir?",
        secenekler : {
            "A" : "Hicaz",
            "B" : "Çanakkale",
            "C" : "Kafkas",
            "D" : "Galiçya",
            "E" : "Fransa"
        },
        dogruCevap : "E",
        aciklama : "Osmanlı Fransa cephesinde bulunmamıştır.",
        ipucu : "Osmanlı askerleri Avrupa’da Galiçya’da görev aldı ama Batı Cephesi’nin ana ülkesi olan bu sahada bulunmadı."
    ),
    Soru(
        soruMetni : "1930’larda Türkiye’nin uyguladığı ekonomik model aşağıdakilerden hangisidir?",
        secenekler : {
            "A" : "Liberalizm",
            "B" : "Serbest piyasa",
            "C" : "Feodalizm",
            "D" : "Devletçilik",
            "E" : "Kapitalizm"
        },
        dogruCevap : "D",
        aciklama : "1929 Dünya Ekonomik Buhranı’nın etkileriyle Türkiye, 1930’lu yıllarda Devletçi ekonomik modele yönelmiş ve sanayileşme büyük ölçüde devlet eliyle yürütülmüştür.",
        ipucu : "Birinci ve İkinci Beş Yıllık Sanayi Planı’nı ve devlet fabrikalarını hatırla."
    ),
    Soru(
        soruMetni : "II. Dünya Savaşı sırasında Türkiye’nin dış politikası nasıl tanımlanır?",
        secenekler : {
            "A" : "Saldırgan",
            "B" : "Yayılmacı",
            "C" : "Dostluk anlaşmaları",
            "D" : "Tarafsızlık",
            "E" : "Anti-komünist"
        },
        dogruCevap : "D",
        aciklama : "Türkiye, II. Dünya Savaşı boyunca mümkün olduğunca savaşa girmemeye çalışmış, denge siyaseti izlemiş ve uzun süre tarafsızlık politikasını sürdürmüştür.",
        ipucu : "İnönü döneminde “savaşa girmeden savaşı atlatma” politikasını düşün."
    ),

  ];

  Soru rastgeleSoru() {
    final random = Random();
    return sorular[random.nextInt(sorular.length)];
  }
}