# ERP Suite --- Kullanım ve Kurulum Rehberi

> **Amaç:** Bu belge, ERP Suite'i ilk kez kullanan kişilere sistemi
> güvenli ve kontrollü biçimde tanıtmak; temel işletme kayıtlarını adım
> adım kurmalarına yardımcı olmak için hazırlanmıştır.
>
> **Kapsam:** Öncelik perakende işletmeleridir. Örneğin parfüm,
> kozmetik, giyim, aksesuar, market ve benzeri mağazalar. Üretim
> yapmayan işletmeler, üretim modüllerini kullanmak zorunda değildir.

------------------------------------------------------------------------

## 1. Bu rehber nasıl kullanılmalı?

ERP'ye hâkim değilseniz sistemi tek seferde kurmaya çalışmayın. Her
aşamada:

1.  İlgili modülü veya ekranı açın.
2.  Ekrandaki alanları ve seçenekleri inceleyin.
3.  Gerekirse ekran görüntüsünü veya seçeneklerin metnini destek
    aldığınız kişiye iletin.
4.  Ne yapılacağını ve olası etkilerini öğrenin.
5.  İşlem kayıt oluşturacak, silecek veya önemli bir ayarı
    değiştirecekse açıkça onay vermeden devam etmeyin.
6.  İşlemden sonra sonucu kontrol edin.

**Temel kural:** Önce incele, sonra açıkla, onay al, en son uygula.
Kullanıcı onayı olmadan kayıt oluşturmayın, silmeyin, toplu içe aktarma
yapmayın veya önemli ayarları değiştirmeyin.

## 2. Başlamadan önce güvenlik kontrolleri

-   Uygulamanın hangi ortamda çalıştığını doğrulayın: demo, test veya
    canlı ortam.
-   Ekranda **"Demo ortamı"** yazıyorsa gerçek işletme verisi girmeden
    önce bunun ne anlama geldiğini ve verilerin kalıcı olup olmadığını
    öğrenin.
-   Canlı verilerle çalışmadan önce yedekleme yöntemini ve geri yükleme
    sürecini öğrenin.
-   Kullanıcı hesabınızı başkalarıyla paylaşmayın. Her kullanıcıya
    ihtiyacı kadar yetki verin.
-   Ekran görüntüsü paylaşırken müşteri telefonları, e-posta adresleri,
    vergi/kimlik numaraları, banka hesapları, parolalar ve diğer hassas
    bilgileri kapatın.
-   Emin olmadığınız alanlara tahminî bilgi girmeyin.
-   Test işlemlerini mümkünse demo/test ortamında ve açıkça test olduğu
    belli olan örnek kayıtlarla yapın.

## 3. Perakende işletmesi için temel ERP kapsamı

Bir mağazanın başlangıçta ihtiyaç duyabileceği ana işlevler şunlardır:

  -----------------------------------------------------------------------
  İş alanı                            Amaç
  ----------------------------------- -----------------------------------
  Ürün kartları                       Ürün adı, kodu, barkodu, kategori,
                                      marka, birim ve satış bilgilerini
                                      tutmak

  Stok                                Mağazadaki mevcut miktarı ve stok
                                      hareketlerini izlemek

  Satın alma                          Tedarikçiden alınan ürünleri ve
                                      alış faturalarını kaydetmek

  Satış                               Perakende satışları, iadeleri ve
                                      satış belgelerini izlemek

  Tedarikçi bakiyeleri                Tedarikçilere olan borçları takip
                                      etmek

  Müşteri bakiyeleri                  Veresiye veya vadeli satışlardan
                                      doğan alacakları izlemek

  Kasa ve banka                       Nakit, POS ve banka hareketlerini
                                      takip etmek

  Giderler                            Kira, personel, elektrik, kargo ve
                                      benzeri işletme giderlerini
                                      kaydetmek

  Kâr-zarar                           Gelir, satılan malın maliyeti ve
                                      giderleri birlikte değerlendirmek
  -----------------------------------------------------------------------

Menü adları ve özellikler ERP sürümüne göre değişebilir. Bir modülün
menüde bulunması, işletmenizin onu kullanması gerektiği anlamına gelmez.

### Üretim yapmayan mağazalar

Üretim emri, reçete, hammadde, kalite kontrol ve makine bakım süreçleri
yalnızca işletmenin gerçek faaliyetinde gerekiyorsa kullanılmalıdır.
Sadece hazır ürün alıp satan bir mağaza, başlangıçta bu modülleri kapsam
dışında bırakabilir.

## 4. Önerilen kurulum sırası

Kurulumu aşağıdaki sırayla ve her aşamayı kontrol ederek yapın:

