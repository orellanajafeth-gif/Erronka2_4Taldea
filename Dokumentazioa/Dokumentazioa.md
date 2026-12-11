# Datubasea
## 1.Datubase aukeraketa
Aukeratu dugu pasaden erronkako datubase hau:
![alt](Datubase_Kapturak/Datubasea_ER_Diagrama.png)
![alt](Datubase_Kapturak/Datubasea_Erlazionala.png)

## 2. Sortutako taulak eta CREATE sententziak

Datu-basea `streaming` izenekoa da eta 11 taula ditu. Hona hemen CREATE sententzia guztiak:

```sql
CREATE DATABASE streaming;
USE streaming;

CREATE TABLE PLANA (
    ID_PLANA INT AUTO_INCREMENT PRIMARY KEY,
    Mota VARCHAR(50) NOT NULL
);

CREATE TABLE HARPIDETZA (
    ID_HARPIDETZA INT AUTO_INCREMENT PRIMARY KEY,
    Hasiera_data DATE NOT NULL,
    Amaiera_data DATE,
    ID_PLANA INT NOT NULL,
    FOREIGN KEY (ID_PLANA) REFERENCES PLANA(ID_PLANA)
);

CREATE TABLE ERABILTZAILEA (
    NAN VARCHAR(15) PRIMARY KEY,
    Izena VARCHAR(50) NOT NULL,
    Abizena VARCHAR(80) NOT NULL,
    Emaila VARCHAR(100) NOT NULL UNIQUE,
    Pasahitza VARCHAR(255) NOT NULL,
    ID_PLANA INT NOT NULL,
    FOREIGN KEY (ID_PLANA) REFERENCES PLANA(ID_PLANA)
);

CREATE TABLE PERFIL (
    ID_PERFIL INT AUTO_INCREMENT PRIMARY KEY,
    Mota VARCHAR(50) NOT NULL,
    NAN VARCHAR(15) NOT NULL,
    FOREIGN KEY (NAN) REFERENCES ERABILTZAILEA(NAN)
);

CREATE TABLE EDUKIAK (
    ID_EDUKIAK INT AUTO_INCREMENT PRIMARY KEY,
    Izenburua VARCHAR(150) NOT NULL,
    Deskribapena TEXT,
    Urtea YEAR,
    Adin_sailkapena VARCHAR(20),
    Mota ENUM('PELIKULA','DOKU','SERIEA') NOT NULL
);

CREATE TABLE PELIKULAK (
    ID_EDUKIAK INT PRIMARY KEY,
    Zuzendaria VARCHAR(100),
    Iraupena_min INT,
    FOREIGN KEY (ID_EDUKIAK) REFERENCES EDUKIAK(ID_EDUKIAK) ON DELETE CASCADE
);

CREATE TABLE DOKU (
    ID_EDUKIAK INT PRIMARY KEY,
    Iraupena_min INT,
    Gaia VARCHAR(100),
    FOREIGN KEY (ID_EDUKIAK) REFERENCES EDUKIAK(ID_EDUKIAK) ON DELETE CASCADE
);

CREATE TABLE SERIEAK (
    ID_EDUKIAK INT PRIMARY KEY,
    FOREIGN KEY (ID_EDUKIAK) REFERENCES EDUKIAK(ID_EDUKIAK) ON DELETE CASCADE
);

CREATE TABLE IKUSI (
    ID_PERFIL INT,
    ID_EDUKIAK INT,
    Bistaratzeko DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (ID_PERFIL, ID_EDUKIAK, Bistaratzeko),
    FOREIGN KEY (ID_PERFIL) REFERENCES PERFIL(ID_PERFIL),
    FOREIGN KEY (ID_EDUKIAK) REFERENCES EDUKIAK(ID_EDUKIAK)
);

CREATE TABLE DENBORALDIAK (
    ID_DENBORALDIA INT AUTO_INCREMENT PRIMARY KEY,
    Zenbakia INT NOT NULL,
    ID_EDUKIAK INT NOT NULL,
    FOREIGN KEY (ID_EDUKIAK) REFERENCES SERIEAK(ID_EDUKIAK) ON DELETE CASCADE
);

CREATE TABLE KAPITULOAK (
    ID_KAPITULUAK INT AUTO_INCREMENT PRIMARY KEY,
    Izena VARCHAR(150) NOT NULL,
    ID_DENBORALDIA INT NOT NULL,
    FOREIGN KEY (ID_DENBORALDIA) REFERENCES DENBORALDIAK(ID_DENBORALDIA) ON DELETE CASCADE
);
```

