-- ============================================================================
-- Okul Bilgi Sistemi (OBS) - Görünümler (Views)
-- ============================================================================
-- Bu dosya, sık kullanılan karmaşık sorguları soyutlayan view'ları içerir.
-- View'lar, veri güvenliği ve sorgu basitliği sağlar.
-- ============================================================================

-- ============================================================================
-- VIEW 1: Transkript Görünümü
-- ============================================================================
-- Amaç: Bir öğrencinin tüm transkript bilgilerini hazırlar
-- İçerik: Öğrenci numarası, adı-soyadı, ders bilgileri, notlar, yıl, dönem
-- Kullanım: SELECT * FROM view_transkript WHERE ogrenci_no = '20240001';
CREATE OR REPLACE VIEW view_transkript AS
SELECT 
    o.ogrenci_no,
    o.ad || ' ' || o.soyad AS ogrenci_ad_soyad,
    d.ders_kodu,
    d.ders_adi,
    d.kredi,
    od.vize_notu,
    od.final_notu,
    fn_ortalama_hesapla(od.vize_notu, od.final_notu) AS ortalama_notu,
    fn_harf_notu_hesapla(od.vize_notu, od.final_notu) AS harf_notu,
    fn_ders_gecme_durumu(od.vize_notu, od.final_notu) AS gecme_durumu,
    od.yil,
    od.donem,
    b.bolum_adi
FROM ogrenci_dersleri od
JOIN ogrenciler o ON od.ogrenci_id = o.ogrenci_id
JOIN dersler d ON od.ders_id = d.ders_id
JOIN bolumler b ON o.bolum_id = b.bolum_id
ORDER BY o.ogrenci_no, od.yil, od.donem, d.ders_kodu;

-- ============================================================================
-- VIEW 2: Bölüm Ders Listesi Görünümü
-- ============================================================================
-- Amaç: Bölümlerin ders programını gösterir
-- İçerik: Bölüm adı, ders kodu, ders adı, kredi, öğretmen adı-soyadı
-- Kullanım: SELECT * FROM view_bolum_ders_listesi WHERE bolum_adi = 'Bilgisayar Mühendisliği';
CREATE OR REPLACE VIEW view_bolum_ders_listesi AS
SELECT 
    b.bolum_adi,
    d.ders_kodu,
    d.ders_adi,
    d.kredi,
    og.ad || ' ' || og.soyad AS ogretmen_ad_soyad,
    d.kontenjan
FROM dersler d
JOIN bolumler b ON d.bolum_id = b.bolum_id
JOIN ogretmenler og ON d.ogretmen_id = og.ogretmen_id
ORDER BY b.bolum_adi, d.ders_kodu;

-- ============================================================================
-- VIEW 3: Öğrenci Ders Listesi Görünümü
-- ============================================================================
-- Amaç: Bir öğrencinin aldığı tüm dersleri ve notlarını gösterir
-- İçerik: Öğrenci bilgileri, ders bilgileri, notlar
-- Kullanım: SELECT * FROM view_ogrenci_ders_listesi WHERE ogrenci_no = '20240001';
CREATE OR REPLACE VIEW view_ogrenci_ders_listesi AS
SELECT 
    o.ogrenci_no,
    o.ad || ' ' || o.soyad AS ogrenci_ad_soyad,
    b.bolum_adi,
    d.ders_kodu,
    d.ders_adi,
    d.kredi,
    od.vize_notu,
    od.final_notu,
    fn_ortalama_hesapla(od.vize_notu, od.final_notu) AS ortalama_notu,
    fn_harf_notu_hesapla(od.vize_notu, od.final_notu) AS harf_notu,
    od.yil,
    od.donem
FROM ogrenci_dersleri od
JOIN ogrenciler o ON od.ogrenci_id = o.ogrenci_id
JOIN dersler d ON od.ders_id = d.ders_id
JOIN bolumler b ON o.bolum_id = b.bolum_id
ORDER BY o.ogrenci_no, od.yil DESC, od.donem DESC, d.ders_kodu;

-- ============================================================================
-- VIEW 4: Öğretmen Ders Listesi Görünümü
-- ============================================================================
-- Amaç: Bir öğretmenin verdiği dersleri ve öğrenci sayısını gösterir
-- İçerik: Öğretmen bilgileri, ders bilgileri, kayıtlı öğrenci sayısı
-- Kullanım: SELECT * FROM view_ogretmen_ders_listesi WHERE ogretmen_ad_soyad = 'Ahmet Yılmaz';
CREATE OR REPLACE VIEW view_ogretmen_ders_listesi AS
SELECT 
    og.ogretmen_id,
    og.ad || ' ' || og.soyad AS ogretmen_ad_soyad,
    b.bolum_adi,
    d.ders_kodu,
    d.ders_adi,
    d.kredi,
    d.kontenjan,
    COUNT(od.ogrenci_id) AS kayitli_ogrenci_sayisi
FROM dersler d
JOIN ogretmenler og ON d.ogretmen_id = og.ogretmen_id
JOIN bolumler b ON d.bolum_id = b.bolum_id
LEFT JOIN ogrenci_dersleri od ON d.ders_id = od.ders_id
GROUP BY og.ogretmen_id, og.ad, og.soyad, b.bolum_adi, d.ders_kodu, d.ders_adi, d.kredi, d.kontenjan
ORDER BY og.ad, og.soyad, d.ders_kodu;

