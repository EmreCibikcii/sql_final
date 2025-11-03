# OBS (Okul Bilgi Sistemi) - Proje Tamamlama Raporu

**Tamamlama Tarihi**: 03.11.2025
**Proje Adı**: Okul Bilgi Sistemi (OBS) Çekirdeği
**Yapan Kişi** : Yunusemre Çıbıkçı
**Veritabanı**: PostgreSQL
**Dil**: PL/pgSQL

---

##  Teslim Edilen Dosyalar

### SQL Dosyaları (4 adet)

#### 1.  schema.sql
- **Amaç**: Veritabanı şeması
- **İçerik**: 
  - 5 tablo (bolumler, ogretmenler, dersler, ogrenciler, ogrenci_dersleri)
  - Foreign Key ilişkileri
  - Kısıtlamalar (CHECK, UNIQUE, NOT NULL)
  - 7 performans indeksi
- **Satır**: ~120
- **Durum**:  TAMAMLANDI

#### 2.  data.sql
- **Amaç**: Örnek veriler
- **İçerik**:
  - 5 bölüm
  - 7 öğretmen
  - 10 ders
  - 10 öğrenci
  - 30+ öğrenci-ders kaydı (notlar ile)
- **Satır**: ~100
- **Durum**:  TAMAMLANDI

#### 3.  logic.sql
- **Amaç**: Fonksiyonlar ve prosedürler
- **Fonksiyonlar** (3):
  - `fn_harf_notu_hesapla()` - Harf notu dönüşümü
  - `fn_ders_gecme_durumu()` - Geçme/Kalma kontrolü
  - `fn_ortalama_hesapla()` - Ortalama hesaplama
- **Prosedürler** (3):
  - `sp_ogrenci_derse_kayit()` - Öğrenci kaydı (validasyon ile)
  - `sp_not_girisi()` - Not girişi (kontrol ile)
  - `sp_ogrenci_bilgisi_guncelle()` - Bilgi güncelleme
- **Satır**: ~180
- **Durum**:  TAMAMLANDI

#### 4.  views.sql
- **Amaç**: Görünümler
- **Görünümler** (7):
  - `view_transkript` - Öğrenci transkripti
  - `view_bolum_ders_listesi` - Bölüm ders programı
  - `view_ogrenci_ders_listesi` - Öğrenci dersleri
  - `view_ogretmen_ders_listesi` - Öğretmen dersleri
  - `view_bolum_istatistikleri` - Bölüm istatistikleri
  - `view_ders_basari_istatistikleri` - Ders başarı istatistikleri
  - `view_ogrenci_basari_ozeti` - Öğrenci başarı özeti
- **Satır**: ~150
- **Durum**:  TAMAMLANDI

#### 5.  test_queries.sql
- **Amaç**: Test sorguları
- **İçerik**:
  - Temel DML işlemleri
  - GROUP BY örnekleri
  - JOIN örnekleri
  - Fonksiyon testleri
  - Prosedür testleri
  - View testleri
  - Karmaşık sorgular
- **Satır**: ~200


### Dokumentasyon Dosyaları (5 adet)

#### 6.  README.md
- **Amaç**: Proje dokumentasyonu
- **İçerik**:
  - Proje amacı ve kapsamı
  - Veritabanı şeması detayları
  - Normalizasyon kararları
  - PostgreSQL özellikleri
  - Kurulum ve kullanım rehberi
  - Örnek senaryolar
- **Satır**: ~300
- **Durum**:  TAMAMLANDI

#### 7.  SETUP_GUIDE.md
- **Amaç**: Kurulum rehberi
- **İçerik**:
  - PostgreSQL kurulumu
  - Veritabanı oluşturma
  - Dosyaları yükleme
  - Doğrulama adımları
  - Sorun giderme
  - Yedekleme ve geri yükleme
- **Satır**: ~250
- **Durum**:  TAMAMLANDI