## 3. Gako nagusiak (PK) eta kanpo-gakoak (FK)

**Gako nagusia (PK)** taulako erregistro bakoitza modu bakarrean identifikatzen duen eremua da. Ezin da errepikatu eta ezin da hutsik utzi.

**Kanpo-gakoa (FK)** beste taula bateko gako nagusiari erreferentzia egiten dion eremua da. Horrela taulak elkarri lotzen zaizkio.

| Taula | Gako nagusia (PK) | Kanpo-gakoak (FK) | Erreferentzia |
|---|---|---|---|
| PLANA | ID_PLANA | - | - |
| HARPIDETZA | ID_HARPIDETZA | ID_PLANA | PLANA(ID_PLANA) |
| ERABILTZAILEA | NAN | ID_PLANA | PLANA(ID_PLANA) |
| PERFIL | ID_PERFIL | NAN | ERABILTZAILEA(NAN) |
| EDUKIAK | ID_EDUKIAK | - | - |
| PELIKULAK | ID_EDUKIAK | ID_EDUKIAK | EDUKIAK(ID_EDUKIAK) |
| DOKU | ID_EDUKIAK | ID_EDUKIAK | EDUKIAK(ID_EDUKIAK) |
| SERIEAK | ID_EDUKIAK | ID_EDUKIAK | EDUKIAK(ID_EDUKIAK) |
| IKUSI | (ID_PERFIL, ID_EDUKIAK, Bistaratzeko) | ID_PERFIL, ID_EDUKIAK | PERFIL(ID_PERFIL), EDUKIAK(ID_EDUKIAK) |
| DENBORALDIAK | ID_DENBORALDIA | ID_EDUKIAK | SERIEAK(ID_EDUKIAK) |
| KAPITULOAK | ID_KAPITULUAK | ID_DENBORALDIA | DENBORALDIAK(ID_DENBORALDIA) |

Kasu bereziak:
- **PELIKULAK, DOKU eta SERIEAK**: ID_EDUKIAK eremua aldi berean PK eta FK da, ISA harremana (supermota/azpimotak) adierazteko.
- **IKUSI**: PK konposatua du, hiru eremuz osatua. Horri esker perfil batek eduki bera hainbat aldiz ikus dezake, une desberdinetan.

## 4. Integritate erreferentziala

Integritate erreferentzialak bermatzen du FK baten balioak beti existitzen den PK bati egiten diola erreferentzia. Adibidez:
- Ezin da ERABILTZAILEA bat sortu existitzen ez den ID_PLANA batekin.
- Ezin da IKUSI taulan erregistro bat sartu existitzen ez den perfil edo eduki batekin.
- Ezin da PLANA bat ezabatu erabiltzaileak edo harpidetzak dituen bitartean.

Gainera, `ON DELETE CASCADE` erabili dugu PELIKULAK, DOKU, SERIEAK, DENBORALDIAK eta KAPITULOAK taulen FK-etan. Horrek esan nahi du gurasoa ezabatzean haren seme-alabak automatikoki ezabatzen direla. Adibidez, serie bat ezabatzen badugu, bere denboraldiak eta kapituluak ere ezabatuko dira.

## 5. Osatasun arauak (murrizketak)

**Osatasun arauak** datu-basean sartzen diren datuak zuzenak eta koherenteak izan daitezen jartzen diren murrizketak dira.

PK eta FK kontatu gabe, sei arau ezarri ditugu:

