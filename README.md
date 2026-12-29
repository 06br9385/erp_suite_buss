# ERP Suite — Demo Kurulumu (Docker)

Bu depo, ERP Suite demo ortamını **kaynak koda ihtiyaç duymadan** hazır public Docker imajlarıyla çalıştırmak için gerekli kurulum dosyalarını içerir.

> 🖼️ **Uygulama içinden ekran görüntüleri ve AI Asistan akışı:** [Uygulama Görselleri Galerisi →](uygulama-gorselleri.md)

## 🚀 Kendi Kendini İyileştiren ERP

<p align="center">
  <img src="docs/self-healing-flow.svg" alt="Kendi Kendini İyileştiren ERP akışı: talep, ticket, GitHub board, AI destekli çözüm ve deploy" width="100%" />
</p>

> **Hata bildirmek artık işin sonu değil; düzeltmenin başlangıcı.**

**ERP Suite sadece hata kaydetmez; kullanıcı talebini geliştiricinin ve AI ajanlarının doğrudan çalışabileceği bir işe dönüştürür.**

Kullanıcı ERP içindeki Yardım ekranından bir hata ya da iyileştirme talebi açar. ERP Suite bu talebi kendi firma koduyla (`[ERP003]`, `[ERP001]` gibi) GitHub board'una taşır. Board'a düşen işi geliştirici veya GitHub Copilot gibi AI destekli kodlama ajanları çözer; çözüm deploy edilir ve süreç kullanıcıya geri döner.

### Nasıl çalışır?

1. **Talep** — Kullanıcı ERP içindeki Yardım ekranından hata veya iyileştirme ticket'ı açar.
2. **Firma kodlu ticket** — Ticket başlığı `[FIRMA_KODU] [Hata] ...` biçiminde otomatik etiketlenir.
3. **GitHub board** — Ticket, GitHub Issues ve Projects v2 panosuna issue olarak düşer. Farklı firmaların işleri aynı panoda `[ERP001]`, `[ERP003]` gibi firma kodlarıyla net biçimde ayrılır.
4. **Çözüm** — İş; geliştirici ya da AI destekli bir ajan tarafından board'dan alınır, kodlanır ve test edilir.
5. **Kapalı döngü** — Board'daki durum ve yorumlar ERP ticket'ına geri akar; çözüm deploy edildiğinde kullanıcı sonucu kendi ERP ekranında görür.

### Öne çıkanlar

- **Uçtan uca akış:** Talep → issue → çözüm → deploy; hepsi tek bir izlenebilir hatta.
- **Firma bazlı izlenebilirlik:** Her ticket kendi firma koduyla başlar (`[ERP001]`, `[ERP003]`). Aynı board'a düşen işler karışmaz.
- **Çok kiracılı yapıya hazır:** Her kurulum kendi GitHub token'ını ve repo/project ayarını `help.Settings` üzerinden kullanır; token deploy dosyalarına yazılmak zorunda kalmaz.
- **İnsan + AI işbirliği:** Aynı board hem geliştiriciler hem de AI kodlama ajanları için tek doğruluk kaynağıdır.
- **Şeffaf iletişim:** GitHub issue yorumları ERP ticket'ında görünür; kullanıcı gelişmeleri ERP'den takip eder.
- **Hazır entegrasyon:** Yardım modülü kutudan çıkar; GitHub bağlantısı yapılandırıldığında çalışmaya başlar.

### Bu neden farklı?

Geleneksel ERP'lerde hata bildirimi bir kayıt olarak kalır; düzeltme süreci e-posta, toplantı ve ayrı bir issue takip sistemine dağılır. ERP Suite'te ticket, doğrudan geliştirme akışının giriş noktasıdır. Doğru firma bağlamı ve açıklamayla GitHub board'una düşer; AI ajanları veya geliştiriciler işi board'dan alıp çözebilir. Sonuç: **daha kısa geri bildirim döngüsü, daha az kaybolan bilgi ve daha hızlı iyileşen bir ERP.**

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

