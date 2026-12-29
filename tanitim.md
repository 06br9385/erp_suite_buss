# ERP Suite — Ürün Tanıtımı ve Özellikleri

> ### Kendi kendine çalışan ERP.
> **Uygulamayla birlikte yazılım ekibine ve beyaz yakaya veda edin.**
>
> ERP Suite öne çıkan yetenekleri: kendi kendini iyileştiren geliştirme akışı, ERP içindeki AI Asistan, modüller ve hedef sektörler.

Kurulum ve demo erişimi için [README](README.md) sayfasına, gerçek ekran görüntüleri için [Uygulama Görselleri Galerisi](uygulama-gorselleri.md) sayfasına göz atın.

## 🚀 Kendi Kendini İyileştiren ERP

<p align="center">
  <img src="docs/self-healing-flow.svg" alt="Kendi Kendini İyileştiren ERP akışı: talep, ticket, görev panosu, AI destekli çözüm ve yayın" width="100%" />
</p>

> **Hata bildirmek artık işin sonu değil; düzeltmenin başlangıcı.**

**ERP Suite sadece hata kaydetmez; kullanıcı talebini AI destekli geliştirme akışının doğrudan çalışabileceği bir işe dönüştürür.**

Kullanıcı ERP içindeki Yardım ekranından bir hata ya da iyileştirme talebi açar. ERP Suite bu talebi kendi firma koduyla (`[ERP003]`, `[ERP001]` gibi) görev panosuna taşır. Panoya düşen iş AI destekli geliştirme araçları veya geliştiriciler tarafından ele alınır; çözüm yayına alınır ve süreç kullanıcıya geri döner.

### Nasıl çalışır?

1. **Talep** — Kullanıcı ERP içindeki Yardım ekranından hata veya iyileştirme ticket'ı açar.
2. **Firma kodlu ticket** — Ticket başlığı `[FIRMA_KODU] [Hata] ...` biçiminde otomatik etiketlenir.
3. **Görev panosu** — Ticket, görev panosuna iş kaydı olarak düşer. Farklı firmaların işleri aynı panoda `[ERP001]`, `[ERP003]` gibi firma kodlarıyla net biçimde ayrılır.
4. **Çözüm** — İş; AI destekli geliştirme araçları ya da geliştiriciler tarafından panodan alınır, kodlanır ve test edilir.
5. **Kapalı döngü** — Panodaki durum ve yorumlar ERP ticket'ına geri akar; çözüm yayına alındığında kullanıcı sonucu kendi ERP ekranında görür.

### Öne çıkanlar

- **Uçtan uca akış:** Talep → iş kaydı → çözüm → yayın; hepsi tek bir izlenebilir hatta.
- **Firma bazlı izlenebilirlik:** Her ticket kendi firma koduyla başlar (`[ERP001]`, `[ERP003]`). Aynı panoya düşen işler karışmaz.
- **Çok kiracılı yapıya hazır:** Her kurulum kendi entegrasyon token'ını ve proje ayarını `help.Settings` üzerinden kullanır; token deploy dosyalarına yazılmak zorunda kalmaz.
- **İnsan + AI işbirliği:** Aynı görev panosu hem geliştiriciler hem de AI destekli araçlar için tek doğruluk kaynağıdır.
- **Şeffaf iletişim:** Görev panosu yorumları ERP ticket'ında görünür; kullanıcı gelişmeleri ERP'den takip eder.
- **Hazır entegrasyon:** Yardım modülü kutudan çıkar; pano bağlantısı yapılandırıldığında çalışmaya başlar.

### Bu neden farklı?

Geleneksel ERP'lerde hata bildirimi bir kayıt olarak kalır; düzeltme süreci e-posta, toplantı ve ayrı bir takip sistemine dağılır. ERP Suite'te ticket, doğrudan geliştirme akışının giriş noktasıdır. Doğru firma bağlamı ve açıklamayla görev panosuna düşer; AI destekli araçlar veya geliştiriciler işi panodan alıp çözebilir. Sonuç: **daha kısa geri bildirim döngüsü, daha az kaybolan bilgi ve daha hızlı iyileşen bir ERP.**

## 🤖 ERP'nin İçindeki AI Asistan: Sor, Gör, Onayla, Uygula

<p align="center">
  <img src="docs/ai-assistant.svg" alt="ERP Suite AI Asistan akışı: doğal dil sorusu, canlı ERP araçları, onay kartı ve güvenli kayıt" width="100%" />
</p>