| Araua | Zer egiten du | Non dago | Adibidea |
|---|---|---|---|
| 1. NOT NULL | Eremua ezin da hutsik utzi | PLANA.Mota, ERABILTZAILEA.Izena, Abizena, Emaila, Pasahitza, EDUKIAK.Izenburua... | `Izena VARCHAR(50) NOT NULL` |
| 2. AUTO_INCREMENT | ID-a automatikoki sortzen du, 1etik hasita | PLANA, HARPIDETZA, PERFIL, EDUKIAK, DENBORALDIAK eta KAPITULOAK taulen ID-ak | `ID_PLANA INT AUTO_INCREMENT PRIMARY KEY` |
| 3. ENUM | Onartutako balioak mugatzen ditu | EDUKIAK.Mota | `Mota ENUM('PELIKULA','DOKU','SERIEA') NOT NULL` |
| 4. ON DELETE CASCADE | Gurasoa ezabatzean seme-alabak ezabatzen ditu | PELIKULAK, DOKU, SERIEAK, DENBORALDIAK, KAPITULOAK | `FOREIGN KEY (ID_EDUKIAK) REFERENCES EDUKIAK(ID_EDUKIAK) ON DELETE CASCADE` |
| 5. UNIQUE | Balioa ezin da errepikatu taulan | ERABILTZAILEA.Emaila | `Emaila VARCHAR(100) NOT NULL UNIQUE` |
| 6. DEFAULT | Balio lehenetsia ezartzen du, baliorik ematen ez bada | IKUSI.Bistaratzeko (uneko data eta ordua) | `Bistaratzeko DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP` |

Adibidez, UNIQUE arauari esker bi erabiltzailek ezin dute posta elektroniko bera izan, eta DEFAULT arauari esker, eduki bat ikusten denean data eta ordua automatikoki gordetzen dira.



## 6.Adimen Artifiziala
Gero, Adimen artifiziala eskatu diogu datuak tauletan sartzeko, emen promt:
- Prompt 1 (erantsitako errubrikaren atzipenarekin, gutxienez 50 erabiltzaile, 50 eduki eta 50 ikusi eskatzen dituena): "eman datuak tauletan sartzeko, eta irudian eskatzen dituenak baino gehiago izan behar dira"
 
Hemen irudiak:

![alt](Datubase_Kapturak/Adimen_Artifiziala_Datuak1.png)

![alt](Datubase_Kapturak/Adimen_Artifiziala_Datuak2.png)

![alt](Datubase_Kapturak/Adimen_Artifiziala_Datuak3.png)

![alt](Datubase_Kapturak/Adimen_Artifiziala_Datuak4.png)

![alt](Datubase_Kapturak/Adimen_Artifiziala_Datuak5.png)

![alt](Datubase_Kapturak/Adimen_Artifiziala_Datuak6.png)

![alt](Datubase_Kapturak/Adimen_Artifiziala_Datuak7.png)

![alt](Datubase_Kapturak/Adimen_Artifiziala_Datuak8.png)

![alt](Datubase_Kapturak/Adimen_Artifiziala_Datuak9.png)

![alt](Datubase_Kapturak/Adimen_Artifiziala_Datuak10.png)

![alt](Datubase_Kapturak/Adimen_Artifiziala_Datuak11.png)

![alt](Datubase_Kapturak/Adimen_Artifiziala_Datuak12.png)

## 7. Kontsultak

Atal honetan datu-baseko datuekin kontsulta batzuk egin ditugu. Kontsulta guztiak oinarrizkoak baino konplexuagoak dira: taula bat baino gehiago lotzen dituzte (`JOIN`), datuak taldekatzen dituzte (`GROUP BY`, `HAVING`), eta batek azpikontsulta bat erabiltzen du.

Kontsulta bakoitzaren azpian exekuzioaren pantaila-argazkia dago.

### 7.1. Erabiltzaile bakoitza bere planarekin

**Zer egiten du:** erabiltzaile guztien izena eta abizena erakusten ditu, bakoitzak duen planaren motarekin batera.

**Konplexutasuna:** 2 taula (`ERABILTZAILEA` eta `PLANA`) `JOIN` bidez lotuta.

```sql
SELECT e.Izena, e.Abizena, p.Mota AS Plana
FROM ERABILTZAILEA e
JOIN PLANA p ON e.ID_PLANA = p.ID_PLANA;
```

![alt Kontsulta1](Datubase_Kapturak/Kontsulta1.1.png)

### 7.2. Erabiltzaile kopurua plan bakoitzeko

**Zer egiten du:** plan mota bakoitzak zenbat erabiltzaile dituen kontatzen du.

**Konplexutasuna:** `JOIN` + `GROUP BY` + `COUNT` (batutze-funtzioa).

```sql
SELECT p.Mota AS Plana, COUNT(*) AS erabiltzaile_kopurua
FROM PLANA p
JOIN ERABILTZAILEA e ON e.ID_PLANA = p.ID_PLANA
GROUP BY p.ID_PLANA, p.Mota;
```

![alt Kontsulta2](Datubase_Kapturak/Kontsulta2.1.png)

