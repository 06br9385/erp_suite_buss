# ERP Suite — Demo Kurulumu (Docker)

> ### Kendi kendine çalışan ERP.
> **Uygulamayla birlikte yazılım ekibine ve beyaz yakaya veda edin.**
>
> **Satıştan üretime, muhasebeden e-belgeye ERP'nin tamamını tek komutla keşfedin.** Kurulum gerektirmez, kaynak koda ihtiyaç duymaz; dakikalar içinde kendi demo ortamınızı çalıştırın.
>
> **Üstelik ERP içindeki AI Asistan canlı verilerinizle çalışır, yazma işlemlerini onayınızla uygular; hata ve iyileştirme talepleri görev panosu üzerinden kendi kendini iyileştiren geliştirme akışına düşer.**

ERP Suite demo ortamını **kaynak koda ihtiyaç duymadan** public Docker imajlarıyla çalıştırmak için temel kurulum.

## Hızlı Kurulum

**Gereksinimler:** Docker Desktop (Windows/macOS) veya Docker Engine + Compose v2 (Linux); `5000` ve `5100` portları boş olmalı.

```bash
git clone https://github.com/06br9385/erp_suite_buss.git
cd erp_suite_buss
cp .env.example .env
docker compose up -d
```

> Windows PowerShell: `Copy-Item .env.example .env`

İlk açılış 1–2 dakika sürebilir; durum için `docker compose ps`. Zorunlu `.env` değerleri: `MSSQL_SA_PASSWORD`, `JWT_KEY`, `EDOCUMENT_ENCRYPTION_KEY`, `AI_ENCRYPTION_KEY` (detaylar [`.env.example`](.env.example)).

## Erişim

- **Web:** http://localhost:5100
- **API Gateway:** http://localhost:5000
- **Giriş:** `demo` / `demo` — Firma kodu: `ERP003`
- Demo yalnızca `ERP_Demo` veritabanını kullanır; kullanıcı/firma yönetimi kapalıdır.

## Güncelleme, Durdurma ve Sıfırlama

```bash
# Güncelle (yeni imaj etiketi için önce git pull)
git pull
docker compose up -d

# Durdur (veriler korunur)
docker compose down

# Verilerle birlikte sıfırla
docker compose down -v
docker compose up -d
```

## Daha Fazla

- [Ürün Tanıtımı ve Özellikler](docs/tanitim.md) — Kendi kendini iyileştiren ERP, AI Asistan, modüller ve sektörler
- [Uygulama Görselleri](docs/uygulama-gorselleri.md) — Gerçek ekran görüntüleri
