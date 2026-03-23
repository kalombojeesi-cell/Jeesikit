# Jeesi Toolkit PWA Split

Yksi julkaisuvalmis PWA-paketti `Jeesi Toolkit v1` -versiolle.

## Mitä tassa on

- `index.html`
  - itse appi
- `manifest.webmanifest`
  - installoitava PWA-asennus
- `sw.js`
  - offline-cache ja app shell
- `offline.html`
  - fallback kun verkkoa ei ole
- `icons/`
  - PWA- ja puhelinikonit
- `serve-local.command`
  - nopea paikallinen testikaynnistys

## Nopein tapa testata

1. Avaa taman kansion sisalla `serve-local.command`
2. Selain avaa osoitteen `http://localhost:4173`
3. Testaa:
   - appi aukeaa
   - `Asenna appi` ilmestyy tuettuun selaimeen
   - offline-status vaihtuu valmiiksi
   - puhelimessa voit lisata taman kotinaytolle

## Miten julkaista

Julkaise taman kansion sisalto sellaisenaan samalle web-polulle:

- `index.html`
- `manifest.webmanifest`
- `sw.js`
- `offline.html`
- `icons/...`

Suositus:

- kayta HTTPS:ta
- pidä appi omassa kansiossaan, esim. `/toolkit/`
- jos julkaiset alikansioon, pidä tiedostojen keskinainen rakenne samana

## Puhelin + kone -synkka

Appissa on nyt `Cloud sync` -nakyma.

Kayttopolku:

1. Avaa appi koneella
2. Mene kohtaan `Cloud sync`
3. Lisaa GitHub token, jossa on gist-oikeus
4. Paina `Luo uusi sync-gist`
5. Paina `Kopioi setup`
6. Avaa sama appi puhelimessa
7. Liita setup kohtaan `Cloud sync`
8. Paina `Synkkaa nyt`

Taman jalkeen sama data voidaan vetaa puhelimeen ja takaisin koneelle.

## Huomio

Jos avaat `index.html` suoraan `file://`-tilassa, appi toimii muuten mutta:

- service worker ei rekisteroidy
- oikea offline-PWA ei aktivoidu
- selaininstall ei nay aina

Eli varsinainen PWA-testitila on `localhost` tai `https://`.


Split-versiossa HTML, CSS ja JavaScript ovat erillisissa tiedostoissa.