1.  **Genel parametreler:** İşletme bilgileri, para birimi, tarih
    biçimi, vergi ayarları ve numaralandırma kuralları.
2.  **Temel kayıtlar:** Ürün kategorileri, markalar, birimler,
    depolar/mağazalar, tedarikçiler ve müşteriler.
3.  **Ürün kartları:** Ürün kodu, barkod, açıklama, alış ve satış
    fiyatı, vergi ve stok takibi.
4.  **Açılış stokları:** Kurulum tarihindeki gerçek ürün miktarları ve
    gerekiyorsa değerleri.
5.  **Satın alma:** Tedarikçi belgeleri, alış kayıtları ve tedarikçi
    borçları.
6.  **Satış:** Satış belgeleri, ödeme türleri, iadeler ve müşteri
    alacakları.
7.  **Kasa ve banka:** Kasa/banka hesapları, POS tahsilatları ve para
    hareketleri.
8.  **Giderler:** Gider kategorileri ve işletme giderleri.
9.  **Raporlar:** Stok, satış, borç-alacak, nakit akışı ve kâr-zarar
    kontrolleri.

Bu sıra genel bir başlangıç planıdır; uygulamanın veri bağımlılıklarına
göre değişebilir. Özellikle açılış bakiyeleri ve geçmiş dönem kayıtları,
muhasebe sorumlunuzla birlikte planlanmalıdır.

## 5. Önemli kavramlar

-   **Ürün kartı:** Satılan veya stoklanan her ürünün temel tanımıdır.
-   **Stok miktarı:** Belirli bir yerde bulunan ürün adedidir.
-   **Stok hareketi:** Alış, satış, iade, sayım farkı veya transfer
    nedeniyle stokta oluşan değişikliktir.
-   **Tedarikçi borcu:** Tedarikçiden alınan mal veya hizmet
    karşılığında ödenmesi gereken tutardır.
-   **Müşteri alacağı:** Müşterinin işletmeye henüz ödemediği tutardır.
-   **Kasa:** İşletmenin nakit para hesabıdır.
-   **Banka:** Banka hesaplarının ve banka hareketlerinin izlendiği
    alandır.
-   **POS tahsilatı:** Kartla yapılan satışlardan doğan tahsilattır.
    Bankaya geçiş tarihi ve komisyonlar ayrıca izlenebilir.
-   **Brüt kâr:** Satış geliri ile satılan ürünlerin maliyeti arasındaki
    farktır.
-   **Net kâr:** İlgili muhasebe dönemindeki gelir ve giderlerin,
    geçerli muhasebe kurallarına göre hesaplanan sonucudur.

ERP'deki "kâr" göstergesinin hangi maliyet yöntemini, vergi yaklaşımını
ve giderleri kapsadığını öğrenmeden bu rakamı kesin dönem kârı olarak
kabul etmeyin.

## 6. Ekran inceleme ve destek alma yöntemi

Bir konuda destek isterken şu bilgileri paylaşın:

-   Uygulamanın adı ve sürümü
-   Demo/test/canlı ortam bilgisi
-   Açık olan modül ve ekranın adı
-   Ekranda görünen alanlar ve seçenekler
-   Yapmak istediğiniz işin kısa açıklaması
-   Varsa hata mesajının tam metni

Ekran görüntüsü gönderiyorsanız hassas bilgileri önceden gizleyin.
Destek veren kişi ekranı inceleyip **tek seferde bir sonraki adımı**
açıklamalıdır. Birden fazla bağımsız işlem aynı anda yaptırılmamalıdır.

### Önerilen adım formatı

Her adım şu yapıda olmalıdır:

1.  **Hedef:** Bu adımda ne öğrenilecek veya yapılacak?
2.  **Ekran yolu:** Hangi menü ve ekran açılacak?
3.  **İşlem:** Kullanıcının yapacağı tek işlem nedir?
4.  **Kontrol:** Kullanıcı hangi bilgiyi veya ekran görüntüsünü
    göndermeli?
5.  **Onay:** Kayıt veya ayar değişikliği gerekiyorsa, uygulamadan önce
    kullanıcıdan açık onay alınmalıdır.

## 7. İşlem yapmadan önce onay gerektiren durumlar

Aşağıdaki işlemler için kullanıcıya ne yapılacağını, hangi kayıtların
etkileneceğini ve mümkünse geri alma yöntemini açıklayın; açık onay
alın:

-   Yeni kayıt oluşturma veya mevcut kaydı değiştirme
-   Kayıt silme, iptal etme veya kesinleştirme
-   Stok miktarı ya da stok değerini değiştirme
-   Açılış bakiyesi girme
-   Alış/satış faturası veya ödeme/tahsilat kaydetme
-   Kasa veya banka bakiyesini etkileyen işlem
-   Vergi, para birimi, maliyet veya muhasebe parametresi değiştirme
-   Toplu veri içe aktarma veya dışa aktarma
-   Kullanıcı yetkilerini değiştirme
-   Dönem kapatma veya muhasebe kayıtlarını kesinleştirme

