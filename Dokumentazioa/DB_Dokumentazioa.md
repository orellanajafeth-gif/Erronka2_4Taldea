# Datubasea
## 1.Datubase aukeraketa
Aurreko erronkako datu-base hau aukeratu dugu:
![alt](Datubase_Kapturak/Datubasea_ER_Diagrama.png)
Eredu erlazionala (PK: gako nagusia, FK: kanpo-gakoa):

```text
PLANA (ID_PLANA PK, Mota, Prezioa)
HARPIDETZA (ID_HARPIDETZA PK, Hasiera_data, Amaiera_data, ID_PLANA FK, NAN FK)
ERABILTZAILEA (NAN PK, Izena, Abizena, Emaila, Pasahitza, ID_PLANA FK)
PERFIL (ID_PERFIL PK, Mota, NAN FK)
EDUKIAK (ID_EDUKIAK PK, Izenburua, Deskribapena, Urtea, Adin_sailkapena, Mota)
PELIKULAK (ID_EDUKIAK PK FK, Zuzendaria, Iraupena_min)
DOKU (ID_EDUKIAK PK FK, Iraupena_min, Gaia)
SERIEAK (ID_EDUKIAK PK FK)
IKUSI (ID_PERFIL PK FK, ID_EDUKIAK PK FK, Bistaratzeko PK, Amaiera)
DENBORALDIAK (ID_DENBORALDIA PK, Zenbakia, ID_EDUKIAK FK)
KAPITULOAK (ID_KAPITULUAK PK, Izena, ID_DENBORALDIA FK)
```

## 2. Sortutako taulak eta CREATE sententziak

Datu-basea `streaming` izenekoa da eta 11 taula ditu. Hona hemen jatorrizko CREATE sententzia guztiak (ondoren egindako `ALTER TABLE` aldaketak 7.4 atalean daude):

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
| HARPIDETZA | ID_HARPIDETZA | ID_PLANA, NAN | PLANA(ID_PLANA), ERABILTZAILEA(NAN) |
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
Gero, Adimen artifiziala eskatu diogu datuak tauletan sartzeko, hona hemen prompt-a:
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

Datuak zuzentzeko eta kontsultak egokitzeko egin behar izan ditugun aldaketak 7. atalean azaltzen dira.


## 7. Egindako aldaketak

Atal honetan proiektuan zehar egin behar izan ditugun aldaketa guztiak batzen dira: datuetan egindako zuzenketak, kontsultengatik egin behar izan ditugun aldaketak eta datu-basearen egituran egindako aldaketak.

### 7.1 Izandako arazoa: erabiltzaile bakoitzeko gutxienez 40 ikustaldi

Aurreko eskaeran Adimen Artifizialari datuak eskatu genizkion (50 erabiltzaile, 50 eduki eta 50 ikusi baino gehiago), baina esatea ahaztu zitzaigun beste baldintza bat: **erabiltzaile bakoitzak gutxienez 40 ikustaldi (`Bistaratzeko`) izan behar ditu**. Ondorioz, sortutako `IKUSI` taulak 120 erregistro bakarrik zituen, eta erabiltzaile bakoitzak 0 eta 9 ikustaldi artean zituen. Beraz, baldintza ez zen betetzen.

Arazoa konpontzeko, datu-basearen fitxategia (`streaming.sql`) erantsi eta bigarren eskaera egin genion:

- Prompt 2 (`streaming.sql` fitxategia erantsita): "Esatea ahaztu zitzaidan, erabiltzaile bakoitzak gutxienez 40 Bistaratzeko izan behar ditu. Hartu datu-basea eta egin beharrezko aldaketak dena ondo bat etor dadin, inolako akatsik gabe"

### 7.2 Adimen Artifizialak aurkitutako arazoak eta egindako zuzenketak

Adimen Artifizialak datu-basea probatu zuen (MariaDB zerbitzari batean inportatuta eta kontsultekin egiaztatuta). Ikustaldi gutxiegiez gain, datuetan beste akats batzuk aurkitu zituen eta guztiak zuzendu zituen:

