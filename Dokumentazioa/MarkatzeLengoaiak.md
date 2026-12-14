---
layout: page
title: Markatze Lengoaiak
---

# Web Orriaren Garapena - Proiektuaren Dokumentazioa

## 1. Weborriaren Garapena

Proiektu honen weborria **HTML**, **CSS** eta **JavaScript** erabiliz garatu dugu, beste liburutegi edo framework-ik gabe. Streaming plataforma baten orriak sortu ditugu: **Filmak**, **Telesailak**, **Dokumentalak** eta **Harpidetza**. Orri guztiek egitura bera dute (nabigazio-barra, eduki nagusia eta footer-a), eta fitxategi hauek erabiltzen dituzte:

- **HTML:** `filmak.html`, `telesailak.html`, `dokumentalak.html` eta `Harpidetza.html` (egitura).
- **CSS:** `style.css` (orri guztientzako estilo orokorra) eta `style_telesailak+filmak+dokumentalak+harpidetza.css` (lau orrientzako estilo partekatua).
- **JavaScript:** `function_filmak.js`, `function_telesailak.js`, `function_dokumentalak.js` eta `function_harpidetza.js` (prezioen kalkulua).

![markatzeirudia1](IMG_Dokumentazioa/markatzeirudia1.png)
![markatzeirudia2](IMG_Dokumentazioa/markatzeirudia2.png)

---

## 2. Visual Studio Code

### 2.1. HTML

HTML erabili dugu orrien egitura definitzeko. Erabilitako elementu eta atributu nagusiak:

- **Dokumentuaren oinarria:** `<!DOCTYPE html>`, `<html lang="en">`, `<head>`, `<body>`, `<meta charset="UTF-8">`, `<meta name="viewport">` eta `<title>`.
- **Fitxategi estiloak lotzeko:** `<link rel="stylesheet" href="style.css">` eta `<link rel="stylesheet" href="style_telesailak+filmak+dokumentalak+Harpidetza.css">`. Bi CSS fitxategi lotu ditugu: orokorra eta orri-multzoarena.
- **Fitxategi scriptak lotzeko:** `<script src="function_filmak.js"></script>`, `body`-aren amaieran, DOM-a kargatuta egon dadin.
- **Edukiontzien antolaketa:** `<div>` (`navbar`, `row`, `footer_sekzioa`) eta `<main>` elementuak (eduki nagusia eta footer-a).
- **Nabigazioa:** `<ul>`, `<li>` eta `<a>` elementuak, orri desberdinak lotzeko (`index.html`, `filmak.html`, `telesailak.html`, `dokumentalak.html`, `Harpidetza.html`).
- **Izenburuak:** `<h2>` orriaren izenburuarako eta `<h3>` eduki bakoitzaren izenerako.
- **Irudiak:** `<img>` elementua atzeko irudia, logoa, azalak, harpidetza-ikonoak eta sare sozialen ikonoak txertatzeko.
- **Botoiak:** `<button>` elementua, film, telesail, dokumental eta harpidetza bakoitza klik egiteko elementu bihurtzeko.
- **Taula:** `<table>`, `<tr>` eta `<td>` elementuak footer-eko laguntza-loturak ordenatzeko.
- **Testua:** `<p>` elementua enpresaren izena, leloa eta copyright-a idazteko.
- **Kanpo loturak:** `target="_blank"` atributua, YouTube, Google eta Instagram orri berri batean irekitzeko.
- **Identifikatzaileak:** `id` atributua JavaScript-ek botoiak aurkitzeko (`peli1`, `tel1`, `dok1`, `basiko`, `premium`, `familiarra`).
- **Klaseak:** `class` atributua elementuei estiloa emateko (`fondo`, `navbar`, `navbar_lista`, `link`, `navbar1`, `navbar_img`, `dok_titulo`, `row`, `box`, `box_img`, `footer`, `footer_sekzioa`, `footer_link`, `footer_table`).

**Orrien edukia:**

