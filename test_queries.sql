-- ============================================================================
-- Okul Bilgi Sistemi (OBS) - Test Sorguları
-- ============================================================================
-- Bu dosya, sistem işlevselliğini test etmek için örnek sorguları içerir.
-- ============================================================================

-- ============================================================================
-- BÖLÜM 1: TEMEL DML İŞLEMLERİ
-- ============================================================================

-- Test 1.1: Tüm bölümleri listele
SELECT * FROM bolumler;

-- Test 1.2: Bilgisayar Mühendisliği bölümündeki öğrencileri listele
SELECT ogrenci_no, ad, soyad, email 
FROM ogrenciler 
WHERE bolum_id = (SELECT bolum_id FROM bolumler WHERE bolum_adi = 'Bilgisayar Mühendisliği');

-- Test 1.3: MAT101 kodlu dersi veren öğretmeni bul
SELECT og.ad, og.soyad, og.email, b.bolum_adi
FROM ogretmenler og
JOIN bolumler b ON og.bolum_id = b.bolum_id
WHERE og.ogretmen_id = (SELECT ogretmen_id FROM dersler WHERE ders_kodu = 'MAT101');

-- Test 1.4: Bir öğrencinin bilgisini güncelle
-- UPDATE ogrenciler SET email = 'newemail@student.uni.edu.tr' WHERE ogrenci_no = '20240001';

-- Test 1.5: Bir dersi sistemden sil (örnek - yorum satırında)
-- DELETE FROM dersler WHERE ders_kodu = 'TEST101';

-- ============================================================================
-- BÖLÜM 2: GRUPLAMA (GROUP BY) İŞLEMLERİ
-- ============================================================================

-- Test 2.1: Her bölümdeki toplam öğrenci sayısını hesapla
SELECT 
    b.bolum_adi,
    COUNT(o.ogrenci_id) AS toplam_ogrenci_sayisi
FROM bolumler b
LEFT JOIN ogrenciler o ON b.bolum_id = o.bolum_id
GROUP BY b.bolum_id, b.bolum_adi
ORDER BY toplam_ogrenci_sayisi DESC;

-- Test 2.2: Her dersin not ortalamasını hesapla (vize %40, final %60)
SELECT 
    d.ders_kodu,
    d.ders_adi,
    COUNT(od.kayit_id) AS kayitli_ogrenci_sayisi,
    ROUND(AVG(fn_ortalama_hesapla(od.vize_notu, od.final_notu)), 2) AS ortalama_not,
    ROUND(AVG(od.vize_notu), 2) AS ortalama_vize,
    ROUND(AVG(od.final_notu), 2) AS ortalama_final
FROM dersler d
LEFT JOIN ogrenci_dersleri od ON d.ders_id = od.ders_id
GROUP BY d.ders_id, d.ders_kodu, d.ders_adi
ORDER BY d.ders_kodu;

-- Test 2.3: Her öğretmenin verdiği ders sayısı
SELECT 
    og.ad || ' ' || og.soyad AS ogretmen_adi,
    b.bolum_adi,
    COUNT(d.ders_id) AS ders_sayisi,
    SUM(d.kredi) AS toplam_kredi
FROM ogretmenler og
JOIN bolumler b ON og.bolum_id = b.bolum_id
LEFT JOIN dersler d ON og.ogretmen_id = d.ogretmen_id
GROUP BY og.ogretmen_id, og.ad, og.soyad, b.bolum_id, b.bolum_adi
ORDER BY og.ad, og.soyad;

-- ============================================================================
-- BÖLÜM 3: JOIN İŞLEMLERİ
-- ============================================================================

-- Test 3.1: Öğrencilerin adını ve bölümünü göster
SELECT 
    o.ogrenci_no,
    o.ad || ' ' || o.soyad AS ogrenci_adi,
    b.bolum_adi
FROM ogrenciler o
JOIN bolumler b ON o.bolum_id = b.bolum_id
ORDER BY o.ogrenci_no;

