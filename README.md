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

3. İmajları indirip servisleri başlatın:

```bash
docker compose pull
docker compose up -d
```

İlk başlatmada SQL Server'ın hazır olması ve `ERP_Demo` veritabanının geri yüklenmesi 1–2 dakika sürebilir. Durumu izlemek için:

```bash
docker compose ps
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

## Durdurma, Güncelleme ve Sıfırlama

Servisleri durdurmak için (veritabanı korunur):

```bash
docker compose down
```

Yeni sürüme güncellemek için:

```bash
docker compose pull
docker compose up -d
```

<img width="670" height="812" alt="image" src="https://github.com/user-attachments/assets/a8252371-84c1-4dfb-81c4-4f5049541048" />

<img width="1912" height="862" alt="image" src="https://github.com/user-attachments/assets/9c071469-79b9-4bf2-8741-585dd49688d5" />

<img width="1910" height="852" alt="image" src="https://github.com/user-attachments/assets/4ca7b833-01f9-4de8-ad3b-eba8e93408d5" />

<img width="1902" height="857" alt="image" src="https://github.com/user-attachments/assets/867facf5-bc9e-43c7-8b80-3e7ce458ab0c" />

<img width="1895" height="860" alt="image" src="https://github.com/user-attachments/assets/c66299bd-16cb-464b-a322-0c5a26edee53" />

<img width="1887" height="857" alt="image" src="https://github.com/user-attachments/assets/31ffbbad-9a39-4c82-a4a7-6572a42164c2" />

<img width="1901" height="856" alt="image" src="https://github.com/user-attachments/assets/79753237-b971-4e41-9f64-e08b2a6e8098" />


Veritabanı dahil tüm yerel verileri silip sıfırdan başlatmak için:

```bash
docker compose down -v
docker compose up -d
```