| Arazoa | Jatorrizko datuetan | Zuzenketa |
|---|---|---|
| Ikustaldi gutxiegi | Erabiltzaile guztiek 40 ikustaldi baino gutxiago zituzten (0-9) | `IKUSI` taula 120 erregistrotik 3.010era pasa da. Erabiltzaile guztiek 40-125 ikustaldi dituzte, eta perfil guztiek gutxienez 40 |
| Harpidetzarik gabeko erabiltzaileak | 60 erabiltzaileetatik 49k ez zuten harpidetzarik | Erabiltzaile guztiek harpidetza aktibo bat dute, bere `ID_PLANA`-rekin bat datorren planarekin |
| Prezio okerrak | 13 harpidetzak `Prezioa = 0.00` zuten | Harpidetza bakoitzaren prezioa bere planaren prezioarekin bat dator |
| Harpidetza gainjarriak | 3 kasutan, erabiltzaile batek bi harpidetza aldi berean zituen | Gainjarriak moztu dira, eta iraungitako harpidetzen ondoren berritzeak gehitu dira (`HARPIDETZA` taula 15 erregistrotik 71ra pasa da) |
| Harpidetzarik gabeko ikustaldiak | 120 ikustaldietatik 95 harpidetza aktiborik gabe egin ziren | Ikustaldi guztiak harpidetza aktibo baten barruan daude |
| Adinari ez egokitutako edukiak | 8 ikustaldi ez ziren egokiak perfilarentzat (`Haurra` perfilak +12, +16 edo +18 edukiak, eta `Nerabea` perfilak +18 edukiak) | Ikustaldi horiek kendu dira eta egokiak sartu dira: `Haurra` perfilak +0 eta +7 bakarrik ikusten ditu, eta `Nerabea` perfilak +16 arte |
| Kapitulu-izen errepikatuak | 31 denboraldietan izen bera zuten kapituluak | 34 izen aldatu dira, denboraldi bakoitzean izen ezberdinak izan daitezen |

Beste baldintza batzuk ere bermatu dira:

- `Amaiera` beti `Bistaratzeko` baino geroagokoa da. Filmen eta dokumentalen kasuan iraupen osoa da, eta serieen kasuan 45 minutu.
- Erabiltzaile batek ez du bi ikustaldi aldi berean (bere perfil guztiak kontuan hartuta).
- Hasierako 60 edukiak gutxienez behin ikusi dira. Gainera, 3 eduki berri gehitu dira (2 film eta dokumental bat) ikustaldirik gabe, 4. kontsultak emaitzak itzul ditzan.
- Ikustaldien datak 2026ko irailaren 1etik abenduaren 15era bitartekoak dira.

Zuzenketa hauetan taulen egitura ez da aldatu (egitura-aldaketak 7.4 atalean daude): `HARPIDETZA`, `IKUSI` eta `KAPITULOAK` taulen datuak aldatu dira, eta `EDUKIAK`, `PELIKULAK` eta `DOKU` tauletan 3 eduki berri gehitu dira. Emaitza `streaming_final.sql` fitxategia da. Zuzenketen ondoren, datu-basea errorerik gabe inportatzen da (kanpo-gakoekin) eta egiaztapen-kontsulta guztiek 0 akats itzultzen dituzte.

### 7.3 Kontsultengatik egin behar izan ditugun aldaketa gehiago

Datuak zuzendu ondoren kontsultak probatu genituen, eta batzuek ez zuten daturik ematen. Horregatik, Adimen Artifizialari beste bi eskaera egin genizkion:

- Prompt 3 (4. kontsultaren komentarioarekin): "Kontsulta honek ez du daturik ematen"
- Prompt 4: "Probatu gainerako kontsultak, gauza bera gertatzen den ikusteko, aldaketa guztiak orain egin ditzagun"

Adimen Artifizialak 21 kontsultak exekutatu zituen datu-base berrian, eta ondorengo arazoak aurkitu eta konpondu zituen:

| Arazoa | Zer gertatzen zen | Egindako aldaketa |
|---|---|---|
| 4. kontsulta (0 ikustaldi dituzten edukiak) | 0 errenkada itzultzen zituen, eduki guztiak ikusita zeudelako | 3 eduki berri gehitu dira ikustaldirik gabe: 2 film (*Ilargiaren Alde Iluna* eta *El archivo perdido*) eta dokumental bat (*Mendietako Oroitzapenak*). `EDUKIAK`, `PELIKULAK` eta `DOKU` tauletan |
| 3. kontsulta (bost eduki ikusienak) | Bosgarren postuan berdinketa zegoen (76 ikustaldi, bi seriek), beraz emaitza alda zitekeen | Ikustaldi bat *Lapurren Hiria* seriatik *Hospital Central Norte* seriara mugitu da, eta orain bosgarren postua garbia da |
| 16.b kontsulta (haur-profilak eta +18 edukiak) | 0 errenkada itzultzen ditu | Ez da aldatu: egiaztapen-kontsulta bat da eta 0 errenkada espero zen emaitza da, haur-profilek ez baitute +18 edukirik ikusten. Dokumentuan azaldu da |