## Gereksinimler

- Docker Desktop (Windows / macOS) veya Docker Engine + Docker Compose v2 (Linux)
- `5000` (API Gateway) ve `5100` (Web arayüzü) portlarının boş olması

## Hızlı Kurulum

1. Bu depoyu indirin (`git clone`) ve klasörün içine girin:

```bash
cd erp_suite_buss
```

2. `.env.example` dosyasını `.env` olarak kopyalayın ve değerleri doldurun:

**Windows (PowerShell):**
```powershell
Copy-Item .env.example .env
```

**Linux / macOS:**
```bash
cp .env.example .env
```

3. Servisleri başlatın:

```bash
docker compose up -d
```

> **Not:** `docker-compose.yml` içinde `pull_policy: always` tanımlıdır. Bu sayede `docker compose up -d` her çalıştırıldığında GHCR'deki güncel imajlar kontrol edilir, gerekiyorsa indirilir ve değişen servisler yeniden başlatılır. İsterseniz imajları önceden indirmek için `docker compose pull` komutunu ayrıca kullanabilirsiniz.

İlk başlatmada SQL Server'ın hazır olması ve `ERP_Demo` veritabanının geri yüklenmesi 1–2 dakika sürebilir. Durumu izlemek için:

```bash
docker compose ps
```
## Durdurma, Güncelleme ve Sıfırlama

Servisleri durdurmak için (veritabanı korunur):

```bash
docker compose down
```

Yeni sürüme güncellemek için:

```bash
git pull
docker compose up -d
```

`pull_policy: always` sayesinde GHCR'deki güncel imajlar otomatik çekilir ve değişen konteynerler yeniden oluşturulur. İsterseniz güncellemeyi önceden indirmek için ayrıca `docker compose pull` çalıştırabilirsiniz.

Veritabanı dahil tüm yerel verileri silip sıfırdan başlatmak için:

```bash
git pull
docker compose down -v
docker compose up -d
```

## Erişim ve Demo Bilgileri

- **Web Arayüzü:** `http://localhost:5100`
- **API Gateway:** `http://localhost:5000`
- **Kullanıcı Adı:** `demo`
- **Şifre:** `demo`
- **Firma Kodu:** `ERP003`

Demo kısıtları:
- Yalnızca `ERP_Demo` veritabanı kullanılır.
- Kullanıcı oluşturma, kullanıcı yetkilendirme ve firma yönetimi devre dışıdır.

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

## Ortam Değişkenleri (`.env`)

| Değişken | Zorunlu | Varsayılan | Açıklama |
| --- | --- | --- | --- |
| `MSSQL_SA_PASSWORD` | Evet | — | SQL Server `sa` şifresi (güçlü parola politikasına uymalıdır) |
| `JWT_KEY` | Evet | — | Kimlik doğrulama için uzun ve rastgele bir gizli anahtar |
| `EDOCUMENT_ENCRYPTION_KEY` | Evet | — | e-Belge şifreleme anahtarı |
| `AI_ENCRYPTION_KEY` | Evet | — | AI ayarları şifreleme anahtarı |
| `DEMO_TAG` | Hayır | `demo-v1` | Çekilecek GHCR imaj etiketi |
| `ERP_PUBLIC_URL` | Hayır | `http://localhost:5100` | CORS ve dış bağlantı için web adresi |
| `MSSQL_PID` | Hayır | `Express` | SQL Server sürümü |
| `OLLAMA_BASE_URL` | Hayır | `http://host.docker.internal:11434` | Yerel Ollama adresi (isteğe bağlı) |

## Ekran Görüntüleri

Uygulamanın giriş ekranı, paneli ve AI Asistan akışına ait tüm gerçek ekran görüntüleri ayrı galeri sayfasında:

### [🖼️ Uygulama Görselleri Galerisi →](uygulama-gorselleri.md)