-- Test 3.2: Bir öğrencinin aldığı tüm dersleri, kredileri ve notlarını göster
SELECT 
    o.ogrenci_no,
    o.ad || ' ' || o.soyad AS ogrenci_adi,
    d.ders_kodu,
    d.ders_adi,
    d.kredi,
    od.vize_notu,
    od.final_notu,
    fn_ortalama_hesapla(od.vize_notu, od.final_notu) AS ortalama_notu,
    fn_harf_notu_hesapla(od.vize_notu, od.final_notu) AS harf_notu,
    od.yil,
    od.donem
FROM ogrenciler o
JOIN ogrenci_dersleri od ON o.ogrenci_id = od.ogrenci_id
JOIN dersler d ON od.ders_id = d.ders_id
WHERE o.ogrenci_no = '20240001'
ORDER BY od.yil DESC, od.donem DESC;

-- Test 3.3: Her dersin adını ve o dersi veren öğretmenin adını göster
SELECT 
    d.ders_kodu,
    d.ders_adi,
    d.kredi,
    og.ad || ' ' || og.soyad AS ogretmen_adi,
    b.bolum_adi
FROM dersler d
JOIN ogretmenler og ON d.ogretmen_id = og.ogretmen_id
JOIN bolumler b ON d.bolum_id = b.bolum_id
ORDER BY b.bolum_adi, d.ders_kodu;

-- Test 3.4: Bölüm başkanı (ilk öğretmen) ve bölümdeki dersleri göster
SELECT 
    b.bolum_adi,
    d.ders_kodu,
    d.ders_adi,
    og.ad || ' ' || og.soyad AS ogretmen_adi
FROM bolumler b
JOIN dersler d ON b.bolum_id = d.bolum_id
JOIN ogretmenler og ON d.ogretmen_id = og.ogretmen_id
ORDER BY b.bolum_adi, d.ders_kodu;

-- ============================================================================
-- BÖLÜM 4: FONKSİYON KULLANIMI
-- ============================================================================

-- Test 4.1: Harf notu hesaplama fonksiyonunu test et
SELECT 
    fn_harf_notu_hesapla(70, 80) AS harf_notu_1,
    fn_harf_notu_hesapla(85, 90) AS harf_notu_2,
    fn_harf_notu_hesapla(50, 45) AS harf_notu_3,
    fn_harf_notu_hesapla(30, 40) AS harf_notu_4;

-- Test 4.2: Ders geçme durumu fonksiyonunu test et
SELECT 
    fn_ders_gecme_durumu(70, 80) AS durum_1,
    fn_ders_gecme_durumu(50, 45) AS durum_2,
    fn_ders_gecme_durumu(40, 50) AS durum_3,
    fn_ders_gecme_durumu(30, 40) AS durum_4;

-- Test 4.3: Ortalama hesaplama fonksiyonunu test et
SELECT 
    fn_ortalama_hesapla(70, 80) AS ortalama_1,
    fn_ortalama_hesapla(85, 90) AS ortalama_2,
    fn_ortalama_hesapla(50, 45) AS ortalama_3;

-- ============================================================================
-- BÖLÜM 5: STORED PROCEDURE KULLANIMI
-- ============================================================================

-- Test 5.1: Öğrenci derse kayıt prosedürünü test et
-- CALL sp_ogrenci_derse_kayit(1, 5, 2024, 2);  -- Ali Yıldız'ı ELK101'e kaydet

-- Test 5.2: Not girişi prosedürünü test et
-- CALL sp_not_girisi(1, 75, 82);  -- Kayıt 1'in notlarını güncelle

-- Test 5.3: Öğrenci bilgisi güncelleme prosedürünü test et
-- CALL sp_ogrenci_bilgisi_guncelle(1, 'Ali', 'Yıldız', 'ali.yildiz@student.uni.edu.tr', '0532-201-0001');

-- ============================================================================
-- BÖLÜM 6: VIEW KULLANIMI
-- ============================================================================

