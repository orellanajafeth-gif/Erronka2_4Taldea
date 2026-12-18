# 4TFlix - Sistemak (SEE) Dokumentazioa

Dokumentu honetan 4. taldeak **4TFlix** enpresarentzat muntatu dugun sistema-azpiegitura azaltzen da. Proiektu honetan Windows Server birtualizatu bat sortu dugu, RAID 5 biltegiratzearekin, Active Directory domeinuarekin, erabiltzaile eta baimen-egiturarekin, GPO direktibekin, babeskopiekin, monitorizazioarekin eta WSUS/WDS zerbitzuekin.

---

## 1. Zerbitzaria birtualizatzea eta RAID 5 sistema

Lehenengo pausoan, enpresaren domeinu-zerbitzaria birtualizatu dugu **VirtualBox** erabiliz. Makina birtualari `Zerbitzaria-4T` izena jarri diogu eta Windows Server Standard (mahaigaineko esperientziarekin) instalatu dugu, 4 GB RAM eta 50 GB-ko disko nagusiarekin.

![Windows Server instalazioa VirtualBox-en](Capturas%20Sis/Captura%20de%20pantalla%202026-12-10%20091121.png)

Enpresako fitxategiak babesteko eta disko baten hutsegitea jasateko, **RAID 5** bolumen bat muntatu dugu. RAID 5 batek gutxienez 3 disko behar ditu eta paritatea disko guztietan banatzen du; horrela, disko bat hondatzen bada, datuak ez dira galtzen eta lanean jarrai daiteke.

Horretarako, VirtualBox-en SATA/AHCI kontrolatzailean tamaina bereko 3 disko birtual gehitu ditugu (10 GB bakoitza). Gero, Windows Server barruan **Diskoen kudeatzailea** (*Administración de discos*) ireki, 3 diskoak hasieratu eta `DATUAK_RAID5 (E:)` bolumena sortu dugu NTFS formatuarekin (20 GB erabilgarri inguru).

![RAID 5 bolumena sortzen eta sinkronizatzen](Capturas%20Sis/Captura%20de%20pantalla%202026-12-10%20105159.png)

![DATUAK_RAID5 unitatea fitxategi-esploratzailean](Capturas%20Sis/Captura%20de%20pantalla%202026-12-10%20105233.png)

### Disko baten hutsegitearen proba eta berreskuratzea

RAID 5 sistema benetan funtzionatzen duela egiaztatzeko, hutsegite bat simulatu dugu:

1. `E:\ENPRESA` karpeta sortu eta barruan `prueba.txt` fitxategia gorde dugu (`4Taldea` testuarekin).
2. Makina birtuala itzali eta RAID 5eko disko bat deskonektatu dugu VirtualBox-eko ezarpenetatik.
3. Berriro piztean, Diskoen kudeatzailean diskoa `Falta` egoeran eta bolumena `Error de redundancia` egoeran agertu dira.

![Disko baten hutsegitea RAID 5ean](Capturas%20Sis/Captura%20de%20pantalla%202026-12-10%20113631.png)

4. Hala ere, `E:\ENPRESA\prueba.txt` ireki dugu eta datuak osorik eta eskuragarri zeudela egiaztatu dugu.

![Datuak eskuragarri diskoa falta denean](Capturas%20Sis/Captura%20de%20pantalla%202026-12-10%20113711.png)

5. Ondoren, hondatutako diskoa ordezkatzeko 10 GB-ko disko berri bat (`Disco 3`) gehitu dugu, eta Diskoen kudeatzailean `Reparar volumen` aukera erabili dugu RAID 5a berreraikitzeko.

![RAID 5 bolumena konpontzen Disco 3 erabiliz](Capturas%20Sis/Captura%20de%20pantalla%202026-12-10%20114315.png)

![Disco 3 berriro sinkronizatzen](Capturas%20Sis/Captura%20de%20pantalla%202026-12-10%20114355.png)

6. Sinkronizazioa amaitzean, RAID 5a berriro `Correcto` egoera osasuntsuan geratu da eta fitxategia ez da galdu.