> **ERP verilerinizle konuşan, ama sizin onayınız olmadan tek satır yazmayan bir asistan.**

ERP Suite'in AI Asistanı, ERP'nin içine gömülü gerçek bir çalışma arkadaşı gibi davranır. Doğal dille soru sorarsınız; asistan canlı stok, cari, satış, satın alma, üretim, muhasebe, kasa/banka, İK, CRM ve e-belge verilerine araçlar üzerinden erişir. Hazır bir cevap ezberlemek yerine **sizin ERP'nizden gelen güncel veriyle** yanıtlar.

### Neler yapabilir?

- **Canlı veriyi okur:** “Stokta azalan ürünler hangileri?”, “Bu cariye ait son faturalar neler?”, “Açık siparişlerin durumu ne?” gibi soruları saniyeler içinde yanıtlar.
- **27 modülde araç kullanır:** Satış, satın alma, stok, üretim, planlama, kalite, bakım, muhasebe, kasa/banka, çek/senet, İK, CRM, e-belge, kimlik ve yardım modülleri. İhtiyaç duyduğu modülün araçlarını oturuma kendisi yükler.
- **İşlemi hazırlar, sizin onayınıza sunar:** Depo, ürün, teklif, sipariş, irsaliye, fatura, stok hareketi, tahsilat gibi yazma işlemleri doğrudan uygulanmaz; risk seviyesi ve özetiyle bir **onay kartı** oluşturur.
- **Onay almadan yazmaz:** Siz **Onayla** demeden ERP'ye hiçbir kayıt yapılmaz. Onay yalnızca öneriyi oluşturan kullanıcıya aittir ve süre sonunda geçersiz olur.
- **Yetkilerinizle çalışır:** Okuma araçları da yazma işlemleri de kullanıcının kendi yetkileriyle sınırlıdır; yalnızca görebildiğiniz verilere erişir.
- **Sohbeti hatırlar, geçmişi takip eder:** İşlem geçmişi, onay işlemleri ve sonuçları AI Asistan panelinden izlenebilir.

### Güvenlik ve esneklik

- **AES-256-GCM şifreli API anahtarı:** Sağlayıcı anahtarı firma veritabanında şifreli saklanır; yanıtlarda, sayfa kaynağında ve loglarda açık metin olarak görünmez.
- **Esnek sağlayıcı seçimi:** OpenRouter ücretsiz araç destekli modeller, yerel Ollama modelleri ve OpenAI, Anthropic, Google Gemini, Groq, DeepSeek, Mistral, xAI, Cerebras, Azure OpenAI gibi sağlayıcılar.
- **İnsan dostu arayüz:** Türkçe, kısa ve net yanıtlar; modül bazlı araç yükleme; onay kartları ve işlem geçmişi tek ekranda.

### Gerçek akıştan ekranlar

AI Asistan'ın API anahtarı kurulumundan bir depo oluşturma işleminin onaylanmasına kadar gerçek ekran görüntüleri için [Uygulama Görselleri Galerisi](uygulama-gorselleri.md) sayfasına göz atın.

## Modüller ve menüler

ERP Suite’in proje menü kataloğu aşağıdadır. Demo imajının sürümüne ve demo hesabına göre görünen ekranlar değişebilir. Kullanıcı ve firma yönetimi demo ortamında devre dışıdır.

| Ana menü | Alt menüler |
| --- | --- |
| Panel | Genel bakış, Rapor Merkezi, İş Akışı Merkezi, AI Asistanı |
| Satış | Teklifler, Satış Fiyat Listeleri, Ürün Varyantları, Siparişler, İrsaliyeler, Faturalar |
| CRM | CRM kayıtları, Kampanyalar |
| Satın Alma | Talepler, Teklif Talepleri (RFQ), Siparişler, Mal Kabul, Alış Faturaları, Fiyat Listeleri, Çerçeve Sözleşmeler |
| Tedarikçi Yönetimi | Tedarikçi Kartları, Değerlendirmeler, Belgeler, Performans |
| Stok ve Depo | Stok Durumu, Depolar, Stok Hareketleri, Sayım Fişleri, Transfer Talepleri |
| Üretim | İş Emirleri, Reçeteler, Rotalar, İş Merkezleri, Fire Türleri, Fire Raporu |
| Planlama | Talep Tahminleri, Ana Üretim Planı (MPS), MRP, Kapasite Planlama (CRP) |
| Kalite | Kalite Kontrolleri, Kontrol Planları, Uygunsuzluklar, CAPA |
| Bakım | Makineler, Bakım Planları, Bakım Emirleri, Arıza Kayıtları, Yedek Parçalar, MTBF/MTTR |
| Muhasebe | Hesap Planı, Fişler, Mizan, Hesap Ekstresi, Finansal Raporlar, Dönem Kapama, Demirbaşlar, Bütçe, Döviz Kurları |
| Kasa ve Banka | Hesaplar, İşlemler, Ekstre, Banka Ekstre İçe Aktarma, Mutabakat |
| Çek ve Senet | Çek/Senetler, Vade Takvimi, Risk ve Öngörü |
| İnsan Kaynakları | Personel, İzin Talepleri, İzin Bakiyeleri, Puantaj, Bordro, Avans ve Masraf, Departman ve Pozisyonlar |
| E-Belge | Genel Bakış, Giden/Gelen e-Fatura, e-Arşiv, e-İrsaliye, e-SMM, e-Defter, Mükellef Sorgulama, Entegratörler, Loglar, Ayarlar |
| Ana Veriler | Ürünler, Cari Hesaplar, Parametreler |
| Yardım | Yardım İçeriği ve SSS |

