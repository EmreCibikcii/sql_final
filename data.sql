-- ============================================================================
-- Okul Bilgi Sistemi (OBS) - Örnek Veriler
-- ============================================================================
-- Bu dosya, sistemin test edilmesi için gerekli örnek verileri içerir.
-- ============================================================================

-- Bölümler Verisi
INSERT INTO bolumler (bolum_adi, aciklama) VALUES
('Bilgisayar Mühendisliği', 'Yazılım ve donanım geliştirme'),
('Elektrik Mühendisliği', 'Elektrik sistemleri ve enerji'),
('İnşaat Mühendisliği', 'Yapı ve altyapı tasarımı'),
('Makine Mühendisliği', 'Mekanik sistemler ve tasarım'),
('Matematik', 'Saf ve uygulamalı matematik');

-- Öğretmenler Verisi
INSERT INTO ogretmenler (ad, soyad, bolum_id, email, telefon) VALUES
('Ahmet', 'Yılmaz', 1, 'ahmet.yilmaz@uni.edu.tr', '0532-111-1111'),
('Fatma', 'Kaya', 1, 'fatma.kaya@uni.edu.tr', '0532-111-1112'),
('Mehmet', 'Demir', 2, 'mehmet.demir@uni.edu.tr', '0532-111-1113'),
('Ayşe', 'Şahin', 3, 'ayse.sahin@uni.edu.tr', '0532-111-1114'),
('Hasan', 'Çelik', 5, 'hasan.celik@uni.edu.tr', '0532-111-1115'),
('Zeynep', 'Arslan', 1, 'zeynep.arslan@uni.edu.tr', '0532-111-1116'),
('İbrahim', 'Kara', 4, 'ibrahim.kara@uni.edu.tr', '0532-111-1117');

-- Dersler Verisi
INSERT INTO dersler (ders_kodu, ders_adi, kredi, ogretmen_id, bolum_id, kontenjan) VALUES
('BIL101', 'Programlamaya Giriş', 3, 1, 1, 50),
('BIL102', 'Veri Yapıları', 4, 2, 1, 45),
('BIL201', 'Veritabanı Yönetimi', 3, 1, 1, 40),
('BIL202', 'Web Geliştirme', 3, 6, 1, 50),
('ELK101', 'Elektrik Devreleri', 4, 3, 2, 40),
('ELK102', 'Elektromanyetizma', 4, 3, 2, 35),
('İNŞ101', 'Yapı Malzemeleri', 3, 4, 3, 30),
('MAT101', 'Calculus I', 4, 5, 5, 60),
('MAT102', 'Calculus II', 4, 5, 5, 55),
('MAK101', 'Mekanik I', 4, 7, 4, 40);

-- Öğrenciler Verisi
INSERT INTO ogrenciler (ogrenci_no, ad, soyad, bolum_id, email, telefon) VALUES
('20240001', 'Ali', 'Yıldız', 1, 'ali.yildiz@student.uni.edu.tr', '0532-201-0001'),
('20240002', 'Elif', 'Kara', 1, 'elif.kara@student.uni.edu.tr', '0532-201-0002'),
('20240003', 'Emre', 'Şimşek', 1, 'emre.simsek@student.uni.edu.tr', '0532-201-0003'),
('20240004', 'Gül', 'Çetin', 2, 'gul.cetin@student.uni.edu.tr', '0532-201-0004'),
('20240005', 'Hakan', 'Aydın', 2, 'hakan.aydin@student.uni.edu.tr', '0532-201-0005'),
('20240006', 'İrem', 'Polat', 3, 'irem.polat@student.uni.edu.tr', '0532-201-0006'),
('20240007', 'Jale', 'Yüksek', 5, 'jale.yuksek@student.uni.edu.tr', '0532-201-0007'),
('20240008', 'Kerem', 'Güzel', 1, 'kerem.guzel@student.uni.edu.tr', '0532-201-0008'),
('20240009', 'Leyla', 'Akın', 4, 'leyla.akin@student.uni.edu.tr', '0532-201-0009'),
('20240010', 'Murat', 'Soylu', 1, 'murat.soylu@student.uni.edu.tr', '0532-201-0010');

-- Öğrenci Dersleri Verisi (Notlar ile birlikte)
INSERT INTO ogrenci_dersleri (ogrenci_id, ders_id, vize_notu, final_notu, yil, donem) VALUES
-- Ali Yıldız (ogrenci_id=1) - BIL101, BIL102, BIL201
(1, 1, 75.00, 82.00, 2024, 1),
(1, 2, 68.00, 75.00, 2024, 1),
(1, 3, 80.00, 88.00, 2024, 2),

-- Elif Kara (ogrenci_id=2) - BIL101, BIL102, BIL202
(2, 1, 85.00, 90.00, 2024, 1),
(2, 2, 78.00, 85.00, 2024, 1),
(2, 4, 88.00, 92.00, 2024, 2),

-- Emre Şimşek (ogrenci_id=3) - BIL101, BIL201
(3, 1, 65.00, 70.00, 2024, 1),
(3, 3, 72.00, 78.00, 2024, 2),

-- Gül Çetin (ogrenci_id=4) - ELK101, ELK102
(4, 5, 70.00, 75.00, 2024, 1),
(4, 6, 68.00, 72.00, 2024, 1),

-- Hakan Aydın (ogrenci_id=5) - ELK101, MAT101
(5, 5, 80.00, 85.00, 2024, 1),
(5, 8, 75.00, 80.00, 2024, 1),

-- İrem Polat (ogrenci_id=6) - İNŞ101, MAT101
(6, 7, 82.00, 88.00, 2024, 1),
(6, 8, 85.00, 90.00, 2024, 1),

-- Jale Yüksek (ogrenci_id=7) - MAT101, MAT102
(7, 8, 90.00, 95.00, 2024, 1),
(7, 9, 88.00, 92.00, 2024, 2),

-- Kerem Güzel (ogrenci_id=8) - BIL102, BIL202
(8, 2, 72.00, 78.00, 2024, 1),
(8, 4, 75.00, 82.00, 2024, 2),

-- Leyla Akın (ogrenci_id=9) - MAK101, MAT101
(9, 10, 70.00, 76.00, 2024, 1),
(9, 8, 78.00, 84.00, 2024, 1),

-- Murat Soylu (ogrenci_id=10) - BIL101, BIL102, BIL201, BIL202
(10, 1, 55.00, 60.00, 2024, 1),
(10, 2, 50.00, 55.00, 2024, 1),
(10, 3, 60.00, 65.00, 2024, 2),
(10, 4, 65.00, 70.00, 2024, 2);

-- ============================================================================
-- Veri Girişi Notları:
-- ============================================================================
-- 1. Bölümler: 5 farklı bölüm oluşturulmuştur
-- 2. Öğretmenler: Her bölüme atanmış öğretmenler
-- 3. Dersler: Her bölüme ait dersler, öğretmen ve kontenjan bilgileri ile
-- 4. Öğrenciler: 10 öğrenci, farklı bölümlere dağıtılmış
-- 5. Öğrenci Dersleri: Öğrencilerin aldığı dersler ve notları
--    - Vize notu: %40 ağırlık
--    - Final notu: %60 ağırlık
--    - Geçme notu: 50 (hem ortalama hem final)
-- ============================================================================

