-- ============================================================================
-- Okul Bilgi Sistemi (OBS) - Fonksiyonlar ve Stored Procedure'ler
-- ============================================================================
-- Bu dosya, iş mantığını (business logic) PostgreSQL içinde kodlayan
-- fonksiyonları ve prosedürleri içerir.
-- ============================================================================

-- ============================================================================
-- FONKSİYONLAR (Functions)
-- ============================================================================

-- Fonksiyon 1: Harf Notu Hesaplama
-- Parametre: vize notu (%40), final notu (%60)
-- Dönüş: Harf notu (AA, BA, BB, CB, CC, DC, DD, FF)
CREATE OR REPLACE FUNCTION fn_harf_notu_hesapla(
    p_vize NUMERIC,
    p_final NUMERIC
) RETURNS VARCHAR AS $$
DECLARE
    v_ortalama NUMERIC;
BEGIN
    -- Ortalama hesaplama: (Vize * 0.4) + (Final * 0.6)
    v_ortalama := (p_vize * 0.4) + (p_final * 0.6);
    
    -- Harf notuna dönüştürme
    CASE
        WHEN v_ortalama >= 90 THEN RETURN 'AA';
        WHEN v_ortalama >= 85 THEN RETURN 'BA';
        WHEN v_ortalama >= 80 THEN RETURN 'BB';
        WHEN v_ortalama >= 75 THEN RETURN 'CB';
        WHEN v_ortalama >= 70 THEN RETURN 'CC';
        WHEN v_ortalama >= 60 THEN RETURN 'DC';
        WHEN v_ortalama >= 50 THEN RETURN 'DD';
        ELSE RETURN 'FF';
    END CASE;
END;
$$ LANGUAGE plpgsql IMMUTABLE;

-- Fonksiyon 2: Ders Geçme Durumu Kontrolü
-- Parametre: vize notu, final notu
-- Dönüş: 'Geçti' veya 'Kaldı'
-- Koşul: Ortalama >= 50 VE Final >= 45
CREATE OR REPLACE FUNCTION fn_ders_gecme_durumu(
    p_vize NUMERIC,
    p_final NUMERIC
) RETURNS VARCHAR AS $$
DECLARE
    v_ortalama NUMERIC;
BEGIN
    v_ortalama := (p_vize * 0.4) + (p_final * 0.6);
    
    IF v_ortalama >= 50 AND p_final >= 45 THEN
        RETURN 'Geçti';
    ELSE
        RETURN 'Kaldı';
    END IF;
END;
$$ LANGUAGE plpgsql IMMUTABLE;

-- Fonksiyon 3: Ortalama Notu Hesaplama
-- Parametre: vize notu, final notu
-- Dönüş: Sayısal ortalama
CREATE OR REPLACE FUNCTION fn_ortalama_hesapla(
    p_vize NUMERIC,
    p_final NUMERIC
) RETURNS NUMERIC AS $$
BEGIN
    RETURN ROUND((p_vize * 0.4) + (p_final * 0.6), 2);
END;
$$ LANGUAGE plpgsql IMMUTABLE;

-- ============================================================================
-- STORED PROCEDURE'LER (Procedures)
-- ============================================================================

-- Prosedür 1: Öğrenci Derse Kayıt
-- Amaç: Bir öğrenciyi bir derse kaydeder
-- Kontroller:
--   1. Öğrenci bu dersi daha önce almış mı?
--   2. Dersin kontenjanı doldu mu?
CREATE OR REPLACE PROCEDURE sp_ogrenci_derse_kayit(
    p_ogrenci_id INT,
    p_ders_id INT,
    p_yil INT,
    p_donem INT
) LANGUAGE plpgsql AS $$
DECLARE
    v_kayit_sayisi INT;
    v_kontenjan INT;
    v_kayitli_sayisi INT;
    v_ogrenci_adi VARCHAR;
    v_ders_adi VARCHAR;
BEGIN
    -- Öğrenci ve ders bilgilerini al
    SELECT ad || ' ' || soyad INTO v_ogrenci_adi FROM ogrenciler WHERE ogrenci_id = p_ogrenci_id;
    SELECT ders_adi INTO v_ders_adi FROM dersler WHERE ders_id = p_ders_id;
    
    -- Kontrol 1: Öğrenci bu dersi daha önce almış mı?
    SELECT COUNT(*) INTO v_kayit_sayisi 
    FROM ogrenci_dersleri 
    WHERE ogrenci_id = p_ogrenci_id 
      AND ders_id = p_ders_id 
      AND yil = p_yil 
      AND donem = p_donem;
    
    IF v_kayit_sayisi > 0 THEN
        RAISE EXCEPTION 'Hata: % öğrencisi bu dersi zaten almış!', v_ogrenci_adi;
    END IF;
    
    -- Kontrol 2: Dersin kontenjanı doldu mu?
    SELECT kontenjan INTO v_kontenjan FROM dersler WHERE ders_id = p_ders_id;
    SELECT COUNT(*) INTO v_kayitli_sayisi 
    FROM ogrenci_dersleri 
    WHERE ders_id = p_ders_id 
      AND yil = p_yil 
      AND donem = p_donem;
    
    IF v_kayitli_sayisi >= v_kontenjan THEN
        RAISE EXCEPTION 'Hata: % dersinin kontenjanı dolmuştur!', v_ders_adi;
    END IF;
    
    -- Tüm kontroller başarılı, kaydı ekle
    INSERT INTO ogrenci_dersleri (ogrenci_id, ders_id, yil, donem)
    VALUES (p_ogrenci_id, p_ders_id, p_yil, p_donem);
    
    RAISE NOTICE '% öğrencisi % dersine başarıyla kaydedilmiştir.', v_ogrenci_adi, v_ders_adi;