Gainera, kontsulta gehienen emaitzak (2, 3, 5-15) berriro kalkulatu dira, eta dokumentuko testuak datu berriekin eguneratu dira. Kontsulten SQL sententziak ez dira aldatu.

### 7.4 Kontsultak egiteko datu-basean egindako aldaketak
 
Jatorrizko diseinuan `HARPIDETZA` taulak ez zuen erabiltzailearekin loturarik, eta ez zegoen prezioen daturik. Gainera, `IKUSI` taulak ikustaldiaren hasiera soilik gordetzen zuen. Beraz, 6-13 kontsultak egiteko hiru aldaketa egin dira:
 
**1. Prezioa `PLANA` taulan** (prezioa planaren datua da, ez harpidetza bakoitzarena):
 
```sql
ALTER TABLE PLANA ADD Prezioa DECIMAL(6,2) NOT NULL DEFAULT 0;
 
UPDATE PLANA SET Prezioa = 5.99  WHERE ID_PLANA = 1;  -- Basikoa
UPDATE PLANA SET Prezioa = 10.99 WHERE ID_PLANA = 2;  -- Estandarra
UPDATE PLANA SET Prezioa = 17.99 WHERE ID_PLANA = 3;  -- Premium
```
 
**2. Harpidetza erabiltzailearekin lotu** (NAN kanpo-gako berria `HARPIDETZA` taulan):
 
```sql
ALTER TABLE HARPIDETZA
  ADD NAN VARCHAR(15) NULL,
  ADD CONSTRAINT harpidetza_ibfk_2 FOREIGN KEY (NAN) REFERENCES ERABILTZAILEA(NAN);
 
UPDATE HARPIDETZA SET NAN = '11245123D' WHERE ID_HARPIDETZA = 1;
UPDATE HARPIDETZA SET NAN = '14443850B' WHERE ID_HARPIDETZA = 2;
UPDATE HARPIDETZA SET NAN = '13405927D' WHERE ID_HARPIDETZA = 3;
UPDATE HARPIDETZA SET NAN = '18629549D' WHERE ID_HARPIDETZA = 4;
UPDATE HARPIDETZA SET NAN = '18629549D' WHERE ID_HARPIDETZA = 5;
UPDATE HARPIDETZA SET NAN = '23203533Y' WHERE ID_HARPIDETZA = 6;
UPDATE HARPIDETZA SET NAN = '26376341X' WHERE ID_HARPIDETZA = 7;
UPDATE HARPIDETZA SET NAN = '16561596D' WHERE ID_HARPIDETZA = 8;
UPDATE HARPIDETZA SET NAN = '43689519F' WHERE ID_HARPIDETZA = 9;
UPDATE HARPIDETZA SET NAN = '34568398L' WHERE ID_HARPIDETZA = 10;
UPDATE HARPIDETZA SET NAN = '25629378H' WHERE ID_HARPIDETZA = 11;
UPDATE HARPIDETZA SET NAN = '30111687H' WHERE ID_HARPIDETZA = 12;
UPDATE HARPIDETZA SET NAN = '14443850B' WHERE ID_HARPIDETZA = 13;
UPDATE HARPIDETZA SET NAN = '43689519F' WHERE ID_HARPIDETZA = 14;
UPDATE HARPIDETZA SET NAN = '11245123D' WHERE ID_HARPIDETZA = 15;
```
 
Harpidetza bakoitza erabiltzaile bati esleitu zaio, eta harpidetzaren plana bat dator erabiltzailearen planarekin. Erabiltzaile guztiek gutxienez harpidetza bat dute, eta batzuek hainbat (kadukatuak eta berritzeak), 8. eta 9. kontsultek emaitzak itzul ditzaten (harpidetza bakarrarekin inork ez luke 20 € gaindituko). Aurreko 15 harpidetzez gain, beste 56 gehitu dira (16-71), NAN-arekin zuzenean `streaming_final.sql` fitxategian, beraz guztira 71 harpidetza daude.
 
**3. Ikustaldiaren amaiera-ordua `IKUSI` taulan** (`TIMESTAMPDIFF` erabili ahal izateko):
 
