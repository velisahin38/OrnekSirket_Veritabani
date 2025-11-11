CREATE DATABASE Sýrket;
CREATE TABLE Birim (
    birim_id INT PRIMARY KEY NOT NULL,
    birim_adi VARCHAR(50) NOT NULL
);
CREATE TABLE Calisan (
    calisan_id INT PRIMARY KEY NOT NULL,
    ad VARCHAR(50) NOT NULL,
    soyad VARCHAR(50) NOT NULL,
    maas DECIMAL(10, 2) NOT NULL,
    katilma_tarihi DATETime,
    calisan_birim_id INT NOT NULL,
    FOREIGN KEY (calisan_birim_id) REFERENCES Birim(birim_id)
);
CREATE TABLE Unvan (
    unvan_calisan_id INT NOT NULL,
    unvan_çalýþan VARCHAR(50) NOT NULL,
    unvan_tarihi DATETIME NOT NULL,
    FOREIGN KEY (unvan_calisan_id) REFERENCES Calisan(calisan_id)
);
CREATE TABLE Ikramiye (
    ikramiye_calisan_id INT NOT NULL,
    ikramiye_tarihi DATE NOT NULL,
    ikramiye_ucret DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (ikramiye_calisan_id) REFERENCES Calisan(calisan_id)
);
INSERT INTO Birim (birim_id, birim_adi) VALUES
(1, 'Yazýlým'),
(2, 'Donaným'),
(3, 'Güvenlik');
INSERT INTO Calisan (calisan_id, ad, soyad, maas, katilma_tarihi, calisan_birim_id) VALUES
(1, 'Ýsmail', 'Ýçeri', 100000.00, '2014-02-20 00:00:00', 1),
(2, 'Hami', 'Sarýlmýþ', 80000.00, '2014-06-11 00:00:00', 1),
(3, 'Durmuþ', 'Þahin', 300000.00, '2014-02-20 00:00:00', 2),
(4, 'Kaðan', 'Yazar', 500000.00, '2014-02-20 00:00:00', 3),
(5, 'Meryem', 'Soysaldý', 500000.00, '2014-06-11 00:00:00', 3),
(6, 'Duygu', 'Akçehir', 200000.00, '2014-06-11 00:00:00', 2),
(7, 'Kübra', 'Seyhan', 75000.00, '2014-01-20 00:00:00', 1),
(8, 'Gülcan', 'Yýldýz', 90000.00, '2014-04-11 00:00:00', 3);
ALTER TABLE Calisan
ALTER COLUMN katilma_tarihi DATETIME;
INSERT INTO Ikramiye (ikramiye_calisan_id, ikramiye_ucret, ikramiye_tarihi) VALUES
(1, 5000.00, '2016-02-20 00:00:00'),
(2, 3000.00, '2016-06-11 00:00:00'),
(3, 4000.00, '2016-02-20 00:00:00'),
(1, 4500.00, '2016-02-20 00:00:00'),
(2, 3500.00, '2016-06-11 00:00:00');
INSERT INTO Unvan (unvan_calisan_id, unvan_çalýþan, unvan_tarihi) VALUES
(1, 'Yönetici', '2016-02-20 00:00:00'),
(2, 'Personel', '2016-06-11 00:00:00'),
(8, 'Personel', '2016-06-11 00:00:00'),
(5, 'Müdür', '2016-06-11 00:00:00'),
(4, 'Yönetici Yardýmcýsý', '2016-06-11 00:00:00'),
(7, 'Personel', '2016-06-11 00:00:00'),
(6, 'Takým Lideri', '2016-06-11 00:00:00'),
(3, 'Takým Lideri', '2016-06-11 00:00:00');
--Soru 3 - Sorgu1
SELECT
    C.ad,
    C.soyad,
    C.maas
FROM
    Calisan C
INNER JOIN
    Birim B ON C.calisan_birim_id = B.birim_id 
WHERE
    B.birim_adi IN ('Yazýlým', 'Donaným'); 
--SORU 4 - Sorgu2
SELECT TOP 1 WITH TIES
    ad,
    soyad,
    maas
FROM
    Calisan
ORDER BY
    maas DESC;
--Soru 5 - Sorgu3
SELECT
    B.birim_adi AS Birim_Adý,
    COUNT(C.calisan_id) AS Calisan_Sayisi
FROM
    Birim B
INNER JOIN
    Calisan C ON B.birim_id = C.calisan_birim_id
GROUP BY
    B.birim_adi;
--Soru 6 - Sorgu4
SELECT
    unvan_çalýþan AS Unvan_Adi,
    COUNT(unvan_calisan_id) AS Calisan_Sayisi
FROM
    Unvan
GROUP BY
    unvan_çalýþan
HAVING
    COUNT(unvan_calisan_id) > 1;
-- Soru 7 - Sorgu5
SELECT
    ad,
    soyad,
    maas
FROM
    Calisan
WHERE
    maas BETWEEN 50000.00 AND 100000.00;
--Soru8 - Sorgu6
SELECT
    C.ad,
    C.soyad,
    B.birim_adi AS Birim,
    U.unvan_çalýþan AS Unvan,
    I.ikramiye_ucret
FROM
    Calisan C
INNER JOIN
    Ikramiye I ON C.calisan_id = I.ikramiye_calisan_id 
INNER JOIN
    Birim B ON C.calisan_birim_id = B.birim_id        
INNER JOIN
    Unvan U ON C.calisan_id = U.unvan_calisan_id        
ORDER BY
    C.soyad, I.ikramiye_tarihi; 


--Soru 9 - Sorgu7
SELECT
    C.ad,
    C.soyad,
    U.unvan_çalýþan AS Unvan
FROM
    Calisan C
INNER JOIN
    Unvan U ON C.calisan_id = U.unvan_calisan_id
WHERE
    U.unvan_çalýþan IN ('Yönetici', 'Müdür');


--Soru 10 - Sorgu8
SELECT
    C.ad,
    C.soyad,
    C.maas,
    B.birim_adi AS Birim
FROM
    Calisan C
INNER JOIN
    Birim B ON C.calisan_birim_id = B.birim_id
WHERE
    C.maas = (
        SELECT
            MAX(maas)
        FROM
            Calisan C2
        WHERE
            C2.calisan_birim_id = C.calisan_birim_id 
    );