![RAID 5 egoera osasuntsuan berreraiki ondoren](Capturas%20Sis/Captura%20de%20pantalla%202026-12-10%20114629.png)

---

## 2. Enpresaren domeinua, DNS eta bezeroen integrazioa

Zerbitzarian IP finkoa jarri dugu gelako sarean (`192.168.70.64`, maskara `255.255.255.0` eta atebidea `192.168.70.254`). Ondoren, **AD DS** (Active Directory Domain Services) eta **DNS** rolak instalatu ditugu, eta zerbitzaria domeinu-kontrolatzaile izatera sustatu dugu **`4TFlix.server`** domeinu berria sortuz.

![Zerbitzariaren sare-konfigurazioa ipconfig /all bidez](Capturas%20Sis/Captura%20de%20pantalla%202026-12-14%20121427.png)

![Zerbitzari lokala 4TFlix.server domeinuan](Capturas%20Sis/Captura%20de%20pantalla%202026-12-14%20121506.png)

DNS zerbitzarian bilaketa-zona zuzena eta alderantzizkoa konfiguratu ditugu, eta Interneteko irteera izateko berbidaltzailea (*reenviador*) jarri dugu gelako DNSra (`10.15.27.1`) apuntatuz. Gero, `nslookup 4TFlix.server` komandoarekin izen-ebazpena ondo dabilela egiaztatu dugu.

![DNS egiaztapena nslookup komandoarekin](Capturas%20Sis/Captura%20de%20pantalla%202026-12-14%20122117.png)

### Bezero-ekipoa domeinura batzea

Bezero bezala Windows 10 Pro makina birtual bat (`WUserE2`) konfiguratu dugu, `192.168.70.89` IParekin eta DNS zerbitzari gisa gure zerbitzariaren IPa (`192.168.70.64`) jarrita.

![Bezeroaren sare-konfigurazioa](Capturas%20Sis/Captura%20de%20pantalla%202026-12-14%20122326.png)

Ekipoa `4TFlix.server` domeinura batu dugu eta berrabiarazi ondoren domeinuko kontu batekin (`4tflix\teknikari1`) saioa hasi dugu ondo dabilela egiaztatzeko.

![Bezeroa 4TFlix.server domeinura batuta](Capturas%20Sis/Captura%20de%20pantalla%202026-12-14%20120644.png)

![Domeinuko saio-hasiera egiaztatzen whoami komandoarekin](Capturas%20Sis/Captura%20de%20pantalla%202026-12-14%20122402.png)

![Teknikari1 erabiltzailea Active Directory-n](Capturas%20Sis/Captura%20de%20pantalla%202026-12-14%20122416.png)

---

## 3. Antolakuntza Unitateak (UA), taldeak eta erabiltzaileak

Active Directory txukun eta era profesionalean antolatzeko, `4TFlix` izeneko Antolakuntza Unitate (UA) nagusi bat sortu dugu, eta horren barruan departamentuka banatu dugu enpresa:

- **`Ekipoak`**: domeinura batutako bezero-ordenagailuak (`WUSERE2`) hemen sartu ditugu, ekipoei zuzendutako GPOak errazago aplikatzeko.
- **`IT`**: sistemetako eta teknikarien departamentua (`Axular Munoz`, `Messi Lover`).
- **`Administrazioa`**: kudeaketa eta administrazioa (`Aritz Elezgarai`, `Bicho Lover`).
- **`Edukiak`**: streaming plataformako edukien eta marketinaren arloa (`Jafeth Orellana`, `Amets Lezea`).
- **`Taldeak`**: segurtasun-talde guztiak leku berean antolatuta izateko.

Egitura hau aukeratu dugu etorkizunean langile edo departamentu berriak gehitzea erraza delako, eta horrela GPOak eta karpeta-baimenak departamentuka aplikatu ditzakegulako banan-banan joan gabe.

![4TFlix UA egitura eta WUSERE2 ekipoa Ekipoak UAn](Capturas%20Sis/Captura%20de%20pantalla%202026-12-14%20130144.png)