#### 8.  QUICK_START.md
- **Amaç**: Hızlı başlangıç rehberi
- **İçerik**:
  - 5 dakikada kurulum
  - Sık kullanılan sorgular
  - Sık kullanılan prosedürler
  - Sık kullanılan fonksiyonlar
  - Veri ekleme/sorgulama/silme örnekleri
- **Satır**: ~200


#### 9.  PROJECT_SUMMARY.md
- **Amaç**: Proje özeti
- **İçerik**:
  - Proje bilgileri
  - Tamamlanan görevler
  - İstatistikler
  - Normalizasyon kararları
  - Veri güvenliği
  - Öğrenilen konular
- **Satır**: ~300

#### 10.  INDEX.md
- **Amaç**: Proje dosyaları rehberi
- **İçerik**:
  - Dosya açıklamaları
  - Hızlı navigasyon
  - Veritabanı nesneleri
  - Yükleme sırası
  - Öğrenme yolu
- **Satır**: ~200
- **Durum**:  TAMAMLANDI

---

## 📊 Proje İstatistikleri

### Veritabanı Nesneleri
| Nesne Türü | Sayı |
|-----------|------|
| Tablolar | 5 |
| Fonksiyonlar | 3 |
| Prosedürler | 3 |
| Görünümler | 7 |
| İndeksler | 7 |
| **Toplam** | **25** |

### Veri Nesneleri
| Nesne | Sayı |
|-------|------|
| Bölümler | 5 |
| Öğretmenler | 7 |
| Dersler | 10 |
| Öğrenciler | 10 |
| Öğrenci-Ders Kayıtları | 30+ |

### Kod Satırları
| Dosya | Satır |
|-------|-------|
| schema.sql | ~120 |
| data.sql | ~100 |
| logic.sql | ~180 |
| views.sql | ~150 |
| test_queries.sql | ~200 |
| README.md | ~300 |
| SETUP_GUIDE.md | ~250 |
| QUICK_START.md | ~200 |
| PROJECT_SUMMARY.md | ~300 |
| INDEX.md | ~200 |
| **Toplam** | **~2000** |

---

##  Tamamlanan Gereksinimler

### A. Veritabanı Şeması ve Temel İşlemler
- [x] Tablo oluşturma (CREATE TABLE)
- [x] ALTER TABLE işlemleri
- [x] Foreign Key ilişkileri
- [x] Veri tipleri seçimi (SERIAL, VARCHAR, INT, NUMERIC)
- [x] Kısıtlamalar (CHECK, UNIQUE, NOT NULL)
- [x] Temel DML işlemleri (INSERT, UPDATE, DELETE)
- [x] Filtreleme (WHERE)

### B. Gruplama ve JOIN İşlemleri
- [x] GROUP BY kullanımı
- [x] Toplama fonksiyonları (COUNT, AVG, SUM)
- [x] INNER JOIN
- [x] LEFT JOIN
- [x] Çoklu JOIN işlemleri

### C. Gelişmiş PostgreSQL Özellikleri

#### 1. Fonksiyonlar (Functions)
- [x] `fn_harf_notu_hesapla()` - Harf notu dönüşümü
- [x] `fn_ders_gecme_durumu()` - Geçme/Kalma kontrolü
- [x] `fn_ortalama_hesapla()` - Ortalama hesaplama
- [x] PL/pgSQL yazma
- [x] CASE ifadeleri
- [x] IMMUTABLE fonksiyonlar

#### 2. Stored Procedure'ler (Procedures)
- [x] `sp_ogrenci_derse_kayit()` - Öğrenci kaydı
  - Kontrol: Öğrenci dersi daha önce almış mı?
  - Kontrol: Kontenjan doldu mu?
  - RAISE EXCEPTION ile hata yönetimi
- [x] `sp_not_girisi()` - Not girişi
  - Validasyon: Notlar 0-100 aralığında mı?
  - Hata yönetimi