Sadece ekranı açmak ve bilgileri okumak, kayıt değişikliği yapmakla aynı
şey değildir. Yine de canlı sistemde hassas verileri paylaşırken
dikkatli olun.

## 8. Perakende mağazaları için özel kontrol noktaları

### Ürün ve stok

-   Aynı ürünün farklı boyut, hacim, renk veya paket seçeneklerini ayrı
    ürün kartı olarak takip etmeniz gerekip gerekmediğini belirleyin.
-   Barkodların tekil ve doğru ürüne bağlı olduğundan emin olun.
-   Stok birimini netleştirin: adet, kutu, set vb.
-   Tester, numune, hediye ürün ve satışa kapalı ürünlerin stokta nasıl
    izleneceğini belirleyin.
-   İade, hasarlı ürün, kayıp ve sayım farkı süreçlerini tanımlayın.

### Satış ve tahsilat

-   Nakit, banka kartı, kredi kartı, havale/EFT ve veresiye gibi ödeme
    türlerini ayırın.
-   Kısmi ödeme ve iade süreçlerini öğrenin.
-   POS komisyonları ile bankaya geçen net tutarı karıştırmayın.
-   Satış belgesinin yasal belge/fatura yükümlülüklerini tek başına
    karşıladığını varsaymayın.

### Borç, alacak ve finans

-   Tedarikçi borçları ile yapılan ödemeleri ayrı ayrı izleyin.
-   Müşteri alacakları ile tahsilatları ayrı ayrı izleyin.
-   Kasa sayımı ve banka ekstresi mutabakatı yapın.
-   İşletme sahibinin kişisel para hareketlerini işletme
    gelir/giderleriyle karıştırmayın.

## 9. Raporları kontrol etme

Düzenli olarak aşağıdaki kontrolleri yapın:

-   Fiziksel stok sayımı ile ERP stok miktarı karşılaştırması
-   Satış toplamları ile kasa, POS ve banka tahsilatlarının
    karşılaştırılması
-   Tedarikçi ekstreleri ile ERP borç bakiyelerinin karşılaştırılması
-   Müşteri hesapları ile tahsilatların karşılaştırılması
-   Kasa sayımı ve banka ekstresi mutabakatı
-   Gider kategorilerinin ve dönemlerinin kontrolü
-   Satış, maliyet ve giderlerin aynı döneme ait olduğunun doğrulanması

Fark gördüğünüzde nedeni araştırmadan düzeltme kaydı girmeyin.

## 10. Muhasebe ve mevzuat uyarısı

ERP kurulumu; ülkeye, işletme türüne, vergi statüsüne ve kullanılan
belge düzenine göre farklılık gösterir. Vergi oranları, e-belge
süreçleri, hesap planı, stok değerleme yöntemi ve dönem sonu işlemleri
için yerel mevzuatı ve yetkili mali müşavirinizi esas alın. Bu rehber
muhasebe veya vergi danışmanlığının yerine geçmez.

## 11. Başlangıç kontrol listesi

-   [ ] Uygulamanın demo, test veya canlı ortamda olduğu doğrulandı.
-   [ ] Yedekleme ve geri yükleme yöntemi öğrenildi.
-   [ ] İşletme bilgileri ve temel parametreler incelendi.
-   [ ] Para birimi, tarih biçimi ve vergi ayarları doğrulandı.
-   [ ] Ürün kategorileri, markalar ve birimler planlandı.
-   [ ] Depo/mağaza yapısı belirlendi.
-   [ ] Tedarikçi ve müşteri kayıtları planlandı.
-   [ ] Ürün kartları ve barkodlar kontrol edildi.
-   [ ] Açılış stokları fiziksel sayımla doğrulandı.
-   [ ] Alış ve satış süreçleri test edildi.
-   [ ] Kasa, banka ve POS akışları kontrol edildi.
-   [ ] Gider kategorileri tanımlandı.
-   [ ] Borç-alacak ve raporlar örnek kayıtlarla doğrulandı.
-   [ ] Canlı kullanıma geçmeden önce yetkili kişilerden onay alındı.

------------------------------------------------------------------------

## Son ilke

**ERP'yi işletmenizin gerçek çalışma biçimine göre kurun;
kullanmadığınız modülleri sırf sistemde var diye etkinleştirmeyin. Her
adımı anlayarak ilerleyin, önemli değişiklikleri onaylayın ve canlı
veriler üzerinde işlem yapmadan önce yedek alın.**