![IT departamentuko erabiltzaileak](Capturas%20Sis/Captura%20de%20pantalla%202026-12-14%20130219.png)

![Administrazioa departamentuko erabiltzaileak](Capturas%20Sis/Captura%20de%20pantalla%202026-12-14%20130236.png)

![Edukiak departamentuko erabiltzaileak](Capturas%20Sis/Captura%20de%20pantalla%202026-12-14%20130253.png)

`Taldeak` UAren barruan talde globalak (`GG_`) sortu ditugu departamentu bakoitzeko (`GG_IT`, `GG_Administrazioa`, `GG_Edukiak`) eta langile guztiak biltzen dituen `GG_Langileak` taldea.

![Talde globalak Taldeak UAn](Capturas%20Sis/Captura%20de%20pantalla%202026-12-14%20130329.png)

![GG_IT taldeko kideak](Capturas%20Sis/Captura%20de%20pantalla%202026-12-14%20130343.png)

![GG_Administrazioa taldeko kideak](Capturas%20Sis/Captura%20de%20pantalla%202026-12-14%20130359.png)

![GG_Edukiak taldeko kideak](Capturas%20Sis/Captura%20de%20pantalla%202026-12-14%20130416.png)

![GG_Langileak taldeko kideak](Capturas%20Sis/Captura%20de%20pantalla%202026-12-14%20130437.png)

---

## 4. Zerbitzariaren urrutiko kudeaketa

Zerbitzaria bezero-ekipo batetik kudeatu ahal izateko **Mahaigain Urrunekoa (RDP)** konfiguratu dugu segurtasun-neurriekin:

1. **NLA (Network Level Authentication)** aktibatu dugu konexio seguruak bakarrik onartzeko.
2. Gutxieneko pribilegioa betetzeko, administratzaileaz gain **`4TFLIX\GG_IT`** taldeari bakarrik eman diogu urrutitik sartzeko baimena.
3. Windows-eko **Firewall**-ean RDP sarrera-araua (`TCP`) kudeaketa-ekipoaren IP helbidera (`192.168.70.89`) mugatu dugu.

![RDP gaituta NLArekin eta GG_IT baimenduta](Capturas%20Sis/Captura%20de%20pantalla%202026-12-14%20133351.png)

![Firewall araua 192.168.70.89 IPra mugatuta](Capturas%20Sis/Captura%20de%20pantalla%202026-12-14%20133304.png)

Ondoren, `WUserE2` bezerotik `mstsc` ireki, `4TFlix.server` helbidera konektatu eta IT taldeko `axular.munoz` erabiltzailearekin urrutiko saioa hasi dugu zerbitzaria kudeatzeko.

![Urrutiko konexioa mstsc bidez](Capturas%20Sis/Captura%20de%20pantalla%202026-12-14%20133726.png)

![Urrutiko saio-hasiera zerbitzarian](Capturas%20Sis/Captura%20de%20pantalla%202026-12-14%20133650.png)

---

## 5. Karpeta zentralizatuak eta baimenak (AGDLP)

Enpresako dokumentazioa zentralizatzeko eta RAID 5aren babesa aprobetxatzeko, `E:\4TFlix-Karpetak` karpeta sortu dugu eta barruan 4 karpeta partekatu ditugu: `Orokorra`, `IT`, `Administrazioa` eta `Edukiak`.

![Karpeta zentralizatuak DATUAK_RAID5 unitatean](Capturas%20Sis/Captura%20de%20pantalla%202026-12-15%20093216.png)

Baimenak **AGDLP** irizpidearekin eta **gutxieneko pribilegioarekin** ezarri ditugu: erabiltzaileak talde globaletan (`GG_`) sartu ditugu, talde globalak domeinuko talde lokaletan (`DL_`) sartu ditugu (`DL_IT`, `DL_Administrazioa`, `DL_Edukiak`, `DL_Orokorra`) eta talde lokal horiei eman dizkiegu NTFS baimenak.