```sql
ALTER TABLE IKUSI ADD Amaiera DATETIME NULL;
 
-- Filmak: hasiera + iraupena
UPDATE IKUSI i
JOIN PELIKULAK pe ON pe.ID_EDUKIAK = i.ID_EDUKIAK
SET i.Amaiera = DATE_ADD(i.Bistaratzeko, INTERVAL pe.Iraupena_min MINUTE);
 
-- Dokumentalak
UPDATE IKUSI i
JOIN DOKU dk ON dk.ID_EDUKIAK = i.ID_EDUKIAK
SET i.Amaiera = DATE_ADD(i.Bistaratzeko, INTERVAL dk.Iraupena_min MINUTE);
 
-- Serieen kapituluak (45 minutu ezarri dira, serieek ez baitute iraupenik)
UPDATE IKUSI i
JOIN EDUKIAK e ON e.ID_EDUKIAK = i.ID_EDUKIAK
SET i.Amaiera = DATE_ADD(i.Bistaratzeko, INTERVAL 45 MINUTE)
WHERE e.Mota = 'SERIEA';
```
 

## 8. Kontsultak
 
Atal honetan "ERRONKAKO KONTSULTAK 2026" dokumentuko kontsulta guztiak azaltzen dira. Kontsulta bakoitzeko hiru gauza jarri dira: **SQL sententzia**, **exekuzioaren ebidentzia (pantaila-kaptura)** eta **konplexutasuna** (erabilitako taulak eta tresnak).
 
Kapturak `Datubase_Kapturak` karpetan gorde dira (`K1.png`, `K2.png`...).
 
### 8.1 Kontsultak eta ebidentziak
 
#### 1. Serieei buruzko informazioa
 
Kapitulu bakoitzeko, seriearen ID-a, kapituluaren izena, denboraldiaren zenbakia eta seriearen izenburua erakusten ditu. `DENBORALDIAK` taulatik `Zenbakia` eremua bakarrik erakusten da; taula hori serieak eta kapituluak lotzeko ere erabiltzen da. `KAPITULOAK` taulak `Izena` eremua bakarrik du, beraz kapituluaren xehetasun gisa hori erakusten da.
 
```sql
SELECT e.ID_EDUKIAK, k.Izena, d.Zenbakia, e.Izenburua
FROM edukiak e
JOIN denboraldiak d ON d.ID_EDUKIAK = e.ID_EDUKIAK
JOIN kapituloak k ON k.ID_DENBORALDIA = d.ID_DENBORALDIA;
```
 
Emaitza: 208 errenkada (kapitulu guztiak).
 
![alt](Datubase_Kapturak/K1.png)
 
**Konplexutasuna:** 3 taula (EDUKIAK, DENBORALDIAK, KAPITULOAK), 2 JOIN.
 
#### 2. Erabiltzaile bakoitzaren ikustaldi kopuru totala
 
```sql
SELECT p.NAN, COUNT(*) AS ikustaldiak
FROM perfil p
JOIN ikusi i ON i.ID_PERFIL = p.ID_PERFIL
GROUP BY p.NAN;
```
 
Emaitza: 60 erabiltzaile, denek gutxienez 40 ikustaldirekin (adib. 11245123D: 82).
 
![alt](Datubase_Kapturak/K2.png)
 
**Konplexutasuna:** 2 taula (PERFIL, IKUSI), JOIN, GROUP BY, COUNT. Erabiltzaile batek hainbat profil izan ditzakeenez, NAN bidez taldekatzen da, ez profil bidez.
 
#### 3. Ikusienak: bost eduki ikusienak
 
```sql
SELECT e.ID_EDUKIAK, e.Izenburua, COUNT(*) AS ikustaldiak
FROM edukiak e
JOIN ikusi i ON i.ID_EDUKIAK = e.ID_EDUKIAK
GROUP BY e.ID_EDUKIAK, e.Izenburua
ORDER BY ikustaldiak DESC
LIMIT 5;
```
 
Emaitza: *Gaueko Albistegia* (92), *Los viernes de Ane* (83), *Bizilagunak* (78), *La residencia* (77) eta *Detectives del Cantabrico* (76).
 
![alt](Datubase_Kapturak/K3.png)
 
**Konplexutasuna:** 2 taula, JOIN, GROUP BY, COUNT, ORDER BY DESC, LIMIT.
 
#### 4. 0 ikustaldi dituzten edukiak
 
```sql
SELECT ID_EDUKIAK, Izenburua
FROM edukiak
WHERE ID_EDUKIAK NOT IN (SELECT ID_EDUKIAK FROM ikusi);
```
 
