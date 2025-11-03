# Okul Bilgi Sistemi (OBS) - Veritabanı Projesi ""Yunusemre Çıbıkçı""

## 1. Proje Amacı ve Kapsamı

Bu proje, bir eğitim kurumunun (lise veya üniversite) temel akademik işlevlerini yönetebilecek güçlü, güvenli ve mantıksal olarak tutarlı bir **PostgreSQL veritabanı sistemi** tasarlamaktır.

### Proje Kapsamı
Sistem aşağıdaki varlıkları ve işlemleri yönetir:

- **Varlıklar**: Öğrenciler, Öğretmenler, Dersler, Bölümler, Notlar
- **İşlemler**: Öğrenci kaydı, derse yazılma, not girişi, transkript oluşturma, bölüm ders listeleme

---

## 2. Veritabanı Şeması

### 2.1 Tablolar ve İlişkiler

```
bolumler (1:N) ← ogretmenler
bolumler (1:N) ← dersler
bolumler (1:N) ← ogrenciler
ogretmenler (1:N) ← dersler
dersler (1:N) ← ogrenci_dersleri
ogrenciler (1:N) ← ogrenci_dersleri
```

### 2.2 Tablo Tanımları

#### **bolumler** - Bölümler
| Sütun | Tip | Açıklama |
|-------|-----|----------|
| bolum_id | SERIAL | Birincil anahtar |
| bolum_adi | VARCHAR(100) | Bölüm adı (UNIQUE) |
| aciklama | TEXT | Bölüm açıklaması |
| olusturma_tarihi | TIMESTAMP | Oluşturma tarihi |

#### **ogretmenler** - Öğretmenler
| Sütun | Tip | Açıklama |
|-------|-----|----------|
| ogretmen_id | SERIAL | Birincil anahtar |
| ad | VARCHAR(50) | Öğretmen adı |
| soyad | VARCHAR(50) | Öğretmen soyadı |
| bolum_id | INT | Bölüm referansı (FK) |
| email | VARCHAR(100) | E-posta (UNIQUE) |
| telefon | VARCHAR(20) | Telefon numarası |

#### **dersler** - Dersler
| Sütun | Tip | Açıklama |
|-------|-----|----------|
| ders_id | SERIAL | Birincil anahtar |
| ders_kodu | VARCHAR(20) | Ders kodu (UNIQUE) |
| ders_adi | VARCHAR(100) | Ders adı |
| kredi | INT | Kredi sayısı (>0) |
| ogretmen_id | INT | Öğretmen referansı (FK) |
| bolum_id | INT | Bölüm referansı (FK) |
| kontenjan | INT | Kontenjan (>0, default: 50) |

#### **ogrenciler** - Öğrenciler
| Sütun | Tip | Açıklama |
|-------|-----|----------|
| ogrenci_id | SERIAL | Birincil anahtar |
| ogrenci_no | VARCHAR(20) | Öğrenci numarası (UNIQUE) |
| ad | VARCHAR(50) | Öğrenci adı |
| soyad | VARCHAR(50) | Öğrenci soyadı |
| bolum_id | INT | Bölüm referansı (FK) |
| email | VARCHAR(100) | E-posta (UNIQUE) |
| telefon | VARCHAR(20) | Telefon numarası |

#### **ogrenci_dersleri** - Öğrenci Dersleri
| Sütun | Tip | Açıklama |
|-------|-----|----------|
| kayit_id | SERIAL | Birincil anahtar |
| ogrenci_id | INT | Öğrenci referansı (FK) |
| ders_id | INT | Ders referansı (FK) |
| vize_notu | NUMERIC(5,2) | Vize notu (0-100) |
| final_notu | NUMERIC(5,2) | Final notu (0-100) |
| yil | INT | Akademik yıl |
| donem | INT | Dönem (1 veya 2) |

---

## 3. Normalizasyon Kararları

Veritabanı şeması **3. Normal Form (3NF)** kurallarına uygun tasarlanmıştır:

1. **1NF (Birinci Normal Form)**: Her sütun atomik değerler içerir
2. **2NF (İkinci Normal Form)**: Tüm sütunlar birincil anahtara tam bağımlıdır
3. **3NF (Üçüncü Normal Form)**: Sütunlar birbirinden bağımsızdır

### Normalizasyon Örnekleri

- **Bölümler ayrı tablo**: Tekrarlayan bölüm verilerini önlemek
- **Öğretmenler ayrı tablo**: Öğretmen bilgilerini merkezi olarak yönetmek
- **Dersler ayrı tablo**: Ders bilgilerini tekrar etmemek
- **Öğrenci Dersleri ayrı tablo**: Çok-çok ilişkisini yönetmek

---

## 4. PostgreSQL Özellikleri

### 4.1 Fonksiyonlar (Functions)

#### `fn_harf_notu_hesapla(vize, final)`
Sayısal notu harf notuna dönüştürür.
- **Formül**: (Vize × 0.4) + (Final × 0.6)
- **Dönüş**: AA, BA, BB, CB, CC, DC, DD, FF

```sql
SELECT fn_harf_notu_hesapla(70, 80);  -- Sonuç: BB
```

#### `fn_ders_gecme_durumu(vize, final)`
Dersi geçip geçmediğini belirler.
- **Koşul**: Ortalama ≥ 50 VE Final ≥ 45
- **Dönüş**: 'Geçti' veya 'Kaldı'

```sql
SELECT fn_ders_gecme_durumu(70, 80);  -- Sonuç: Geçti
```

#### `fn_ortalama_hesapla(vize, final)`
Sayısal ortalamayı hesaplar.
- **Dönüş**: NUMERIC(5,2)