-- ============================================================================
-- VIEW 5: Bölüm İstatistikleri Görünümü
-- ============================================================================
-- Amaç: Her bölümün istatistiklerini gösterir
-- İçerik: Bölüm adı, toplam öğrenci sayısı, toplam ders sayısı, toplam öğretmen sayısı
-- Kullanım: SELECT * FROM view_bolum_istatistikleri;
CREATE OR REPLACE VIEW view_bolum_istatistikleri AS
SELECT 
    b.bolum_adi,
    COUNT(DISTINCT o.ogrenci_id) AS toplam_ogrenci_sayisi,
    COUNT(DISTINCT d.ders_id) AS toplam_ders_sayisi,
    COUNT(DISTINCT og.ogretmen_id) AS toplam_ogretmen_sayisi
FROM bolumler b
LEFT JOIN ogrenciler o ON b.bolum_id = o.bolum_id
LEFT JOIN dersler d ON b.bolum_id = d.bolum_id
LEFT JOIN ogretmenler og ON b.bolum_id = og.bolum_id
GROUP BY b.bolum_id, b.bolum_adi
ORDER BY b.bolum_adi;

-- ============================================================================
-- VIEW 6: Ders Başarı İstatistikleri Görünümü
-- ============================================================================
-- Amaç: Her dersin başarı istatistiklerini gösterir
-- İçerik: Ders bilgileri, ortalama not, geçen/kalan öğrenci sayısı
-- Kullanım: SELECT * FROM view_ders_basari_istatistikleri;
CREATE OR REPLACE VIEW view_ders_basari_istatistikleri AS
SELECT 
    d.ders_kodu,
    d.ders_adi,
    d.kredi,
    og.ad || ' ' || og.soyad AS ogretmen_ad_soyad,
    COUNT(od.kayit_id) AS toplam_kayit_sayisi,
    ROUND(AVG(fn_ortalama_hesapla(od.vize_notu, od.final_notu)), 2) AS ortalama_not,
    SUM(CASE WHEN fn_ders_gecme_durumu(od.vize_notu, od.final_notu) = 'Geçti' THEN 1 ELSE 0 END) AS gecen_ogrenci_sayisi,
    SUM(CASE WHEN fn_ders_gecme_durumu(od.vize_notu, od.final_notu) = 'Kaldı' THEN 1 ELSE 0 END) AS kalan_ogrenci_sayisi
FROM dersler d
JOIN ogretmenler og ON d.ogretmen_id = og.ogretmen_id
LEFT JOIN ogrenci_dersleri od ON d.ders_id = od.ders_id
GROUP BY d.ders_id, d.ders_kodu, d.ders_adi, d.kredi, og.ogretmen_id, og.ad, og.soyad
ORDER BY d.ders_kodu;

-- ============================================================================
-- VIEW 7: Öğrenci Başarı Özeti Görünümü
-- ============================================================================
-- Amaç: Her öğrencinin genel başarı durumunu gösterir
-- İçerik: Öğrenci bilgileri, toplam kredi, ortalama not, geçen/kalan ders sayısı
-- Kullanım: SELECT * FROM view_ogrenci_basari_ozeti;
CREATE OR REPLACE VIEW view_ogrenci_basari_ozeti AS
SELECT 
    o.ogrenci_no,
    o.ad || ' ' || o.soyad AS ogrenci_ad_soyad,
    b.bolum_adi,
    COUNT(od.kayit_id) AS toplam_ders_sayisi,
    SUM(d.kredi) AS toplam_kredi,
    ROUND(AVG(fn_ortalama_hesapla(od.vize_notu, od.final_notu)), 2) AS ortalama_not,
    SUM(CASE WHEN fn_ders_gecme_durumu(od.vize_notu, od.final_notu) = 'Geçti' THEN 1 ELSE 0 END) AS gecen_ders_sayisi,
    SUM(CASE WHEN fn_ders_gecme_durumu(od.vize_notu, od.final_notu) = 'Kaldı' THEN 1 ELSE 0 END) AS kalan_ders_sayisi
FROM ogrenciler o
JOIN bolumler b ON o.bolum_id = b.bolum_id
LEFT JOIN ogrenci_dersleri od ON o.ogrenci_id = od.ogrenci_id
LEFT JOIN dersler d ON od.ders_id = d.ders_id
GROUP BY o.ogrenci_id, o.ogrenci_no, o.ad, o.soyad, b.bolum_id, b.bolum_adi
ORDER BY o.ogrenci_no;

-- ============================================================================
-- View Notları:
-- ============================================================================
-- 1. view_transkript: Öğrenci transkriptini gösterir
-- 2. view_bolum_ders_listesi: Bölüm ders programını gösterir
-- 3. view_ogrenci_ders_listesi: Öğrencinin aldığı dersleri gösterir
-- 4. view_ogretmen_ders_listesi: Öğretmenin verdiği dersleri gösterir
-- 5. view_bolum_istatistikleri: Bölüm istatistiklerini gösterir
-- 6. view_ders_basari_istatistikleri: Ders başarı istatistiklerini gösterir
-- 7. view_ogrenci_basari_ozeti: Öğrenci başarı özetini gösterir
-- ============================================================================

