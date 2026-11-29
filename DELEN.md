# FinAura delen met anderen

Deze map is FinAura als **web-app**: één link die iedereen op zijn gsm of computer kan installeren, Android én iPhone. Net zoals TimeAura.

**Belangrijk om te weten (en om door te geven):**

- Iedereen begint met een **lege FinAura** (eerst met voorbeeldcijfers, die verdwijnen bij het eerste bedrag) en vult zelf zijn categorieën, kinderen en partner in.
- De gegevens blijven **alleen op het eigen toestel**. Er gaat niets naar een server, ook niet naar jou.
- Daardoor is een **back-up** nodig: FinAura vraagt er elke maand om (Budget → Je gegevens → Download alles).
- **Op gsm én computer?** Meld je bij Budget → **Op al je toestellen** op elk toestel aan met hetzelfde Google-account. Alles komt dan in een verborgen map in je eigen Google Drive en is overal hetzelfde. Dat geldt ook als back-up. Kassatickets scannen werkt alleen na zo'n aanmelding.

---

## 1. Je eigen gegevens overzetten (één keer)

1. Zet eerst de nieuwste versie van je FinAura op Google online (alleen **Index** is aangepast, zie hieronder bij 4).
2. Open je FinAura op Google (je `/exec`-link) op je computer. Ga naar **Budget** en klik in de kaart **Je gegevens** op **Download alles (.json)**. Je krijgt een bestand `FinAura <datum> (volledig).json`.
3. Open de nieuwe FinAura-app (zie stap 2 hieronder). Klik in de welkomstbalk op **Gegevens overzetten**, kies het .json-bestand en klik twee keer op **Importeren**.
4. Meld je daarna aan met Google (Budget → **Op al je toestellen**), zodat je gegevens ook op je gsm komen en veilig in je Drive staan.

Je spreadsheet blijft gewoon bestaan. Wil je de Google-versie niet meer gebruiken, dan hoef je niets te doen. Gebruik ze niet allebei door elkaar: wat je in de ene ingeeft, komt niet in de andere.

## 2. De app online zetten via GitHub Pages (één keer, ongeveer 10 minuten)

Je hebt al een GitHub-account van TimeAura.

1. Ga naar **github.com**, klik rechtsboven op **+** → **New repository**.
   - **Repository name**: `FinAura` (met hoofdletters F en A; het adres wordt dan `…/FinAura/`).
   - Kies **Public** (gratis GitHub Pages werkt alleen met een openbare repository; er staan geen bedragen in, alleen de app zelf).
   - Klik **Create repository**.
2. Klik op de link **uploading an existing file**. Sleep deze bestanden uit de map `FinAura\web` erin:
   `index.html`, `privacy.html`, `manifest.webmanifest`, `sw.js`, `icon.svg`, `icon-512.png`, `icon-192.png`, `icon-180.png`.
   Klik onderaan **Commit changes**.
3. Ga naar **Settings** → links **Pages**. Kies bij **Branch** `main` en `/ (root)` en klik **Save**.
4. Na een minuut of twee staat de app op `https://elsjespers.github.io/FinAura/`.

**Upload ook de nieuwe `sw.js` van TimeAura** (map `TimeAura\web`) naar je TimeAura-repository. FinAura en TimeAura staan op hetzelfde adres (github.io), en de oude versie van TimeAura zou de offline-kopie van FinAura opruimen.

## 3. Installeren op de gsm

- **Android (Chrome):** open de link, tik op ⋮ (rechtsboven) en kies **App installeren** of **Toevoegen aan startscherm**.
- **iPhone:** open de link **in Safari**, tik op het deel-icoon (vierkant met pijl omhoog) en kies **Zet op beginscherm**.

## 4. Een nieuwe versie plaatsen

Als FinAura verandert (in `google\Index.html`):

1. Rechtermuisklik op **build.ps1** in de map `FinAura\web` → **Uitvoeren met PowerShell**. Dat maakt een nieuwe `index.html`.
2. Ga op GitHub naar je repository `FinAura` → **Add file** → **Upload files**, sleep de gewijzigde bestanden erin (meestal alleen `index.html`) en klik **Commit changes**.
3. Na een paar minuten staat de nieuwe versie online. Iedereen krijgt ze vanzelf de volgende keer dat de app opent met internet. De gegevens blijven gewoon staan.

## Wat staat er in deze map

| Bestand | Waarvoor |
|---|---|
| `index.html` | de app (gemaakt door build.ps1, niet zelf aanpassen) |
| `privacy.html` | de privacyverklaring (Google vraagt die voor het aanmelden) |
| `manifest.webmanifest` | naam, kleuren en icoon van de app op de gsm |
| `sw.js` | laat de app zonder internet werken |
| `icon.svg`, `icon-*.png` | het app-icoon |
| `build.ps1` | maakt `index.html` uit de Google-versie (niet uploaden) |
| `google-client-id.txt` | de sleutel voor Google Drive, gebruikt door build.ps1 (niet uploaden; komt er na `SYNC-INSTELLEN.md`) |