Ekranın menüde bulunması, ilgili dış entegrasyonun etkin olduğu anlamına gelmez. E-belge gönderimi gibi işlemler uygun sağlayıcı yapılandırmasına ve ilgili entegrasyonun desteklediği yeteneklere bağlıdır.

## Hangi sektörlerde kullanılabilir?

ERP Suite’in ortak satış, satın alma, stok, üretim ve finans akışları aşağıdaki sektörler için başlangıç noktası sağlar.

| Sektör grubu | Örnek faaliyetler | Öne çıkan modüller |
| --- | --- | --- |
| Elektrik ve elektronik | Anahtar-priz, aydınlatma, kablo, elektronik cihaz, beyaz eşya | Üretim, reçete, rota, kalite, seri/lot takibi |
| Metal ve makine | Metal işleme, kalıp, makine, otomotiv yan sanayi | İş emirleri, MRP, CRP, bakım, kalite |
| Plastik ve ambalaj | Enjeksiyon, kauçuk, karton, kâğıt, ambalaj | Hammadde, reçete, fire, stok |
| Tekstil ve mobilya | Hazır giyim, kumaş, ayakkabı, mobilya | Varyantlar, üretim, fason tedarik, depo |
| Gıda ve tarım | Gıda işleme, süt, içecek, yem, tarımsal ürün ticareti | Lot, depo, kalite, satın alma |
| Ticaret ve dağıtım | Toptan/perakende, elektrik malzemesi, hırdavat, distribütörlük, ithalat/ihracat | Fiyat listeleri, sipariş, stok, cari, finans |
| İnşaat ve taahhüt | Yapı malzemeleri, elektrik ve mekanik taahhüt, mühendislik | Satın alma, stok, bütçe, muhasebe |
| Hizmet ve teknik servis | Yazılım, danışmanlık, bakım, tesis yönetimi, kiralama | CRM, satış, bakım, finans, İK |
| Lojistik | Depolama, dağıtım, nakliye | Depo, transfer, sevkiyat, cari |
| Konaklama ve diğer hizmetler | Otel, restoran, eğitim, sağlık kuruluşlarının idari işleri | Finans, satın alma, stok, İK |

Sektöre özel ihtiyaçlar ayrıca değerlendirilmelidir. Örneğin restoranlar için adisyon ve masa yönetimi, oteller için rezervasyon, perakende için POS, lojistik için sefer yönetimi ve taahhüt işleri için hakediş takibi ek çözümler gerektirebilir. Bu liste her sektörün tüm süreçlerinin hazır olduğu anlamına gelmez.

## Önerilen demo senaryoları

1. Elektrik anahtar ve priz üretimi
2. Plastik enjeksiyon
3. Tekstil üretimi
4. Mobilya üretimi
5. Gıda üretimi
6. Metal işleme
7. Makine imalatı
8. Toptan ticaret
9. İnşaat ve taahhüt
10. Teknik servis

Bu senaryolar için örnek ürün, cari, depo, reçete ve iş emri verileri hazırlanabilir. Her senaryonun demo verisine dahil olup olmadığı sürüme göre kontrol edilmelidir.

## Ekran Görüntüleri

Uygulamanın giriş ekranı, paneli ve AI Asistan akışına ait tüm gerçek ekran görüntüleri ayrı galeri sayfasında:

### [🖼️ Uygulama Görselleri Galerisi →](uygulama-gorselleri.md)
