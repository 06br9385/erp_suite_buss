# ERP Suite — Uygulama Görselleri

> ERP Suite arayüzünden gerçek ekran görüntüleri ve AI Asistan akışı. Kurulum adımları için [README](../README.md) sayfasına dönün.

## Giriş Ekranı

![ERP Suite demo giriş ekranı](<img width="1902" height="872" alt="image" src="https://github.com/user-attachments/assets/169d43b3-c4d9-4e2c-8a10-439f3db04de1" />
)

Demo ortamına tek tıkla giriş. Kullanıcı adı, şifre ve firma kodu (`ERP003`) ekranda hazır; kurumsal görünüm ve rol bazlı yapı ilk izlenimde net.

## Panel (Genel Bakış)

![ERP Suite panel ekranı](https://github.com/user-attachments/assets/9c071469-79b9-4bf2-8741-585dd49688d5)

Teklifler, siparişler, faturalar, cari hesaplar, ürünler ve kritik stok; ayrıca vadesi gelen çekler ve bekleyen onaylar tek ekranda. Operasyonun nabzı açılışta görünür.

## AI Asistanı

![ERP Suite AI Asistan akışı](ai-assistant.svg)

ERP’nin içindeki AI Asistan; doğal dille soru sormanızı, canlı ERP verisini araçlar üzerinden okumasını ve yazma işlemlerini **onay kartı** ile güvenli biçimde uygulamasını sağlar. Aşağıdaki ekran görüntüleri, API anahtarı kurulumundan bir depo oluşturma işleminin onaylanmasına kadar gerçek akışı gösterir.

### 1. API Anahtarı ve Sağlayıcı Seçimi

![AI Asistan OpenRouter API anahtarı ekranı](https://github.com/user-attachments/assets/4ca7b833-01f9-4de8-ad3b-eba8e93408d5)

OpenRouter, Ollama veya diğer desteklenen sağlayıcılardan biri seçilir. API anahtarı firma veritabanında **AES-256-GCM** ile şifrelenerek saklanır; yanıtlarda, sayfa kaynağında ve loglarda açık metin olarak yer almaz. OpenRouter tarafında yalnızca ücretsiz ve araç çağrısını destekleyen modeller listelenir.

### 2. Doğal Dilde Soru ve Yüklü Modüller

![AI Asistan sohbet ekranı](https://github.com/user-attachments/assets/867facf5-bc9e-43c7-8b80-3e7ce458ab0c)

“Bu ERP’de neler yapabilirsin?” sorusuna asistan, kullanıcının yetkileri dahilindeki modülleri ve araçları anlatır. Cari, stok, satış belgeleri, tahsilat gibi işlemler için canlı veri okuyabilir; ihtiyaç halinde ilgili modülün araçlarını oturuma yükler.

### 3. Kısa, Net ve Bağlamsal Yanıt

![AI Asistan kısa özet yanıtı](https://github.com/user-attachments/assets/c66299bd-16cb-464b-a322-0c5a26edee53)

Asistan yanıtları kısa ve anlaşılır tutar; gerektiğinde özetler. Okuma sorguları otomatik çalışır ve yalnızca kullanıcının görebildiği ERP verilerini döndürür.

### 4. Yazma İşlemleri: Onay Kartı

![AI Asistan depo oluşturma onay kartı](https://github.com/user-attachments/assets/31ffbbad-9a39-4c82-a4a7-6572a42164c2)

“001 - Mamul Depo” oluşturma talebi doğrudan uygulanmaz; önce risk seviyesi, modülü ve özetiyle bir **onay kartı** hazırlanır. Kullanıcı **Onayla** demeden ERP’ye yazılmaz. Onay yalnızca öneriyi oluşturan kullanıcıya aittir ve süre sonunda geçersiz olur.

### 5. Onay Sonrası Sonuç

![ERP Suite depolar ekranında oluşan yeni depo](https://github.com/user-attachments/assets/79753237-b971-4e41-9f64-e08b2a6e8098)

Onaydan sonra işlem kullanıcının yetkileriyle uygulanır ve sonuç ilgili ekrana yansır: yeni **001 - Mamul Depo** kaydı Depolar listesinde görünür. İşlem geçmişi ve sonuç bilgisi AI Asistan panelinde de takip edilebilir.