- [x] `sp_ogrenci_bilgisi_guncelle()` - Bilgi güncelleme
  - COALESCE ile opsiyonel parametreler

#### 3. Görünümler (Views)
- [x] `view_transkript` - Transkript bilgileri
- [x] `view_bolum_ders_listesi` - Bölüm ders programı
- [x] `view_ogrenci_ders_listesi` - Öğrenci dersleri
- [x] `view_ogretmen_ders_listesi` - Öğretmen dersleri
- [x] `view_bolum_istatistikleri` - Bölüm istatistikleri
- [x] `view_ders_basari_istatistikleri` - Ders başarı istatistikleri
- [x] `view_ogrenci_basari_ozeti` - Öğrenci başarı özeti

### D. Proje Çıktıları
- [x] SQL DDL Dosyası (schema.sql)
- [x] SQL DML Dosyası (data.sql)
- [x] Fonksiyon/Prosedür Dosyası (logic.sql)
- [x] View Dosyası (views.sql)
- [x] Test Sorguları Dosyası (test_queries.sql)
- [x] Kısa Rapor (README.md + PROJECT_SUMMARY.md)
- [x] Kurulum Rehberi (SETUP_GUIDE.md)
- [x] Hızlı Başlangıç (QUICK_START.md)
- [x] Proje İndeksi (INDEX.md)

---

##  Normalizasyon

 **3. Normal Form (3NF)** kurallarına tam uyum:
- 1NF: Tüm sütunlar atomik değerler içerir
- 2NF: Tüm sütunlar birincil anahtara tam bağımlıdır
- 3NF: Sütunlar birbirinden bağımsızdır

---

## 🔒 Veri Güvenliği ve Bütünlüğü

 Tüm kısıtlamalar uygulanmıştır:
- NOT NULL kısıtlamaları
- UNIQUE kısıtlamaları
- CHECK kısıtlamaları
- FOREIGN KEY ilişkileri
- PRIMARY KEY tanımları

 İş mantığı kontrolü:
- Öğrenci aynı dersi aynı yıl/dönemde iki kez alamaz
- Kontenjan kontrolü
- Not aralığı kontrolü (0-100)
- Final notu geçme koşulu (≥45)

---

## 📚 Öğrenilen PostgreSQL Konuları

 DDL (Data Definition Language)
 DML (Data Manipulation Language)
 Fonksiyonlar (Functions)
 Prosedürler (Procedures)
 Görünümler (Views)
 İndeksler (Indexes)
 Kısıtlamalar (Constraints)
 İlişkiler (Relationships)
 Normalizasyon (Normalization)

---

### Kurulum Adımları
1. QUICK_START.md dosyasını aç
2. Adım 1-4'ü takip et
3. Veritabanı hazır!

### Dosya Yükleme Sırası
1. schema.sql
2. data.sql
3. logic.sql
4. views.sql
5. test_queries.sql (opsiyonel)

---

##  Kontrol Listesi

- [x] Tüm SQL dosyaları oluşturuldu
- [x] Tüm dokumentasyon dosyaları oluşturuldu
- [x] Tüm gereksinimler karşılandı
- [x] Normalizasyon kurallarına uyuldu
- [x] Veri güvenliği sağlandı
- [x] Test sorguları hazırlandı
- [x] Kurulum rehberi yazıldı
- [x] Hızlı başlangıç rehberi yazıldı

### Proje Özellikleri
 Tam normalizasyon (3NF)
 Referansiyel bütünlük
 İş mantığı kontrolü
 Hata yönetimi
 Performans optimizasyonu
 Veri güvenliği
 Kapsamlı dokumentasyon
 Test sorguları
 Kurulum rehberi

---

- **Kurulum Sorunları**: SETUP_GUIDE.md → "Sorun Giderme"
- **Hızlı Referans**: QUICK_START.md
- **Detaylı Bilgi**: README.md
- **Teknik Detaylar**: PROJECT_SUMMARY.md
- **Dosya Rehberi**: INDEX.md