Emaitza: 3 eduki ikusi gabe (*Ilargiaren Alde Iluna*, *El archivo perdido* eta *Mendietako Oroitzapenak*). Kontsulta honek emaitzarik izan zezan, 3 eduki berri gehitu behar izan dira (ikus 7.3 atala).
 
![alt](Datubase_Kapturak/K4.png)
 
**Konplexutasuna:** 2 taula, azpikontsulta (`NOT IN`).
 
#### 5. Plan bakoitzeko ikustaldi kopurua
 
```sql
SELECT u.ID_PLANA, COUNT(*) AS ikustaldiak
FROM erabiltzailea u
JOIN perfil p ON p.NAN = u.NAN
JOIN ikusi i ON i.ID_PERFIL = p.ID_PERFIL
GROUP BY u.ID_PLANA;
```
 
Emaitza: 1. plana: 978, 2. plana: 1030, 3. plana: 1002.
 
![alt](Datubase_Kapturak/K5.png)
 
**Konplexutasuna:** 3 taula (ERABILTZAILEA, PERFIL, IKUSI), 2 JOIN, GROUP BY, COUNT.
 
#### 6. Harpidetza kadukatua duten erabiltzaileak
 
```sql
SELECT u.NAN, u.Izena, u.Abizena, h.Amaiera_data
FROM erabiltzailea u
JOIN harpidetza h ON h.NAN = u.NAN
WHERE h.Amaiera_data < CURDATE();
```
 
Emaitza: 11 harpidetza kadukatu, 8 erabiltzailerenak (14443850B, 18629549D eta 43689519F erabiltzaileek bi kadukatu dituzte). `Amaiera_data` hutsik dagoen harpidetzak (aktiboak) ez dira agertzen, `NULL < CURDATE()` ez baita egia. Erabiltzaile guztiek harpidetza aktibo bat dute gaur egun, beraz kadukatuak historikoak dira. Ez da erabiltzaile berririk sartu behar izan.
 
![alt](Datubase_Kapturak/K6.png)
 
**Konplexutasuna:** 2 taula, JOIN, WHERE, `CURDATE()`.
 
#### 7. Azken hiru hilabeteetan suskripzioetan gastatutakoa
 
`MONTH` funtziorik gabe: azken 3 hilabeteetan indarrean egon diren harpidetzak kontatzen dira (amaiera-datarik ez dutenak edo 2026-09-15etik aurrera amaitu direnak).
 
```sql
SELECT h.NAN, SUM(pl.Prezioa) AS guztira
FROM harpidetza h
JOIN plana pl ON pl.ID_PLANA = h.ID_PLANA
WHERE h.Amaiera_data IS NULL OR h.Amaiera_data >= '2026-09-15'
GROUP BY h.NAN;
```
 
Emaitza: 60 erabiltzaile (adib. 11245123D: 17,99 €). Oharra: kontsultak harpidetza bakoitzaren planaren prezioa behin batzen du, ez hiru hilabeteetan hilero ordaindutakoa.
 
![alt](Datubase_Kapturak/K7.png)
 
**Konplexutasuna:** 2 taula, JOIN, WHERE, OR, `IS NULL`, GROUP BY, SUM.
 
#### 8. 20 € baino gehiago gastatu dutenak
 
```sql
SELECT h.NAN, SUM(pl.Prezioa) AS guztira
FROM harpidetza h
JOIN plana pl ON pl.ID_PLANA = h.ID_PLANA
GROUP BY h.NAN
HAVING SUM(pl.Prezioa) > 20;
```
 
Emaitza: 6 erabiltzaile: 11245123D (35,98 €), 13405927D (35,98 €), 16561596D (21,98 €), 18629549D (53,97 €), 30111687H (21,98 €) eta 43689519F (32,97 €).
 
![alt](Datubase_Kapturak/K8.png)
 
**Konplexutasuna:** 2 taula, JOIN, GROUP BY, SUM, HAVING (baldintza batura baten gainean).
 
#### 9. 20 € baino gehiago eta abizena A edo B letraz hasten bada
 
```sql
SELECT u.NAN, u.Abizena, SUM(pl.Prezioa) AS guztira
FROM erabiltzailea u
JOIN harpidetza h ON h.NAN = u.NAN
JOIN plana pl ON pl.ID_PLANA = h.ID_PLANA
WHERE u.Abizena LIKE 'A%' OR u.Abizena LIKE 'B%'
GROUP BY u.NAN, u.Abizena
HAVING SUM(pl.Prezioa) > 20;
```
 