```sql
SELECT fn_ortalama_hesapla(70, 80);  -- Sonuç: 76.00
```

### 4.2 Stored Procedure'ler (Procedures)

#### `sp_ogrenci_derse_kayit(ogrenci_id, ders_id, yil, donem)`
Öğrenciyi derse kaydeder.
- **Kontrol 1**: Öğrenci dersi daha önce almış mı?
- **Kontrol 2**: Dersin kontenjanı doldu mu?

```sql
CALL sp_ogrenci_derse_kayit(1, 5, 2024, 2);
```

#### `sp_not_girisi(kayit_id, vize, final)`
Öğrencinin notlarını günceller.
- **Kontrol**: Notlar 0-100 aralığında mı?

```sql
CALL sp_not_girisi(1, 75, 82);
```

#### `sp_ogrenci_bilgisi_guncelle(ogrenci_id, ad, soyad, email, telefon)`
Öğrenci bilgilerini günceller.

```sql
CALL sp_ogrenci_bilgisi_guncelle(1, 'Ali', 'Yıldız', 'ali@email.com', '0532-111-1111');
```

### 4.3 Görünümler (Views)

#### `view_transkript`
Öğrencinin tüm transkript bilgilerini gösterir.

```sql
SELECT * FROM view_transkript WHERE ogrenci_no = '20240001';
```

#### `view_bolum_ders_listesi`
Bölümlerin ders programını gösterir.

```sql
SELECT * FROM view_bolum_ders_listesi WHERE bolum_adi = 'Bilgisayar Mühendisliği';
```

#### `view_ogrenci_ders_listesi`
Öğrencinin aldığı dersleri gösterir.

#### `view_ogretmen_ders_listesi`
Öğretmenin verdiği dersleri gösterir.

#### `view_bolum_istatistikleri`
Bölüm istatistiklerini gösterir.

#### `view_ders_basari_istatistikleri`
Ders başarı istatistiklerini gösterir.

#### `view_ogrenci_basari_ozeti`
Öğrenci başarı özetini gösterir.

---

## 5. Dosya Yapısı

```

├── schema.sql              # Veritabanı şeması (CREATE TABLE)
├── data.sql                # Örnek veriler (INSERT INTO)
├── logic.sql               # Fonksiyonlar ve Prosedürler
├── views.sql               # Görünümler (Views)
├── test_queries.sql        # Test sorguları
└── README.md               # Bu dosya
```

---

## 6. Kurulum ve Kullanım

### 6.1 Veritabanı Oluşturma

```bash
# PostgreSQL'e bağlan
psql -U postgres

# Veritabanı oluştur
CREATE DATABASE obs_db;

# Veritabanına bağlan
\c obs_db
```

### 6.2 Şema Yükleme

```bash
# Şema dosyasını yükle
psql -U postgres -d obs_db -f schema.sql

# Örnek verileri yükle
psql -U postgres -d obs_db -f data.sql

# Fonksiyonları ve prosedürleri yükle
psql -U postgres -d obs_db -f logic.sql

# View'ları yükle
psql -U postgres -d obs_db -f views.sql
```

### 6.3 Test Sorguları Çalıştırma

```bash
# Test sorguları dosyasını yükle
psql -U postgres -d obs_db -f test_queries.sql
```

---

## 7. Örnek Kullanım Senaryoları

### Senaryo 1: Yeni Öğrenci Kaydı
```sql
INSERT INTO ogrenciler (ogrenci_no, ad, soyad, bolum_id, email, telefon)
VALUES ('20240011', 'Yeni', 'Öğrenci', 1, 'yeni@student.uni.edu.tr', '0532-201-0011');
```

### Senaryo 2: Öğrenciyi Derse Kaydet
```sql
CALL sp_ogrenci_derse_kayit(11, 1, 2024, 1);
```

### Senaryo 3: Not Girişi
```sql
CALL sp_not_girisi(1, 75, 82);
```

### Senaryo 4: Transkript Görüntüle
```sql
SELECT * FROM view_transkript WHERE ogrenci_no = '20240001';
```

### Senaryo 5: Bölüm İstatistikleri
```sql
SELECT * FROM view_bolum_istatistikleri;
```

---

## 8. Kısıtlamalar ve Validasyonlar

| Kısıtlama | Açıklama |
|-----------|----------|
| NOT NULL | Zorunlu alanlar (ad, soyad, ders_kodu vb.) |
| UNIQUE | Tekil değerler (ogrenci_no, ders_kodu, email) |
| CHECK | Değer aralığı (kredi > 0, notlar 0-100) |
| FOREIGN KEY | Referansiyel bütünlük |
| UNIQUE(ogrenci_id, ders_id, yil, donem) | Bir öğrenci aynı dersi aynı yıl/dönemde iki kez alamaz |

---

## 9. İndeksler

Sorgu performansını iyileştirmek için aşağıdaki indeksler oluşturulmuştur:

- `idx_ogretmenler_bolum_id`
- `idx_dersler_ogretmen_id`
- `idx_dersler_bolum_id`
- `idx_ogrenciler_bolum_id`
- `idx_ogrenci_dersleri_ogrenci_id`
- `idx_ogrenci_dersleri_ders_id`
- `idx_ogrenci_dersleri_yil_donem`

---

## 10. Notlandırma Sistemi

### Harf Notu Dönüşümü
| Ortalama | Harf Notu |
|----------|-----------|
| 90-100 | AA |
| 85-89 | BA |
| 80-84 | BB |
| 75-79 | CB |
| 70-74 | CC |
| 60-69 | DC |
| 50-59 | DD |
| 0-49 | FF |

### Geçme Koşulu
- Ortalama ≥ 50 **VE** Final ≥ 45

---