-- Test 6.1: Transkript view'ını kullan
SELECT * FROM view_transkript WHERE ogrenci_no = '20240001';

-- Test 6.2: Bölüm ders listesi view'ını kullan
SELECT * FROM view_bolum_ders_listesi WHERE bolum_adi = 'Bilgisayar Mühendisliği';

-- Test 6.3: Öğrenci ders listesi view'ını kullan
SELECT * FROM view_ogrenci_ders_listesi WHERE ogrenci_no = '20240002';

-- Test 6.4: Öğretmen ders listesi view'ını kullan
SELECT * FROM view_ogretmen_ders_listesi WHERE ogretmen_ad_soyad = 'Ahmet Yılmaz';

-- Test 6.5: Bölüm istatistikleri view'ını kullan
SELECT * FROM view_bolum_istatistikleri;

-- Test 6.6: Ders başarı istatistikleri view'ını kullan
SELECT * FROM view_ders_basari_istatistikleri;

-- Test 6.7: Öğrenci başarı özeti view'ını kullan
SELECT * FROM view_ogrenci_basari_ozeti;

-- ============================================================================
-- BÖLÜM 7: KARMAŞIK SORGULAR
-- ============================================================================

-- Test 7.1: Başarısız öğrencileri bul (kaldı)
SELECT DISTINCT
    o.ogrenci_no,
    o.ad || ' ' || o.soyad AS ogrenci_adi,
    b.bolum_adi,
    COUNT(CASE WHEN fn_ders_gecme_durumu(od.vize_notu, od.final_notu) = 'Kaldı' THEN 1 END) AS kalan_ders_sayisi
FROM ogrenciler o
JOIN bolumler b ON o.bolum_id = b.bolum_id
LEFT JOIN ogrenci_dersleri od ON o.ogrenci_id = od.ogrenci_id
WHERE fn_ders_gecme_durumu(od.vize_notu, od.final_notu) = 'Kaldı'
GROUP BY o.ogrenci_id, o.ogrenci_no, o.ad, o.soyad, b.bolum_id, b.bolum_adi
ORDER BY kalan_ders_sayisi DESC;

-- Test 7.2: En yüksek not ortalamasına sahip öğrencileri bul
SELECT 
    o.ogrenci_no,
    o.ad || ' ' || o.soyad AS ogrenci_adi,
    b.bolum_adi,
    ROUND(AVG(fn_ortalama_hesapla(od.vize_notu, od.final_notu)), 2) AS ortalama_not
FROM ogrenciler o
JOIN bolumler b ON o.bolum_id = b.bolum_id
LEFT JOIN ogrenci_dersleri od ON o.ogrenci_id = od.ogrenci_id
GROUP BY o.ogrenci_id, o.ogrenci_no, o.ad, o.soyad, b.bolum_id, b.bolum_adi
ORDER BY ortalama_not DESC
LIMIT 5;

-- Test 7.3: Kontenjanı dolmuş dersleri bul
SELECT 
    d.ders_kodu,
    d.ders_adi,
    d.kontenjan,
    COUNT(od.ogrenci_id) AS kayitli_ogrenci_sayisi
FROM dersler d
LEFT JOIN ogrenci_dersleri od ON d.ders_id = od.ders_id
GROUP BY d.ders_id, d.ders_kodu, d.ders_adi, d.kontenjan
HAVING COUNT(od.ogrenci_id) >= d.kontenjan
ORDER BY d.ders_kodu;

-- ============================================================================
-- Test Sorguları Notları:
-- ============================================================================
-- 1. Temel DML: INSERT, UPDATE, DELETE işlemleri
-- 2. Gruplama: GROUP BY ile istatistikler
-- 3. JOIN: Tablolar arası ilişkiler
-- 4. Fonksiyonlar: Yazılan fonksiyonları test etme
-- 5. Prosedürler: Yazılan prosedürleri test etme (CALL ile)
-- 6. View'lar: Oluşturulan view'ları kullanma
-- 7. Karmaşık Sorgular: İş mantığını test eden sorgular
-- ============================================================================