Emaitza: Agirre (35,98 €), Aranburu (53,97 €) eta Bengoetxea (32,97 €).
 
![alt](Datubase_Kapturak/K9.png)
 
**Konplexutasuna:** 3 taula (ERABILTZAILEA, HARPIDETZA, PLANA), 2 JOIN, WHERE, LIKE, OR, GROUP BY, SUM, HAVING.
 
#### 10. Plataforman ikusitako minutu kopuru totala
 
`TIMESTAMPDIFF` erabiltzen da hasiera eta amaiera orduen arteko minutuak kalkulatzeko (ikus 7.4 atala, `Amaiera` zutabea).
 
```sql
SELECT SUM(TIMESTAMPDIFF(MINUTE, Bistaratzeko, Amaiera)) AS minutuak
FROM ikusi;
```
 
Emaitza: 237083 minutu.
 
![alt](Datubase_Kapturak/K10.png)
 
**Konplexutasuna:** 1 taula, `TIMESTAMPDIFF`, SUM.
 
#### 11. Erabiltzaile bakoitzak ikusitako minutuak
 
```sql
SELECT p.NAN, SUM(TIMESTAMPDIFF(MINUTE, i.Bistaratzeko, i.Amaiera)) AS minutuak
FROM perfil p
JOIN ikusi i ON i.ID_PERFIL = p.ID_PERFIL
GROUP BY p.NAN;
```
 
Emaitza: 60 erabiltzaile, bakoitzaren minutuekin (adib. 11245123D: 6943).
 
![alt](Datubase_Kapturak/K11.png)
 
**Konplexutasuna:** 2 taula, JOIN, GROUP BY, SUM, `TIMESTAMPDIFF`.
 
#### 12. Telebista gehien ikusi duen erabiltzailea
 
```sql
SELECT SUM(TIMESTAMPDIFF(MINUTE, i.Bistaratzeko, i.Amaiera)) AS minutuak
FROM perfil p
JOIN ikusi i ON i.ID_PERFIL = p.ID_PERFIL
GROUP BY p.NAN
ORDER BY minutuak DESC
LIMIT 1;
```
 
Emaitza: 10173 minutu. Kontsultak minutuak bakarrik erakusten ditu; 11. kontsultaren emaitzekin alderatuta, 29114289S erabiltzaileari dagozkio.
 
![alt](Datubase_Kapturak/K12.png)
 
**Konplexutasuna:** 2 taula, JOIN, GROUP BY, SUM, `TIMESTAMPDIFF`, ORDER BY DESC, LIMIT 1.
 
#### 13. Telebista gutxien ikusi duen erabiltzailea
 
```sql
SELECT SUM(TIMESTAMPDIFF(MINUTE, i.Bistaratzeko, i.Amaiera)) AS minutuak
FROM perfil p
JOIN ikusi i ON i.ID_PERFIL = p.ID_PERFIL
GROUP BY p.NAN
ORDER BY minutuak ASC
LIMIT 1;
```
 
Emaitza: 2818 minutu. Kontsultak minutuak bakarrik erakusten ditu; 11. kontsultaren emaitzekin alderatuta, 16561596D erabiltzaileari dagozkio. Erabiltzaile guztiek ikustaldiak dituztenez, `JOIN`-ak ez du inor baztertzen.
 
![alt](Datubase_Kapturak/K13.png)
 
**Konplexutasuna:** 2 taula, JOIN, GROUP BY, SUM, `TIMESTAMPDIFF`, ORDER BY ASC, LIMIT 1.
 
#### 14. Erabiltzaile bakoitzak ikusitako eduki ezberdinak
 
```sql
SELECT p.NAN, COUNT(DISTINCT i.ID_EDUKIAK) AS eduki_ezberdinak
FROM perfil p
JOIN ikusi i ON i.ID_PERFIL = p.ID_PERFIL
GROUP BY p.NAN;
```
 
`DISTINCT` erabiltzen da eduki bera hainbat aldiz ikusi bada, behin bakarrik kontatzeko (adib. 11245123D: 82 ikustaldi, baina 46 eduki ezberdin).
 
Emaitza: 60 erabiltzaile.
 
![alt](Datubase_Kapturak/K14.png)
 
**Konplexutasuna:** 2 taula, JOIN, GROUP BY, `COUNT(DISTINCT ...)`.
 
#### 15. Eduki motaren araberako ikustaldiak
 
