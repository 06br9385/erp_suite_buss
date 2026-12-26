# ERP Suite — Docker Kurulum Paketi

Bu depo, ERP Suite uygulamasını Docker ile kendi bilgisayarınıza kurmanız için hazırlanmıştır. İmajlar GitHub Container Registry (GHCR) üzerinden herkese açık olarak çekilir; kaynak kod bu depoda yer almaz.

Kullanılan imajlar:

- `ghcr.io/06br9385/erp-suite-buss-api:demo-v1` (API servisleri + Gateway)
- `ghcr.io/06br9385/erp-suite-buss-web:demo-v1` (Web arayüzü)
- `ghcr.io/06br9385/erp-suite-buss-db:demo-v1` (SQL Server + demo veritabanı)

## Gereksinimler

- Docker Desktop (Windows'ta WSL2 motoru açık) veya Docker Engine + Docker Compose
- En az 8 GB RAM (SQL Server + uygulama servisleri)
- Yaklaşık 5 GB boş disk alanı
- `5000` ve `5100` portlarının boş olması

## Kurulum

1. Depoyu indirin veya kopyalayın:

   ```powershell
   git clone https://github.com/06br9385/erp_suite_buss.git
   cd erp_suite_buss
   ```

2. Ortam dosyasını oluşturun:

   ```powershell
   Copy-Item .env.example .env
   ```

   (Linux/macOS: `cp .env.example .env`)

   Yerel demo için varsayılan değerler çalışır. Makinenizi ağdaki başka kişilerle paylaşacaksanız `.env` içindeki `MSSQL_SA_PASSWORD`, `JWT_KEY`, `AI_ENCRYPTION_KEY` ve `EDOCUMENT_ENCRYPTION_KEY` değerlerini değiştirin ve `.env` dosyasını kimseyle paylaşmayın.

3. İmajları çekin ve servisleri başlatın:

   ```powershell
   docker compose pull
   docker compose up -d
   ```

4. Durumu kontrol edin:

   ```powershell
   docker compose ps -a
   ```

   İlk açılışta `sqlserver` sağlıklı hale gelir, `db-init` demo veritabanını geri yükler ve `Exited (0)` olarak biter. Bu normaldir. Tüm API servisleri `healthy` olduğunda arayüz hazırdır (genellikle 1-2 dakika).

5. Tarayıcıda açın:

   - Arayüz: http://localhost:5100
   - Gateway: http://localhost:5000

## Demo Girişi

- Kullanıcı adı: `demo`
- Şifre: `demo`
- Firma kodu: `ERP003`

Giriş ekranındaki **Demo Girişi Yap** butonu bu bilgilerle otomatik giriş yapar.

Demo ortamında yalnızca `ERP003` firması ve tek tam yetkili `demo` kullanıcısı bulunur. Kullanıcı oluşturma, yetkilendirme, firma talepleri ve firma veritabanı yönetimi kapalıdır.

## Günlük Kullanım

```powershell
# Logları izle
docker compose logs -f

# Tek servisin logları (ornek: identity)
docker compose logs -f identity

# Durdur (veriler korunur)
docker compose down

# Güncelleme
docker compose pull
docker compose up -d

# Tüm verilerle birlikte sıfırdan temiz kurulum
docker compose down -v
docker compose up -d
```

## Ağdan Erişim

Aynı ağdaki başka bilgisayarlardan erişmek için `.env` dosyasında sunucu makinenin IP adresini yazın:

```env
ERP_PUBLIC_URL=http://192.168.1.50:5100
```

Ardından servisleri yeniden başlatın (`docker compose up -d`) ve Windows Güvenlik Duvarı'nda 5100 portuna izin verin.

## Yapılandırma ve Veri

- Veriler `erp-suite_sqlserver_data` adlı Docker volume'unda saklanır.
- SQL Server yalnızca Docker ağı içinde çalışır; ana makinede 1433 portu açılmaz.
- Arayüz `5100`, API Gateway `5000` portundan yayınlanır.
- Demo giriş bilgileri veritabanından gelir; ek yönetici şifresi gerekmez.

## Sorun Giderme

- **Docker motoru çalışmıyor:** Docker Desktop'ın açık ve `Engine running` durumunda olduğundan emin olun.
- **Port kullanımda:** `5000` veya `5100` portunu kullanan başka uygulamayı kapatın.
- **Servis başlamıyor:** `docker compose logs -f <servis_adi>` çıktısını kontrol edin.
- **İlk açılışta `db-init` durdu:** `Exited (0)` normaldir; görevi başarıyla tamamlamıştır.
- **Temiz kurulum:** `docker compose down -v` ardından `docker compose up -d`.