| Orria | Edukia | Botoien `id`-ak |
|---|---|---|
| `filmak.html` | Arrival, Parasite, El Padrino, Pulp Fiction | `peli1` - `peli4` |
| `telesailak.html` | Game Of Thrones, Chernobyl, Better Call Saul, Black Mirror | `tel1` - `tel4` |
| `dokumentalak.html` | Al Borde De La Tierra, Free Solo, Trophy, MH370 | `dok1` - `dok4` |
| `harpidetza.html` | Basikoa, Premiuma, Familiarra | `basiko`, `premium`, `familiarra` |

---

### 2.2. CSS

CSS erabili dugu orrien diseinua eta itxura definitzeko.

**Erabilitako propietate nagusiak:**

- **Testua:** `font-family`, `font-size`, `font-weight`, `text-decoration`, `color`.
- **Kutxa-eredua:** `margin`, `padding`, `height`, `width`, `box-sizing`.
- **Koloreak:** `background-color`, `rgb()` eta `color`, kolore hamaseitarrekin (`#000000`, `#b00000`) batera.
- **Itxura:** `border-radius`, `box-shadow`, `list-style`.
- **Kokapena:** `position`, `left`, `right`, `z-index`, atzeko irudia gainerako edukiaren azpian uzteko.
- **Diseinua:** `display`, `flex`, `flex-wrap`, `flex-direction`, `justify-content`, `align-items`, `gap`.
- **Animazioak:** `transition` eta `transform: scale()`.

**Selektoreak:**

1. **Etiketa-selektoreak:** `body`.
2. **Klase-selektoreak:** `.navbar`, `.navbar_lista`, `.link`, `.navbar1`, `.navbar_img`, `.fondo`, `.logo`, `.dok_titulo`, `.row`, `.box`, `.box_img`, `.footer`, `.footer_sekzioa`, `.footer_link`, `.footer_table`.
3. **Selektore konposatuak:** `.navbar ul` eta `.footer_link.instagram` (bi klase dituen elementuak).
4. **Pseudo-klaseak:** `:hover`, saguaren gainean jartzean efektuak sortzeko, eta `:nth-child(2)` / `:nth-child(3)`, footer-eko bigarren eta hirugarren sekzioari estilo propioa emateko.

**CSS fitxategien banaketa:**

- **`style.css`:** orri guztien oinarria (`body`, atzeko irudia, nabigazio-barra eta footer-a).
- **`style_telesailak+filmak+dokumentalak+harpidetza.css`:** lau orrietan errepikatzen den edukiaren diseinua (`.dok_titulo`, `.row`, `.box`, `.box_img`).

Horrela, estilo bera berrerabiltzen dugu eta ez dugu kodea errepikatu behar.

---

### 2.3. Flexbox

Elementuak antolatzeko **Flexbox** diseinu-sistema erabili dugu.

- **`body`:** `display: flex` eta `flex-direction: column`, elementuak zutabean antolatzeko.
- **`.navbar`:** `justify-content: space-between` eta `align-items: center`, loturak ezkerrean eta "Harpidetza" lotura eskuinean jartzeko, bertikalki zentratuta.
- **`.navbar_lista`:** `display: flex` eta `align-items: center`, logoa eta nabigazio-loturak lerro berean jartzeko.
- **`.row`:** `display: flex`, `flex-wrap: wrap` eta `justify-content: space-around`, edukien kutxak lerro batean antolatzeko; pantaila txikian hurrengo lerrora pasatzen dira.
- **`.box`:** `flex: 0 0 250px`, kutxa bakoitzak 250px-ko zabalera finkoa izateko.
- **`.footer`:** `flex-direction: row` eta `justify-content: space-between`, hiru sekzioak errenkadan jartzeko.
- **`.footer_sekzioa`:** `flex: 1`, hiru sekzioek leku bera hartzeko.
- **`.footer_sekzioa:nth-child(2)`:** `justify-content: center` eta `align-items: center`, sare sozialen ikonoak erdian zentratzeko.
- **`.footer_sekzioa:nth-child(3) table`:** `margin-left: auto`, taula eskuinean kokatzeko.
- **`margin-top: 40vh`** footer-ean, edukiaren eta footer-aren artean tartea uzteko.

---

### 2.4. JavaScript