Datu-baseak `EDUKIAK.Mota` eremua duenez, datu hau zuzenean atera daiteke.
 
```sql
SELECT e.Mota, COUNT(*) AS ikustaldiak
FROM ikusi i
JOIN edukiak e ON e.ID_EDUKIAK = i.ID_EDUKIAK
GROUP BY e.Mota;
```
 
Emaitza: PELIKULA: 1028, DOKU: 649, SERIEA: 1333.
 
![alt](Datubase_Kapturak/K15.png)
 
**Konplexutasuna:** 2 taula, JOIN, GROUP BY, COUNT.
 
### 8.2 Sortutako beste 5 kontsultak (gutxienez 3 taulakoak)
 
#### 16.a Ikustaldiak profil motaren arabera
 
```sql
SELECT p.Mota, COUNT(*) AS ikustaldiak
FROM perfil p
JOIN ikusi i ON i.ID_PERFIL = p.ID_PERFIL
JOIN edukiak e ON e.ID_EDUKIAK = i.ID_EDUKIAK
GROUP BY p.Mota
ORDER BY ikustaldiak DESC;
```
 
Emaitza: Heldua: 2583, Haurra: 256, Nerabea: 171.
 
![alt](Datubase_Kapturak/K16a.png)
 
**Konplexutasuna:** 3 taula (PERFIL, IKUSI, EDUKIAK), 2 JOIN, GROUP BY, COUNT, ORDER BY.
 
#### 16.b Haur profilek +18 edukiak ikusi dituzten kasuak
 
```sql
SELECT p.ID_PERFIL, u.Izena, e.Izenburua
FROM perfil p
JOIN erabiltzailea u ON u.NAN = p.NAN
JOIN ikusi i ON i.ID_PERFIL = p.ID_PERFIL
JOIN edukiak e ON e.ID_EDUKIAK = i.ID_EDUKIAK
WHERE p.Mota = 'Haurra' AND e.Adin_sailkapena = '+18';
```
 
Emaitza: 0 errenkada. Hau da espero zen emaitza: egiaztapen-kontsulta bat da, eta ez dago haur-perfilik +18 edukirik ikusi duenik (datuak koherenteak dira).
 
![alt](Datubase_Kapturak/K16b.png)
 
**Konplexutasuna:** 4 taula (PERFIL, ERABILTZAILEA, IKUSI, EDUKIAK), 3 JOIN, WHERE, AND.
 
#### 16.c Ikustaldi gehien dituzten zuzendariak
 
```sql
SELECT pe.Zuzendaria, COUNT(*) AS ikustaldiak
FROM pelikulak pe
JOIN edukiak e ON e.ID_EDUKIAK = pe.ID_EDUKIAK
JOIN ikusi i ON i.ID_EDUKIAK = e.ID_EDUKIAK
GROUP BY pe.Zuzendaria
HAVING COUNT(*) >= 2
ORDER BY ikustaldiak DESC;
```
 
Emaitza: 8 zuzendari; lehenengo hirurak Mikel Zubizarreta (227), Nerea Olaizola (209) eta Laura Garmendia (198).
 
![alt](Datubase_Kapturak/K16c.png)
 
**Konplexutasuna:** 3 taula (PELIKULAK, EDUKIAK, IKUSI), 2 JOIN, GROUP BY, COUNT, HAVING, ORDER BY.
 
#### 16.d Dokumentalen ikustaldiak gaiaren arabera
 
```sql
SELECT dk.Gaia, COUNT(*) AS ikustaldiak
FROM doku dk
JOIN edukiak e ON e.ID_EDUKIAK = dk.ID_EDUKIAK
JOIN ikusi i ON i.ID_EDUKIAK = e.ID_EDUKIAK
GROUP BY dk.Gaia;
```
 
Emaitza: Natura: 182, Kultura: 166, Teknologia: 124, Zientzia: 95, Gastronomia: 82.
 
![alt](Datubase_Kapturak/K16d.png)
 
**Konplexutasuna:** 3 taula (DOKU, EDUKIAK, IKUSI), 2 JOIN, GROUP BY, COUNT.
 
#### 16.e 10 kapitulu baino gehiago dituzten serieak
 
```sql
SELECT e.Izenburua, COUNT(*) AS kapitulu_kopurua
FROM edukiak e
JOIN denboraldiak d ON d.ID_EDUKIAK = e.ID_EDUKIAK
JOIN kapituloak k ON k.ID_DENBORALDIA = d.ID_DENBORALDIA
GROUP BY e.ID_EDUKIAK, e.Izenburua
HAVING COUNT(*) > 10;
```
 
