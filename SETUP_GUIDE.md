# OBS Veritabanı Sistemi - Kurulum Rehberi

## Adım 1: PostgreSQL Kurulumu

### Windows'ta PostgreSQL Kurulumu

1. [PostgreSQL İndir](https://www.postgresql.org/download/windows/)
2. İndirilen dosyayı çalıştır
3. Kurulum sırasında:
   - **Superuser Password**: Güçlü bir şifre belirle (örn: postgres123)
   - **Port**: 5432 (varsayılan)
   - **Locale**: Turkish, Turkey

### PostgreSQL Doğrulama

```bash
# PostgreSQL sürümünü kontrol et
psql --version

# PostgreSQL'e bağlan
psql -U postgres
```

---

## Adım 2: Veritabanı Oluşturma

### Yöntem 1: psql Komut Satırı

```bash
# PostgreSQL'e bağlan
psql -U postgres

# Veritabanı oluştur
CREATE DATABASE obs_db;

# Veritabanını listele
\l

# obs_db'ye bağlan
\c obs_db

# Şeması yükle
\i 'C:/Users/yunus/PycharmProjects/PythonProject1/schema.sql'

# Örnek verileri yükle
\i 'C:/Users/yunus/PycharmProjects/PythonProject1/data.sql'

# Fonksiyonları yükle
\i 'C:/Users/yunus/PycharmProjects/PythonProject1/logic.sql'

# View'ları yükle
\i 'C:/Users/yunus/PycharmProjects/PythonProject1/views.sql'

# Çıkış
\q
```

### Yöntem 2: Batch Dosyası (Windows)

`setup.bat` dosyası oluştur:

```batch
@echo off
REM OBS Veritabanı Kurulum Dosyası

set PGUSER=postgres
set PGPASSWORD=postgres123
set PGHOST=localhost
set PGPORT=5432

echo Veritabanı olusturuluyor...
createdb -U postgres obs_db

echo Sema yukleniyor...
psql -U postgres -d obs_db -f schema.sql

echo Ornek veriler yukleniyor...
psql -U postgres -d obs_db -f data.sql

echo Fonksiyonlar yukleniyor...
psql -U postgres -d obs_db -f logic.sql

echo Viewlar yukleniyor...
psql -U postgres -d obs_db -f views.sql

echo Kurulum tamamlandi!
pause
```

Çalıştır:
```bash
setup.bat
```

---

## Adım 3: Veritabanı Doğrulama

### Tabloları Kontrol Et

```sql
-- obs_db'ye bağlı olarak çalıştır
\c obs_db

-- Tüm tabloları listele
\dt

-- Tablo yapısını göster
\d bolumler
\d ogretmenler
\d dersler
\d ogrenciler
\d ogrenci_dersleri
```

### Örnek Sorgu Çalıştır

```sql
-- Bölümleri listele
SELECT * FROM bolumler;

-- Öğrencileri listele
SELECT * FROM ogrenciler;

-- Dersleri listele
SELECT * FROM dersler;

-- Öğrenci dersleri listele
SELECT * FROM ogrenci_dersleri;
```

---

## Adım 4: Fonksiyonları Test Et

```sql
-- Harf notu hesapla
SELECT fn_harf_notu_hesapla(70, 80);

-- Geçme durumu kontrol et
SELECT fn_ders_gecme_durumu(70, 80);

-- Ortalama hesapla
SELECT fn_ortalama_hesapla(70, 80);
```

---

## Adım 5: Prosedürleri Test Et

```sql
-- Öğrenci derse kayıt
CALL sp_ogrenci_derse_kayit(1, 5, 2024, 2);

-- Not girişi
CALL sp_not_girisi(1, 75, 82);

-- Öğrenci bilgisi güncelle
CALL sp_ogrenci_bilgisi_guncelle(1, 'Ali', 'Yıldız', 'ali@email.com', '0532-111-1111');
```

---

## Adım 6: View'ları Test Et

```sql
-- Transkript view
SELECT * FROM view_transkript WHERE ogrenci_no = '20240001';

-- Bölüm ders listesi
SELECT * FROM view_bolum_ders_listesi;

-- Öğrenci ders listesi
SELECT * FROM view_ogrenci_ders_listesi;

-- Bölüm istatistikleri
SELECT * FROM view_bolum_istatistikleri;

-- Ders başarı istatistikleri
SELECT * FROM view_ders_basari_istatistikleri;

-- Öğrenci başarı özeti
SELECT * FROM view_ogrenci_basari_ozeti;
```

---

## Adım 7: Veritabanını Yedekle

### Yedek Oluştur

```bash
# Tüm veritabanını yedekle
pg_dump -U postgres obs_db > obs_db_backup.sql

# Sadece şemayı yedekle
pg_dump -U postgres -s obs_db > obs_db_schema_backup.sql

# Sadece verileri yedekle
pg_dump -U postgres -a obs_db > obs_db_data_backup.sql
```

### Yedekten Geri Yükle

```bash
# Yedekten geri yükle
psql -U postgres obs_db < obs_db_backup.sql
```

---

## Adım 8: Veritabanını Sıfırla

### Tüm Verileri Sil

```sql
-- obs_db'ye bağlı olarak çalıştır
\c obs_db

-- Tüm tabloları sil
DROP TABLE IF EXISTS ogrenci_dersleri CASCADE;
DROP TABLE IF EXISTS dersler CASCADE;
DROP TABLE IF EXISTS ogrenciler CASCADE;
DROP TABLE IF EXISTS ogretmenler CASCADE;
DROP TABLE IF EXISTS bolumler CASCADE;

-- Tüm fonksiyonları sil
DROP FUNCTION IF EXISTS fn_harf_notu_hesapla(NUMERIC, NUMERIC) CASCADE;
DROP FUNCTION IF EXISTS fn_ders_gecme_durumu(NUMERIC, NUMERIC) CASCADE;
DROP FUNCTION IF EXISTS fn_ortalama_hesapla(NUMERIC, NUMERIC) CASCADE;

-- Tüm prosedürleri sil
DROP PROCEDURE IF EXISTS sp_ogrenci_derse_kayit(INT, INT, INT, INT) CASCADE;
DROP PROCEDURE IF EXISTS sp_not_girisi(INT, NUMERIC, NUMERIC) CASCADE;
DROP PROCEDURE IF EXISTS sp_ogrenci_bilgisi_guncelle(INT, VARCHAR, VARCHAR, VARCHAR, VARCHAR) CASCADE;

-- Tüm view'ları sil
DROP VIEW IF EXISTS view_transkript CASCADE;
DROP VIEW IF EXISTS view_bolum_ders_listesi CASCADE;
DROP VIEW IF EXISTS view_ogrenci_ders_listesi CASCADE;
DROP VIEW IF EXISTS view_ogretmen_ders_listesi CASCADE;
DROP VIEW IF EXISTS view_bolum_istatistikleri CASCADE;
DROP VIEW IF EXISTS view_ders_basari_istatistikleri CASCADE;
DROP VIEW IF EXISTS view_ogrenci_basari_ozeti CASCADE;
```

---

## Adım 9: Veritabanını Yeniden Kur

```bash
# Veritabanını sil
dropdb -U postgres obs_db

# Veritabanını yeniden oluştur
createdb -U postgres obs_db

# Tüm dosyaları yükle
psql -U postgres -d obs_db -f schema.sql
psql -U postgres -d obs_db -f data.sql
psql -U postgres -d obs_db -f logic.sql
psql -U postgres -d obs_db -f views.sql
```

---

## Sorun Giderme

### Sorun 1: "psql: command not found"
**Çözüm**: PostgreSQL bin klasörünü PATH'e ekle
```bash
# Windows
set PATH=%PATH%;C:\Program Files\PostgreSQL\15\bin
```

### Sorun 2: "FATAL: Ident authentication failed"
**Çözüm**: Şifre ile bağlan
```bash
psql -U postgres -W
```

### Sorun 3: "Database already exists"
**Çözüm**: Veritabanını sil ve yeniden oluştur
```bash
dropdb -U postgres obs_db
createdb -U postgres obs_db
```

### Sorun 4: "Permission denied"
**Çözüm**: Dosya yolunu kontrol et ve tırnak işareti kullan
```bash
psql -U postgres -d obs_db -f "C:/Users/yunus/PycharmProjects/PythonProject1/schema.sql"
```

---

## Faydalı PostgreSQL Komutları

```sql
-- Veritabanlarını listele
\l

-- Tablolari listele
\dt

-- Tablo yapısını göster
\d tablo_adi

-- Fonksiyonları listele
\df

-- Prosedürleri listele
\df+ sp_*

-- View'ları listele
\dv

-- İndeksleri listele
\di

-- Sorgu sonucunu dosyaya kaydet
\o output.txt
SELECT * FROM bolumler;
\o

-- Sorgu zamanını göster
\timing

-- Veritabanı boyutunu göster
SELECT pg_size_pretty(pg_database_size('obs_db'));

-- Tablo boyutunu göster
SELECT pg_size_pretty(pg_total_relation_size('ogrenciler'));
```

---

## Başarılı Kurulum Kontrol Listesi

- [ ] PostgreSQL kurulu ve çalışıyor
- [ ] obs_db veritabanı oluşturuldu
- [ ] schema.sql yüklendi (5 tablo oluşturuldu)
- [ ] data.sql yüklendi (örnek veriler eklendi)
- [ ] logic.sql yüklendi (3 fonksiyon, 3 prosedür oluşturuldu)
- [ ] views.sql yüklendi (7 view oluşturuldu)
- [ ] Fonksiyonlar test edildi
- [ ] Prosedürler test edildi
- [ ] View'lar test edildi
- [ ] Yedek dosyası oluşturuldu

---

**Kurulum Tamamlandı!** 🎉

Artık OBS veritabanı sistemi kullanmaya hazırsınız.