### 7.3. Gehien ikusitako 5 edukiak

**Zer egiten du:** gehien ikusi diren 5 edukiak erakusten ditu, ikustaldi kopuruaren arabera ordenatuta.

**Konplexutasuna:** `JOIN` + `GROUP BY` + `COUNT` + `ORDER BY` + `LIMIT`.

```sql
SELECT ed.Izenburua, ed.Mota, COUNT(*) AS ikustaldiak
FROM IKUSI i
JOIN EDUKIAK ed ON i.ID_EDUKIAK = ed.ID_EDUKIAK
GROUP BY ed.ID_EDUKIAK, ed.Izenburua, ed.Mota
ORDER BY ikustaldiak DESC
LIMIT 5;
```

![alt Kontsulta3](Datubase_Kapturak/Kontsulta3.png)

### 7.4. 3 ikustaldi baino gehiago dituzten erabiltzaileak

**Zer egiten du:** bere perfilekin 3 eduki baino gehiago ikusi dituzten erabiltzaileak erakusten ditu.

**Konplexutasuna:** 3 taula (`ERABILTZAILEA`, `PERFIL` eta `IKUSI`) + `GROUP BY` + `HAVING`. `HAVING` erabiltzen da taldekatu ondoren emaitzak iragazteko.

```sql
SELECT e.Izena, e.Abizena, COUNT(*) AS ikustaldiak
FROM ERABILTZAILEA e
JOIN PERFIL pf ON pf.NAN = e.NAN
JOIN IKUSI i ON i.ID_PERFIL = pf.ID_PERFIL
GROUP BY e.NAN, e.Izena, e.Abizena
HAVING COUNT(*) > 3;
```

![alt Kontsulta4](Datubase_Kapturak/Kontsulta4.png)

### 7.5. Serieak, beren denboraldi eta kapitulu kopuruarekin

**Zer egiten du:** serie bakoitzak zenbat denboraldi eta zenbat kapitulu dituen erakusten du.

**Konplexutasuna:** 4 taula (`EDUKIAK`, `SERIEAK`, `DENBORALDIAK` eta `KAPITULOAK`) + `GROUP BY` + `COUNT(DISTINCT ...)`. `DISTINCT` beharrezkoa da, bestela denboraldiak kapitulu bakoitzeko behin kontatuko lirateke.

```sql
SELECT ed.Izenburua,
       COUNT(DISTINCT d.ID_DENBORALDIA) AS denboraldiak,
       COUNT(k.ID_KAPITULUAK) AS kapituluak
FROM EDUKIAK ed
JOIN SERIEAK s ON s.ID_EDUKIAK = ed.ID_EDUKIAK
JOIN DENBORALDIAK d ON d.ID_EDUKIAK = s.ID_EDUKIAK
JOIN KAPITULOAK k ON k.ID_DENBORALDIA = d.ID_DENBORALDIA
GROUP BY ed.ID_EDUKIAK, ed.Izenburua;
```

![alt Kontsulta5](Datubase_Kapturak/Kontsulta5.png)

### 7.6. Batez bestekoa baino luzeagoak diren filmak

**Zer egiten du:** iraupena filmen batez besteko iraupena baino handiagoa duten filmak erakusten ditu.

**Konplexutasuna:** `JOIN` + azpikontsulta (`SELECT AVG(...)` barruan) `WHERE` baldintzan.

```sql
SELECT ed.Izenburua, p.Zuzendaria, p.Iraupena_min
FROM PELIKULAK p
JOIN EDUKIAK ed ON ed.ID_EDUKIAK = p.ID_EDUKIAK
WHERE p.Iraupena_min > (SELECT AVG(Iraupena_min) FROM PELIKULAK);
```

![alt Kontsulta6](Datubase_Kapturak/Kontsulta6.png)

### 7.7. Laburpena

| Kontsulta | Taula kopurua | Teknikak |
|---|---|---|
| 7.1 | 2 | JOIN |
| 7.2 | 2 | JOIN, GROUP BY, COUNT |
| 7.3 | 2 | JOIN, GROUP BY, ORDER BY, LIMIT |
| 7.4 | 3 | JOIN, GROUP BY, HAVING |
| 7.5 | 4 | JOIN, GROUP BY, COUNT DISTINCT |
| 7.6 | 2 | JOIN, azpikontsulta, AVG |