Emaitza: 12 serie, bakoitza 12 kapitulurekin.
 
![alt](Datubase_Kapturak/K16e.png)
 
**Konplexutasuna:** 3 taula (EDUKIAK, DENBORALDIAK, KAPITULOAK), 2 JOIN, GROUP BY, COUNT, HAVING.
 
### 8.3 Konplexutasunaren laburpena
 
| Kontsulta | Taulak | Tresnak |
|---|---|---|
| 1 | 3 | JOIN |
| 2 | 2 | JOIN, GROUP BY, COUNT |
| 3 | 2 | JOIN, GROUP BY, COUNT, ORDER BY, LIMIT |
| 4 | 2 | Azpikontsulta, NOT IN |
| 5 | 3 | JOIN, GROUP BY, COUNT |
| 6 | 2 | JOIN, WHERE, CURDATE |
| 7 | 2 | JOIN, WHERE, OR, IS NULL, GROUP BY, SUM |
| 8 | 2 | JOIN, GROUP BY, SUM, HAVING |
| 9 | 3 | JOIN, WHERE, LIKE, OR, GROUP BY, SUM, HAVING |
| 10 | 1 | TIMESTAMPDIFF, SUM |
| 11 | 2 | JOIN, GROUP BY, SUM, TIMESTAMPDIFF |
| 12 | 2 | JOIN, GROUP BY, SUM, TIMESTAMPDIFF, ORDER BY, LIMIT |
| 13 | 2 | JOIN, GROUP BY, SUM, TIMESTAMPDIFF, ORDER BY, LIMIT |
| 14 | 2 | JOIN, GROUP BY, COUNT DISTINCT |
| 15 | 2 | JOIN, GROUP BY, COUNT |
| 16.a | 3 | JOIN, GROUP BY, COUNT, ORDER BY |
| 16.b | 4 | JOIN, WHERE, AND |
| 16.c | 3 | JOIN, GROUP BY, COUNT, HAVING, ORDER BY |
| 16.d | 3 | JOIN, GROUP BY, COUNT |
| 16.e | 3 | JOIN, GROUP BY, COUNT, HAVING |

## 9. Nabigatzailetik sartu Datubasera

**Nabigatzailetik sartzeko lehenengo xampp/apache/conf/extra joan.**

![alt](Datubase_Kapturak/xamp.png)

**Gero editatu httpd-xampp.conf eta beherago aldatu "Require local" - "Require ip 192.168.70.0/24"**

![alt](Datubase_Kapturak/Require1.png)

![alt](Datubase_Kapturak/Require2.png)

**Azkenik, nabigatzailera joan eta datu-basea dagoen ekipoaren IPa (http://192.168.70.212/phpmyadmin)**

![alt](Datubase_Kapturak/Nabigatzailea.png)

![alt](Datubase_Kapturak/Egiaztapena.png)

## 10. MYSQL SHELL

**Lehenengo, Microsoft Visual C++ v14 birbanagarria instalatu, ez baduzu.**
MySQL Shell instalatzeko beharrezkoa da.

![alt](Datubase_Kapturak/VisualC++.png)

**Gero, bilatu MYSQL SHELL eta descargatu eta instalazio pausoak jarraitu.**

![alt text](Datubase_Kapturak/MYSQLSHELL0.png)

![alt text](Datubase_Kapturak/MYSQLSHELL1.png)

![alt text](Datubase_Kapturak/MYSQLSHELL2.png)

![alt text](Datubase_Kapturak/MYSQLSHELL3.png)

![alt text](Datubase_Kapturak/MYSQLSHELL4.png)

![alt text](Datubase_Kapturak/MYSQLSHELL5.png)

![alt text](Datubase_Kapturak/MYSQLSHELL6.png)

**Azkenik, ireki MySQL Shell eta konektatu, erabiltzailea eta IP helbidea jarrita.**

![alt text](Datubase_Kapturak/SHELL1.png)

![alt text](Datubase_Kapturak/SHELL2.png)

### 10.1 Kontsultak MYSQL SHELL-etik

![alt text](Datubase_Kapturak/SHELL3.png)

![alt text](Datubase_Kapturak/SHELL4.png)

![alt text](Datubase_Kapturak/SHELL5.png)

![alt text](Datubase_Kapturak/SHELL6.png)

![alt text](Datubase_Kapturak/SHELL7.png)

![alt text](Datubase_Kapturak/SHELL8.png)