![AGDLP talde lokalak Active Directory-n](Capturas%20Sis/Captura%20de%20pantalla%202026-12-15%20093301.png)

### Baimenen taula

| Karpeta (`E:\4TFlix-Karpetak\`) | Partekatze-baimenak (Share) | NTFS baimenak (herentzia desgaituta) |
|---|---|---|
| `Orokorra` | `Usuarios autentificados`: Aldatu eta Irakurri | `SYSTEM`, `Administradores`: Kontrol osoa; `DL_Orokorra` (`GG_Langileak`): Aldatu |
| `IT` | `Usuarios autentificados`: Aldatu eta Irakurri | `SYSTEM`, `Administradores`: Kontrol osoa; `DL_IT` (`GG_IT`): Aldatu |
| `Administrazioa` | `Usuarios autentificados`: Aldatu eta Irakurri | `SYSTEM`, `Administradores`: Kontrol osoa; `DL_Administrazioa` (`GG_Administrazioa`): Aldatu |
| `Edukiak` | `Usuarios autentificados`: Aldatu eta Irakurri | `SYSTEM`, `Administradores`: Kontrol osoa; `DL_Edukiak` (`GG_Edukiak`): Aldatu |

Partekatze-baimenetan `Todos` kendu eta `Usuarios autentificados` utzi dugu (Aldatu eta Irakurri). NTFS atalean herentzia desgaitu dugu eta `BUILTIN\Usuarios` kendu dugu (`icacls` erabiliz egiaztatuta), horrela departamentu bakoitza bere karpetan bakarrik sar dadin eta erabiltzaileek `Control total` izan ez dezaten.

![IT karpetaren partekatze-baimenak](Capturas%20Sis/Captura%20de%20pantalla%202026-12-15%20093539.png)

![IT karpetaren NTFS baimenak](Capturas%20Sis/Captura%20de%20pantalla%202026-12-15%20093433.png)

### Sarbide-probak (baimenduta eta ukatuta)

Bezero-ekipotik IT departamentuko erabiltzaile batekin probak egin ditugu:
- `\\Zerbitzaria-4T\IT` karpetan arazorik gabe sartu da eta `PRUEBA IT LANGILEA` fitxategia sortu ahal izan du.
- `\\Zerbitzaria-4T\Administrazioa` karpetan sartzen saiatzean, Windows-ek sarbidea ukatu dio baimenik ez duelako.

![Baimendutako sarbidea IT karpetan](Capturas%20Sis/Captura%20de%20pantalla%202026-12-15%20093138.png)

![Ukatutako sarbidea Administrazioa karpetan](Capturas%20Sis/Captura%20de%20pantalla%202026-12-15%20092644.png)

---

## 6. Karpetak idazmahaian automatikoki eta direktibak (GPO)

Langileek sareko karpetak eskuz bilatu behar ez izateko eta enpresako segurtasuna bermatzeko, hainbat **GPO** sortu eta lotu ditugu `gpmc.msc` kontsolatik:

- **Karpeten automatizazioa (`GPO_Karpeta_Orokorra`, `GPO_Karpeta_IT`, `GPO_Karpeta_Administrazioa`, `GPO_Karpeta_Edukiak`)**: *GPO Preferences → Accesos directos* erabiliz, erabiltzaile bakoitzaren mahaigainean (`Escritorio`) bere departamentuko karpeta eta `Orokorra` karpeta automatikoki agertzen dira saioa hastean.
- **Pasahitzen politika (`Default Domain Policy`)**: pasahitz seguruak eta kontu-blokeoa hainbat saiakera okerren ondoren.
- **Erabiltzaileen segurtasuna (`GPO_Segurtasuna_Langileak`)**: `Administrazioa` eta `Edukiak` UAtan lotuta (ITn ez, teknikariek tresnak behar dituztelako), Kontrol Panela, Ezarpenak eta CMD blokeatzeko.
- **Ingurunea eta sarrera-oharra (`GPO_Ingurunea_4TFlix` eta `GPO_Ingurunea_Ekipoak`)**: pantaila-babeslea pasahitzarekin inaktibitatearen ondoren eta saioa hasi aurreko ohar korporatiboa (`4TFlix - Debekatutako sarrera`).

![GPO guztiak lotuta gpmc.msc kontsolan](Capturas%20Sis/Captura%20de%20pantalla%202026-12-16%20094956.png)

![Karpeta baten sarbide zuzena GPO bidez konfiguratuta](Capturas%20Sis/Captura%20de%20pantalla%202026-12-16%20095201.png)

### Bezeroetan egiaztatzea (`gpresult`)

Bezeroan `gpupdate /force` exekutatu eta saioa hastean, dena behar bezala aplikatzen dela egiaztatu dugu:
- Hasieran 4TFlix-eko sarrera-oharra agertzen da.
- Administrazioko erabiltzailearen mahaigainean `Administrazioa` eta `Orokorra` karpetak automatikoki agertu dira.
- `gpresult /r` komandoarekin GPO guztiak errorerik gabe aplikatu direla egiaztatu dugu.

![4TFlix sarrera-oharra bezeroan](Capturas%20Sis/Captura%20de%20pantalla%202026-12-16%20094156.png)

![Karpetak automatikoki bezeroaren mahaigainean](Capturas%20Sis/Captura%20de%20pantalla%202026-12-16%20094729.png)

![GPOen egiaztapena gpresult /r bidez](Capturas%20Sis/Captura%20de%20pantalla%202026-12-16%20094427.png)

---

## 7. Babeskopien plana, automatizazioa eta berreskuratzea

Datuak eta domeinua hondamen baten aurrean babesteko, VirtualBox-en 50 GB-ko disko dedikatu berri bat (`BACKUP_Disk.vdi`) gehitu diogu zerbitzariari, babeskopiak RAID 5etik eta sistemako diskotik aparte gordetzeko.

Ondoren, **Windows Server Backup** (*Copias de seguridad de Windows Server*) ezaugarria instalatu eta eguneroko babeskopia automatikoa programatu dugu (lan-ordutegitik kanpo):
- **Zer gordetzen da**: *Sistemaren egoera* (Active Directory, DNS, GPOak) + `E:\4TFlix-Karpetak` (enpresako fitxategi guztiak).
- **Mota**: lehenengo kopia osoa eta hurrengoak inkrementalak, lekua eta denbora aurrezteko.
- **Helburua**: babeskopietarako disko dedikatu independentea.

Azkenik, **berreskuratze-proba** egin dugu: `E:\4TFlix-Karpetak` barruko fitxategi bat ezabatu dugu eta *Windows Server Backup*-eko *Recuperar* morroiarekin bere jatorrizko tokira leheneratu dugu, edukia osorik mantentzen zela egiaztatuz.

<!-- HEMEN GEHITU 7. ATALEKO BABESKOPIEN ETA BERRESKURATZE-PROBAREN KAPTURAK -->

---

## 8. Baliabideen monitorizazioa eta alertak

Zerbitzariaren errendimendua kontrolatzeko, **PerfMon** (*Monitor de rendimiento*) tresnan bi bilketa-multzo sortu ditugu:

1. **`Monitorizazio 4TFlix`**: zerbitzariko 4 baliabide nagusiak neurtzen ditu 5 segundoro:
   - CPU: `\Procesador(_Total)\% de tiempo de procesador`
   - RAM: `\Memoria\% de bytes confirmados en uso`
   - Diskoa: `\Disco lógico(_Total)\% de tiempo de disco`
   - Sarea: `\Interfaz de red(*)\Total de bytes/s`

![Monitorizazio 4TFlix kontagailuen konfigurazioa](Capturas%20Sis/Captura%20de%20pantalla%202026-12-17%20115138.png)

2. **`Alerta CPU 4TFLIX`**: CPUaren erabilera **%70etik gora** igotzen denean alerta bat aktibatzeko eta Gertaeren bisorean (*Visor de eventos*) erregistratzeko konfiguratu dugu.

![Alerta CPU 4TFLIX muga-alertaren konfigurazioa](Capturas%20Sis/Captura%20de%20pantalla%202026-12-17%20115233.png)

### Estres-proba eta alertaren egiaztapena

Alerta benetan saltatzen duela frogatzeko, PowerShell bidez estres-komando bat exekutatu dugu CPUa %70etik gora igotzeko (`71%` CPU eta `93%` memoria).

![CPU estres-proba Ataza-kudeatzailean](Capturas%20Sis/Captura%20de%20pantalla%202026-12-17%20115033.png)

Ondoren, **Gertaeren bisorean** (`Diagnosis-PLA / Operativo`) **2031 gertaera** agertu dela egiaztatu dugu, CPUak %70eko muga gainditu duela (`70.82%`) jakinaraziz.

![2031 alerta-gertaera Gertaeren bisorean](Capturas%20Sis/Captura%20de%20pantalla%202026-12-17%20115439.png)

---

## 9. WSUS zerbitzua (eguneratze zentralizatuak)

Domeinuko bezeroen Windows eguneratzeak zentralizatzeko **WSUS (Windows Server Update Services)** rola instalatu dugu `Zerbitzaria-4T` zerbitzarian.

Hasieran **WID** (*Windows Internal Database*) datu-basearekin postinstalazioak `3605` errorea eman zigun (`C:\Windows\WID\Log\error.log` fitxategian `DBVerify.dll` sinadura-errorea zela ikusi genuen). Arazo hori konpontzeko, **SQL Server 2025 Express** instalatu dugu eta WSUS SQL Server konexioarekin (`ZERBITZARIA-4T\SQLEXPRESS`) konfiguratu dugu.

Ondoren:
- WSUS morroian `Windows 10` produktua eta eguneratze kritikoak/segurtasunekoak hautatu eta sinkronizatu ditugu.
- `Bezeroak_4TFlix` ekipo-taldea sortu dugu WSUS kontsolan eta eguneratzeak onartu ditugu.
- `GPO_WSUS_4TFlix` direktiba sortu eta `Ekipoak` UAn lotu dugu, bezeroek `http://Zerbitzaria-4T.4TFlix.server:8530` helbidetik har ditzaten eguneratzeak.
- Bezeroan egiaztatu dugu GPOa aplikatu dela eta ekipoa WSUS kontsolan agertzen dela.

<!-- HEMEN GEHITU 9. ATALEKO WSUS KAPTURAK (error.log, WSUS taldeak/onarpenak, GPO_WSUS_4TFlix eta bezeroa kontsolan) -->

---

## 10. WDS zerbitzua (SO instalazioa sare bidez - PXE)

Bezero-ekipoetan sistema eragilea USBrik gabe sare bidez instalatzeko **WDS (Windows Deployment Services)** rola instalatu eta konfiguratu dugu `Zerbitzaria-4T.4TFlix.server` zerbitzarian:

- Windows 10 ISOtik abio-irudia (`boot.wim` - *Microsoft Windows Setup x64*) eta `WIN10_4TFlix` irudi-taldean instalazio-irudia (`install.wim` - *Windows 10 Pro x64*) kargatu ditugu WDS kontsolan.

![Windows 10 Pro instalazio-irudia gehitzen WDSn](Capturas%20Sis/Captura%20de%20pantalla%202026-12-18%20124732.png)

![WDS zerbitzaria martxan boot.wim abio-irudiarekin eta WIN10_4TFlix taldearekin](Capturas%20Sis/Captura%20de%20pantalla%202026-12-18%20124949.png)

- Sareko PXE abioa konfiguratu dugu bezeroak saretik abiarazi ahal izateko.
- Makina birtual huts bat sare bidez (PXE) abiarazi dugu eta Windows 10 sistema eragilea osorik instalatu dugu sare bidez.

<!-- HEMEN GEHITU PXE ABIOAREN ETA BEZEROKO INSTALAZIOAREN KAPTURAK -->