JavaScript erabili dugu orriei funtzionalitatea emateko: edukia (filma, telesaila edo dokumentala) edo harpidetza hautatzean, prezioa kalkulatzen da. Fitxategi bakoitzak bere orriari dagokio.

**Erabilitako kontzeptu nagusiak:**

- **Aldagaiak:** `var`, elementuak gordetzeko (`var peli1 = ...`) eta kalkuluen emaitzak gordetzeko (`hilabete`, `ordaindu`).
- **DOM-a atzitzea:** `document.getElementById()`, HTML-ko botoiak `id`-aren bidez aurkitzeko.
- **Gertaerak:** `addEventListener("click", ...)`, botoian klik egitean kodea exekutatzeko.
- **Arrow function-ak:** `() => { ... }`, gertaera bakoitzaren funtzioa idazteko.
- **Erabiltzailearekin elkarrekintza:** `prompt()` hilabete kopurua eskatzeko eta `alert()` emaitza erakusteko.
- **Datu motak eta balidazioa:** `Number()` testua zenbaki bihurtzeko eta `Number.isInteger()` zenbaki osoa dela egiaztatzeko.
- **Baldintzak:** `if / else` eta `&&` operadore logikoa (`hilabete` osoa eta 0 baino handiagoa den egiaztatzeko).
- **Eragiketak:** biderketa (`10 * hilabete`) eta testuen kateatzea (`+`) mezua osatzeko.

**Prezioak:**

| Fitxategia | Orria | Zer eskatzen du | Prezioa |
|---|---|---|---|
| `function_filmak.js` | Filmak | Filma zenbat hilabetez | 10 € / hilabete |
| `function_telesailak.js` | Telesailak | Telesaila zenbat hilabetez alokatu | 10 € / hilabete |
| `function_dokumentalak.js` | Dokumentalak | Dokumentala zenbat hilabetez alokatu | 10 € / hilabete |
| `function_harpidetza.js` | Harpidetza | Harpidetza zenbat hilabetez | Basikoa: 12 €, Premiuma: 20 €, Familiarra: 35 € / hilabete |

**Funtzionamendua:**

1. Erabiltzaileak botoi batean egiten du klik.
2. `prompt()` leihoak hilabete kopurua eskatzen du.
3. Balioa zenbaki oso positiboa bada, prezioa kalkulatzen da (`prezioa * hilabete`) eta `alert()` bidez erakusten da (adibidez: `10 * 3 = 30€`).
4. Bestela, errore-mezu bat erakusten da: *"Sartu zenbaki positibo osoak."*

---

### 2.5. Interaktibitatea eta Efektuak

**CSS-ko `:hover` pseudo-klasea** eta **JavaScript** konbinatu ditugu interaktibitatea lortzeko:

- **Nabigazio-loturak (`.navbar1:hover`):** itzala (`box-shadow`) eta kolore ilunagoa.
- **Harpidetza lotura (`.Harpidetza:hover`):** efektu bera.
- **Edukien kutxak (`.box:hover`):** `transform: scale(1.3)`, kutxa handitzeko, `transition: 0.3s` bidez animazio leun batekin.
- **Sare sozialen ikonoak (`.footer_link:hover`):** itzala (`box-shadow`).
- **Footer-eko loturak (`.footer_table:hover`):** azpimarra (`text-decoration: underline`).
- **Klik egitean (JavaScript):** `prompt()` eta `alert()` leihoak, prezioa kalkulatzeko.

---

### 2.6. Fitxategien Antolaketa

```
1-Erronka-WEB-ORRIA/
├── index.html
|   └── style.css
├── filmak.html
|   ├── style.css
|   ├── style_telesailak+filmak+dokumentalak+harpidetza.css
|   └── function_filmak.js
├── telesailak.html
|   ├── style.css
|   ├── style_telesailak+filmak+dokumentalak+harpidetza.css
|   └── function_telesailak.js
├── dokumentalak.html
|   ├── style.css
|   ├── style_telesailak+filmak+dokumentalak+harpidetza.css
|   └── function_dokumentalak.js
├── harpidetza.html
|   ├── style.css
|   ├── style_telesailak+filmak+dokumentalak+harpidetza.css
|   └── function_harpidetza.js
└── IMG/
```