END;
$$;

-- Prosedür 2: Not Girişi
-- Amaç: Bir öğrencinin ders notlarını günceller
-- Kontroller:
--   1. Notlar 0-100 aralığında mı?
--   2. Kayıt var mı?
CREATE OR REPLACE PROCEDURE sp_not_girisi(
    p_kayit_id INT,
    p_vize NUMERIC,
    p_final NUMERIC
) LANGUAGE plpgsql AS $$
DECLARE
    v_ogrenci_adi VARCHAR;
    v_ders_adi VARCHAR;
    v_ortalama NUMERIC;
    v_harf_notu VARCHAR;
    v_gecme_durumu VARCHAR;
BEGIN
    -- Kontrol 1: Notlar geçerli aralıkta mı?
    IF p_vize < 0 OR p_vize > 100 OR p_final < 0 OR p_final > 100 THEN
        RAISE EXCEPTION 'Hata: Notlar 0-100 aralığında olmalıdır!';
    END IF;
    
    -- Kontrol 2: Kayıt var mı?
    SELECT o.ad || ' ' || o.soyad, d.ders_adi
    INTO v_ogrenci_adi, v_ders_adi
    FROM ogrenci_dersleri od
    JOIN ogrenciler o ON od.ogrenci_id = o.ogrenci_id
    JOIN dersler d ON od.ders_id = d.ders_id
    WHERE od.kayit_id = p_kayit_id;
    
    IF v_ogrenci_adi IS NULL THEN
        RAISE EXCEPTION 'Hata: Kayıt bulunamadı!';
    END IF;
    
    -- Notları güncelle
    UPDATE ogrenci_dersleri
    SET vize_notu = p_vize, final_notu = p_final
    WHERE kayit_id = p_kayit_id;
    
    -- Hesaplamalar
    v_ortalama := fn_ortalama_hesapla(p_vize, p_final);
    v_harf_notu := fn_harf_notu_hesapla(p_vize, p_final);
    v_gecme_durumu := fn_ders_gecme_durumu(p_vize, p_final);
    
    RAISE NOTICE '% - % dersinin notları güncellendi. Ortalama: %, Harf Notu: %, Durum: %',
        v_ogrenci_adi, v_ders_adi, v_ortalama, v_harf_notu, v_gecme_durumu;
END;
$$;

-- Prosedür 3: Öğrenci Bilgisi Güncelleme
CREATE OR REPLACE PROCEDURE sp_ogrenci_bilgisi_guncelle(
    p_ogrenci_id INT,
    p_ad VARCHAR DEFAULT NULL,
    p_soyad VARCHAR DEFAULT NULL,
    p_email VARCHAR DEFAULT NULL,
    p_telefon VARCHAR DEFAULT NULL
) LANGUAGE plpgsql AS $$
BEGIN
    UPDATE ogrenciler
    SET 
        ad = COALESCE(p_ad, ad),
        soyad = COALESCE(p_soyad, soyad),
        email = COALESCE(p_email, email),
        telefon = COALESCE(p_telefon, telefon)
    WHERE ogrenci_id = p_ogrenci_id;
    
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Hata: Öğrenci bulunamadı!';
    END IF;
    
    RAISE NOTICE 'Öğrenci bilgileri başarıyla güncellendi.';
END;
$$;

-- ============================================================================
-- Fonksiyon ve Prosedür Notları:
-- ============================================================================
-- 1. fn_harf_notu_hesapla: Sayısal notu harf notuna dönüştürür
-- 2. fn_ders_gecme_durumu: Dersi geçip geçmediğini belirler
-- 3. fn_ortalama_hesapla: Sayısal ortalamayı hesaplar
-- 4. sp_ogrenci_derse_kayit: Öğrenciyi derse kaydeder (kontroller ile)
-- 5. sp_not_girisi: Notları günceller (validasyon ile)
-- 6. sp_ogrenci_bilgisi_guncelle: Öğrenci bilgilerini günceller
-- ============================================================================

