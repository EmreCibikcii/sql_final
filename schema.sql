-- ============================================================================
-- Okul Bilgi Sistemi (OBS) - Veritabanı Şeması
-- ============================================================================
-- Bu dosya, OBS sisteminin tüm tablolarını ve ilişkilerini tanımlar.
-- Normalizasyon kurallarına uygun olarak tasarlanmıştır (3NF).
-- ============================================================================

-- Bölümler Tablosu
-- Üniversitedeki tüm bölümleri tutar
CREATE TABLE bolumler (
    bolum_id SERIAL PRIMARY KEY,
    bolum_adi VARCHAR(100) NOT NULL UNIQUE,
    aciklama TEXT,
    olusturma_tarihi TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Öğretmenler (Akademisyenler) Tablosu
-- Bölümlere atanmış öğretmenleri tutar
CREATE TABLE ogretmenler (
    ogretmen_id SERIAL PRIMARY KEY,
    ad VARCHAR(50) NOT NULL,
    soyad VARCHAR(50) NOT NULL,
    bolum_id INT NOT NULL,
    email VARCHAR(100) UNIQUE,
    telefon VARCHAR(20),
    olusturma_tarihi TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (bolum_id) REFERENCES bolumler(bolum_id) ON DELETE RESTRICT
);

-- Dersler Tablosu
-- Bölümlere ait dersleri tutar
CREATE TABLE dersler (
    ders_id SERIAL PRIMARY KEY,
    ders_kodu VARCHAR(20) NOT NULL UNIQUE,
    ders_adi VARCHAR(100) NOT NULL,
    kredi INT NOT NULL CHECK (kredi > 0),
    ogretmen_id INT NOT NULL,
    bolum_id INT NOT NULL,
    kontenjan INT DEFAULT 50 CHECK (kontenjan > 0),
    olusturma_tarihi TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (ogretmen_id) REFERENCES ogretmenler(ogretmen_id) ON DELETE RESTRICT,
    FOREIGN KEY (bolum_id) REFERENCES bolumler(bolum_id) ON DELETE RESTRICT
);

-- Öğrenciler Tablosu
-- Sistemde kayıtlı tüm öğrencileri tutar
CREATE TABLE ogrenciler (
    ogrenci_id SERIAL PRIMARY KEY,
    ogrenci_no VARCHAR(20) NOT NULL UNIQUE,
    ad VARCHAR(50) NOT NULL,
    soyad VARCHAR(50) NOT NULL,
    bolum_id INT NOT NULL,
    email VARCHAR(100) UNIQUE,
    telefon VARCHAR(20),
    kayit_tarihi TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (bolum_id) REFERENCES bolumler(bolum_id) ON DELETE RESTRICT
);

-- Öğrenci Dersleri Tablosu
-- Öğrencilerin aldığı dersleri ve notlarını tutar
CREATE TABLE ogrenci_dersleri (
    kayit_id SERIAL PRIMARY KEY,
    ogrenci_id INT NOT NULL,
    ders_id INT NOT NULL,
    vize_notu NUMERIC(5, 2) CHECK (vize_notu >= 0 AND vize_notu <= 100),
    final_notu NUMERIC(5, 2) CHECK (final_notu >= 0 AND final_notu <= 100),
    yil INT NOT NULL CHECK (yil >= 2000),
    donem INT NOT NULL CHECK (donem IN (1, 2)),
    kayit_tarihi TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (ogrenci_id) REFERENCES ogrenciler(ogrenci_id) ON DELETE CASCADE,
    FOREIGN KEY (ders_id) REFERENCES dersler(ders_id) ON DELETE RESTRICT,
    UNIQUE(ogrenci_id, ders_id, yil, donem)
);

-- İndeksler - Sorgu performansını iyileştirmek için
CREATE INDEX idx_ogretmenler_bolum_id ON ogretmenler(bolum_id);
CREATE INDEX idx_dersler_ogretmen_id ON dersler(ogretmen_id);
CREATE INDEX idx_dersler_bolum_id ON dersler(bolum_id);
CREATE INDEX idx_ogrenciler_bolum_id ON ogrenciler(bolum_id);
CREATE INDEX idx_ogrenci_dersleri_ogrenci_id ON ogrenci_dersleri(ogrenci_id);
CREATE INDEX idx_ogrenci_dersleri_ders_id ON ogrenci_dersleri(ders_id);
CREATE INDEX idx_ogrenci_dersleri_yil_donem ON ogrenci_dersleri(yil, donem);

-- ============================================================================
-- Şema Tasarım Notları:
-- ============================================================================
-- 1. Normalizasyon: Tüm tablolar 3NF'ye uygun tasarlanmıştır.
--    - Tekrarlayan veriler ayrı tablolara ayrılmıştır (bolumler, ogretmenler, dersler)
--    - Her tablonun birincil anahtarı (Primary Key) vardır
--    - Foreign Key ilişkileri tutarlılığı sağlar
--
-- 2. Veri Tipleri:
--    - SERIAL: Otomatik artan kimlik numaraları için
--    - VARCHAR: Metin verileri için (ad, soyad, ders_kodu vb.)
--    - INT: Tam sayılar için (kredi, yıl, dönem)
--    - NUMERIC(5,2): Notlar için (0-100 aralığında, 2 ondalak basamak)
--    - TIMESTAMP: Tarih ve saat bilgisi için
--
-- 3. Kısıtlamalar (Constraints):
--    - NOT NULL: Zorunlu alanlar
--    - UNIQUE: Tekil değerler (ogrenci_no, ders_kodu, email)
--    - CHECK: Değer aralığı kontrolü (kredi > 0, notlar 0-100)
--    - FOREIGN KEY: Referansiyel bütünlük
--    - UNIQUE(ogrenci_id, ders_id, yil, donem): Bir öğrenci aynı dersi aynı yıl/dönemde iki kez alamaz
--
-- 4. İlişkiler:
--    - bolumler ← ogretmenler (1:N)
--    - bolumler ← dersler (1:N)
--    - bolumler ← ogrenciler (1:N)
--    - ogretmenler ← dersler (1:N)
--    - dersler ← ogrenci_dersleri (1:N)
--    - ogrenciler ← ogrenci_dersleri (1:N)
-- ============================================================================

