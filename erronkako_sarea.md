# Erronkako sarea

![Erronkako sarea](irudiak/00_azala.png)

## Aurkibidea

- [Sare mapa](#sare-mapa)
- [Router konfigurazioak](#router-konfigurazioak)
- [IsarD Web zerbitzaria](#isard-web-zerbitzaria)
- [Konektibitate probak](#konektibitate-probak)

---

## Sare mapa

![Sare mapa](irudiak/01_sare_mapa.png)

---

## Router konfigurazioak

### IT LAN gateway-a

Hau da gure LAN-eko nodo zentrala esate baterako. Zerbitzari sarea eta gure beste bi sub-sareak konektatzen ditu. Honetarako Mikrotik router bat erabili dugu, zerbitzari sarean IP finko bat emanda eta NAT batera jaistea.

100 gailu ezarri dugu maximo bezala /25 maskara erabiliz eta DHCP-rekin zehaztuta zenbaki horretara.

- 100 ekipo
- 2⁷ = 128
- 32 − 7 = 25 da sarearen maskara
- **192.168.40.0/25**

![IT LAN gateway-a](irudiak/02_it_gateway.png)

### Bezeroak gateway-a

Honek bezeroen sarea kudeatzen du. Mikrotik-era konektatzen da …40.5 IP-az eta 192.168.20.0/27 subsarea sortzen du. Sare honek WLAN router bat erabiltzen du bezeroak mugikorraz ahal konektatzeko. DHCP zerbitzuak 20 gailuri soilik emango dio IP.

- 20 ekipo
- 2⁵ = 32
- 32 − 5 = 27 da sarearen maskara
- **192.168.20.0/27**

![Bezeroak gateway: WAN](irudiak/05_bezeroak_wan.png)

![Bezeroak gateway: LAN](irudiak/06_bezeroak_lan.png)

![Bezeroak gateway: DHCP](irudiak/07_bezeroak_dhcp.png)

![Bezeroak gateway: Wireless](irudiak/08_bezeroak_wireless.png)

**Mugikorra integratuta:**

![Mugikorra integratuta](irudiak/09_bezeroak_mugikorra.png)

### Inprimagailuak gateway-a

Gateway honek inprimagailuen gela kudeatzen du, eta honek 10 gailu izango du. IT saretik …40.6 IP-a hartuko du eta 192.168.10.0/28 sarea izango du. DHCP-ek 10 gailuri emango dio IP-a inprimagailuetara konektatzeko, inprimagailuek IP finkoa izango dute.

- 10 ekipo
- 2⁴ = 16
- 32 − 4 = 28 izango da sarearen maskara
- **192.168.10.0/28**

![Inprimagailuak gateway: WAN](irudiak/12_inprimagailuak_wan.png)

![Inprimagailuak gateway: LAN eta DHCP](irudiak/13_inprimagailuak_lan_dhcp.png)

---

## IsarD Web zerbitzaria

Gure enpresa web-streaming zerbitzuetan oinarritzen da. Horregatik web zerbitzari bat derrigorrezkoa da. IsarD-ren cloud machine-ak erabiliko dugu ataza honetarako.

Lehen makina bera konfiguratu behar dugu.

![IsarD cloud machine](irudiak/16_isard_goiburua.png)

![Makinaren konfigurazioa](irudiak/17_isard_hardware.png)

Gero IIS eta DNS zerbitzuak konfiguratu:

![DNS zerbitzaria konfiguratzeko asistentea](irudiak/18_dns_asistentea.png)

![DNS: zona zuzena](irudiak/19_dns_zona_zuzena.png)

![DNS: zona alderantzizkoa](irudiak/20_dns_zona_alderantzizkoa.png)

Gero C:/InterPub-en zure orriaren karpeta sortu eta han txertatu:

![Orriaren karpeta](irudiak/21_inetpub_karpeta.png)

"Nueva pagina" eta karpeta hori ezarri IIS-en:

![IIS gunea](irudiak/22_iis_gunea.png)

Behin hau eginda zerbitzariaren IP-az edo konfiguratutako DNS-a erabiliz web orrira eramango behar zeniguke.

Bezeroen saretik konektatuta:

![Web orria bezeroen saretik](irudiak/23_nabigatzailea.png)

---

## Konektibitate probak

### 10.X (inprimagailuak) saretik

![tracert 8.8.8.8](irudiak/24_tracert.png)

### 70.X saretik 40.X-ra, NAT proba

192.168.40.120 IP-tik nire 192.168.70.203 makinara egin dugu ping.

![ipconfig: Ethernet](irudiak/25_ipconfig_ethernet.png)

![ipconfig: Wi-Fi](irudiak/26_ipconfig_wifi.png)

Routerrak NAT izaterakoan, sare barruko gailua agertu beharrean Mikrotikaren IP-a agertuko da, hau da NAT-aren funtzioa.

![Wireshark: NAT proba](irudiak/27_wireshark_nat.png)

### Bi subsareen artean

Orain bi subsareen artean, ez duela NAT-erik gailu-beraren IP-a aurkeztu beharko zen.

Nire bezeroen sareko mugikorrera egin dut ping 20.11 IP-a zuela, inprimagailu saretik (10.0/28).

![Wireshark: subsareen arteko ping-a](irudiak/28_wireshark_subsareak.png)
