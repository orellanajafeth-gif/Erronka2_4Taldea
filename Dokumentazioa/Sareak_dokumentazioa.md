# Erronkako sarea

<img src="sareak_kapturak/00_azala.png" alt="Erronkako sarea" width="500">

## Aurkibidea

- [Sare mapa](#sare-mapa)
- [Router konfigurazioak](#router-konfigurazioak)
- [IsarD Web zerbitzaria](#isard-web-zerbitzaria)
- [Konektibitate probak](#konektibitate-probak)

---

## Sare mapa

<img src="sareak_kapturak/01_sare_mapa.png" alt="Sare mapa" width="600">

---

## Router konfigurazioak

### IT LAN gateway-a

Hau da gure LAN-eko nodo zentrala esate baterako. Zerbitzari sarea eta gure beste bi sub-sareak konektatzen ditu. Honetarako Mikrotik router bat erabili dugu, zerbitzari sarean IP finko bat emanda eta NAT batera jaistea.

100 gailu ezarri dugu maximo bezala /25 maskara erabiliz eta DHCP-rekin zehaztuta zenbaki horretara.

- 100 ekipo
- 2⁷ = 128
- 32 − 7 = 25 da sarearen maskara
- **192.168.40.0/25**

<img src="sareak_kapturak/02_it_gateway.png" alt="IT LAN gateway-a" width="300">

### Bezeroak gateway-a

Honek bezeroen sarea kudeatzen du. Mikrotik-era konektatzen da …40.5 IP-az eta 192.168.20.0/27 subsarea sortzen du. Sare honek WLAN router bat erabiltzen du bezeroak mugikorraz ahal konektatzeko. DHCP zerbitzuak 20 gailuri soilik emango dio IP.

- 20 ekipo
- 2⁵ = 32
- 32 − 5 = 27 da sarearen maskara
- **192.168.20.0/27**
-  Nola interfaze honetan ezin dugu horrela aplikatu beste maskara mota kalkulatu behar dugu.
-  32 = 11100000 = 128 + 64 + 32 = 224
-  **255.255.255.224** izango zen maskara

<img src="sareak_kapturak/05_bezeroak_wan.png" alt="Bezeroak gateway: WAN" width="500">

<img src="sareak_kapturak/06_bezeroak_lan.png" alt="Bezeroak gateway: LAN" width="450">

<img src="sareak_kapturak/07_bezeroak_dhcp.png" alt="Bezeroak gateway: DHCP" width="450">

<img src="sareak_kapturak/08_bezeroak_wireless.png" alt="Bezeroak gateway: Wireless" width="450">

**Mugikorra integratuta:**

<img src="sareak_kapturak/09_bezeroak_mugikorra.png" alt="Mugikorra integratuta" width="220">

### Inprimagailuak gateway-a

Gateway honek inprimagailuen gela kudeatzen du, eta honek 10 gailu izango du. IT saretik …40.6 IP-a hartuko du eta 192.168.10.0/28 sarea izango du. DHCP-ek 10 gailuri emango dio IP-a inprimagailuetara konektatzeko, inprimagailuek IP finkoa izango dute.

- 10 ekipo
- 2⁴ = 16
- 32 − 4 = 28 izango da sarearen maskara
- **192.168.10.0/28**
- Nola interfaze honetan ezin dugu horrela aplikatu beste maskara mota kalkulatu behar dugu.
- 16 = 11110000 = 128 + 64 + 32 + 16 = 240
- Maskara **255.255.255.240** izango zen

<img src="sareak_kapturak/12_inprimagailuak_wan.png" alt="Inprimagailuak gateway: WAN" width="350">

<img src="sareak_kapturak/13_inprimagailuak_lan_dhcp.png" alt="Inprimagailuak gateway: LAN eta DHCP" width="400">

---

## IsarD Web zerbitzaria

Gure enpresa web-streaming zerbitzuetan oinarritzen da. Horregatik web zerbitzari bat derrigorrezkoa da. IsarD-ren cloud machine-ak erabiliko dugu ataza honetarako.

Lehen makina bera konfiguratu behar dugu.

<img src="sareak_kapturak/16_isard_goiburua.png" alt="IsarD cloud machine" width="500">

<img src="sareak_kapturak/17_isard_hardware.png" alt="Makinaren konfigurazioa" width="700">

Gero IIS eta DNS zerbitzuak konfiguratu:

<img src="sareak_kapturak/18_dns_asistentea.png" alt="DNS zerbitzaria konfiguratzeko asistentea" width="400">

<img src="sareak_kapturak/19_dns_zona_zuzena.png" alt="DNS: zona zuzena" width="550">

<img src="sareak_kapturak/20_dns_zona_alderantzizkoa.png" alt="DNS: zona alderantzizkoa" width="550">

Gero C:/InterPub-en zure orriaren karpeta sortu eta han txertatu:

<img src="sareak_kapturak/21_inetpub_karpeta.png" alt="Orriaren karpeta" width="300">

"Nueva pagina" eta karpeta hori ezarri IIS-en:

<img src="sareak_kapturak/22_iis_gunea.png" alt="IIS gunea" width="450">

Behin hau eginda zerbitzariaren IP-az edo konfiguratutako DNS-a erabiliz web orrira eramango behar zeniguke.

Bezeroen saretik konektatuta:

<img src="sareak_kapturak/23_nabigatzailea.png" alt="Web orria bezeroen saretik" width="400">

---

## Konektibitate probak

### 10.X (inprimagailuak) saretik

<img src="sareak_kapturak/24_tracert.png" alt="tracert 8.8.8.8" width="450">

### 70.X saretik 40.X-ra, NAT proba

192.168.40.120 IP-tik nire 192.168.70.203 makinara egin dugu ping.

<img src="sareak_kapturak/25_ipconfig_ethernet.png" alt="ipconfig: Ethernet" width="450">

<img src="sareak_kapturak/26_ipconfig_wifi.png" alt="ipconfig: Wi-Fi" width="450">

Routerrak NAT izaterakoan, sare barruko gailua agertu beharrean Mikrotikaren IP-a agertuko da, hau da NAT-aren funtzioa.

<img src="sareak_kapturak/27_wireshark_nat.png" alt="Wireshark: NAT proba" width="700">

### Bi subsareen artean

Orain bi subsareen artean, ez duela NAT-erik gailu-beraren IP-a aurkeztu beharko zen.

Nire bezeroen sareko mugikorrera egin dut ping 20.11 IP-a zuela, inprimagailu saretik (10.0/28).

<img src="sareak_kapturak/28_wireshark_subsareak.png" alt="Wireshark: subsareen arteko ping-a" width="450">
