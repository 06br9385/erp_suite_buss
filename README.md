# ERP Suite — Demo Kurulumu (Docker)

Bu depo, ERP Suite demo ortamını **kaynak koda ihtiyaç duymadan** hazır public Docker imajlarıyla çalıştırmak için gerekli kurulum dosyalarını içerir.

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

## Daha Fazla

- **[Ürün Tanıtımı ve Özellikler](tanitim.md)** — Kendi kendini iyileştiren ERP, AI Asistan, modüller, sektörler ve demo senaryoları
- **[Uygulama Görselleri Galerisi](uygulama-gorselleri.md)** — Giriş ekranı, panel ve AI Asistan akışından gerçek ekran görüntüleri
