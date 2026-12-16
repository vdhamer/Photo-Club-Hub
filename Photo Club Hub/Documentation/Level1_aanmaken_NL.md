## Een level1.json bestand aanmaken voor een Fotobond afdeling

Dit stappenplan beschrijft hoe men een lijst met clubs aan kan maken, bijvoorbeeld voor een Fotobond Afdeling.
Het resulterende bestand is bedoeld om automatisch ingelezen te worden door [Photo Club Hub](https://github.com/vdhamer/Photo-Club-Hub)
en [Photo Club Hub HTML](https://github.com/vdhamer/Photo-Club-Hub-HTML). Daarom zijn er eisen ten aanzien van het formaat ("Level 1" JSON).
Er bestaan andere instructies om lijsten met _clubleden_ ("Level 2" JSON) toe te voegen. Level 2 kan op een later moment aangeleverd worden.

> 🕚 Het voor de allereerste keer aanmaken van een Level1 bestand met één of twee clubs zal misschien 1 uur kosten.
> Die tijd is nodig om de aanpak te begrijpen en te ontdekken hoe met de vereiste software om te gaan.
> Hierna zal aanvullen en aanpassen van de gegevens slechts minuten per club kosten.

1. Maak desgewenst een lokale kopie van de [TemplateMin.level1.json](https://github.com/vdhamer/Photo-Club-Hub/blob/main/JSON/TemplateMin.level1.json) ("Min") en    [TemplateMax.level1.json](https://github.com/vdhamer/Photo-Club-Hub/blob/main/JSON/TemplateMax.level1.json) ("Max") voorbeeldbestanden.
   _Min_ bevat een zo klein mogelijk voorbeeld. _Max_ is een voorbeeld met vrijwel alle beschikbare opties. Het volgen van de Min en de  Max links geeft een "download" icoon rechtsboven.

2. Maak een **kopie** van het [Max](https://github.com/vdhamer/Photo-Club-Hub/blob/main/JSON/TemplateMax.level1.json) bestand en geef het een passende bestandsnaam:
   - Voor Afdeling #3 (Drenthe - Vechtdal) zou je `clubsNL03.level1.json` kunnen kiezen.

   </br>

   > Tip: Je kunt desgewenst ook uitgaan van het [Min](https://github.com/vdhamer/Photo-Club-Hub/blob/main/JSON/TemplateMin.level1.json) bestand ipv Max.
   > Het [Min](https://github.com/vdhamer/Photo-Club-Hub/blob/main/JSON/TemplateMin.level1.json) bestand 
   > toont hoe het eruit ziet als bijna alle optionele invulvelden ontbreken.
   > Dit betekent dat je extra velden die je wilt vullen zelf moet toevoegen, bijvoorbeeld door die regels vanuit Max te kopiëren. 
   > In principe kunnen bij dit kopiëren fouten gemaakt worden, door iets teveel of iets te weinig over te nemen. Of door de extra gegevens op een verkeerde plek toe te voegen.
   > Dat is echter niet heel erg: in stap 7 staat hoe je het bestand kunt controleren. Het JSON formaat is nu eenmaal kieskeurig over haakjes en komma's.

3. Pas de naamgeving per **club** aan: `town`, `fullName`, en `nickName`:
    > Tip: gebruik voor het aanpassen van het bestand bijvoorbeeld [JSON Editor Online](https://jsoneditoronline.org).
    > Dat programma is speciaal bedoeld om zogenaamde "JSON" tekstbestanden aan te maken en te controleren.
    > Als alternatief kan je een kale editor gebruiken zoals [Windows NotePad](https://nl.wikipedia.org/wiki/Notepad), [NotePad++](https://nl.wikipedia.org/wiki/Notepad%2B%2B) of [Sublime Text](https://nl.wikipedia.org/wiki/Sublime_Text).
    Microsoft Word of Apple Pages zijn ongeschikt omdat ze van nature een eigen bestandsformaat gebruiken (.docx en .pages).

    - Voor de verkorte naam, `nickName`, gebruiken we een voorvoegsel voor het woord waarmee de clubnaam begint:

        | Voorvoegsel | Clubnaam begint met | Voorbeeld |
        |---|---|---|
        | `fc` | Fotoclub, en ook een fotocollectief | `fcDenDungen` |
        | `fg` | Fotogroep | `fgWaalre` |
        | `fk` | Fotokring | `fkHeemskerk` |
        | `fwg` | Fotowerkgroep | `fwgKiekNauw` |
        | `afc` | Amateur Fotoclub | `afcReusel` |
        | `afv` | AFV: Amateur Fotografen Vereniging | `afvVlaardingen` |
        | `afv` | AFV: Algemene Foto Vereniging | `afvSchagen` |

    Of een lidwoord zoals "De" of "Het" na het voorvoegsel blijft staan, beslis je per club: houd het als het helpt (`afvDePollen`), laat het weg als het ruis is (`fcSluiter` voor "Fotoclub De Sluiter"). Past geen van de voorvoegsels, gebruik dan de eigen afkorting van de club (`AFO`, `OFKC`).
    Deze nickname wordt vooral gebruikt voor Level 2 bestandsnamen en voor webadressen.
    Een nickname moet uniek zijn over alle bestanden. Heeft een andere club de gewenste nickname al, dan houdt de club die er het eerst stond hem, en krijgt de jouwe de plaatsnaam erbij: `fcPositievenBeuningen` naast `fcPositieven`.
    - Gebruik voor `town` de plaatsnaam zoals die ter plekke gebruikt wordt, in de lokale taal: `Köln` (niet Keulen), `Hurdegaryp` (Fries, niet Hardegarijp), `Den Bosch`. Alleen in Latijnse letters, dus `Tokyo`. De app toont de plaatsnaam vertaald in de taal van de gebruiker, berekend uit de coördinaten. Samen met `fullName` identificeert de plaatsnaam de club, dus verander hem niet zomaar.

4. Pas de locatie van de club aan (`coordinates`):
    - De coördinaten worden gebruikt om de nominale ligging van een club op landkaartjes aan te geven. Dan kan je clubs in de buurt ontdekken. De app werkt _niet_ met een traditioneel adres.
    - De coördinaten zullen er voor Nederland uitzien als b.v. 51.12345 en 5.67890. Dus met een punt ipv een komma. En waarden hebben rond de 52 en 5.
    - Je kunt de coordinaten met [maps.google.com](https://maps.google.com) uitlezen door op het gekozen adres rechts-te-klikken met de muis.
    - We kiezen normaal de locatie waar de club bijeenkomt of exposeert. Als dat ongewenst is, kan je een bekend
    plein, station of monument in de buurt kiezen. Als alternatief kan je minder cijfers achter de comma gebruiken. Hiermee introduceer je een minder nauwkeurige locatie die b.v. een kilometer verderop ligt.
    - Zou je per ongeluk `coordinates` weglaten, dan wordt de club weergegeven op coordinaten 0, 0. Dat is midden in zee bij West Africa. Dan zie je in de app een landkaart met alleen blauwe oceaan op de evenaar ten westen van Africa.
    </br>
    
    > Tip: De lijst met clubs hoeft niet in een keer compleet te zijn:
    > je kan dus eerst 1 of 2 clubs toevoegen om de kijken of alles goed gaat.
    > En de lijst vervolgens completer maken in een volgende versie.
    
6. Voeg bij voorkeur een opmerking (`remark`) toe.
    - Dit benadrukt iets bijzonders over deze club. Het maakt de informatie wat interessanter om door te bladeren. Praktische informatie mag uiteraard ook.
      Vermijd een standaard zin die voor vrijwel alle clubs van toepassing is (dus niet "wij streven ernaar om betere foto's te maken" of "wij vinden onszelf best gezellig").
    - Één goede keuze is een activiteit die de club onderscheidt, zoals een fotoketting waarbij ieder lid alleen reageert op de foto van het vorige lid.
      Dit is o.a. interessant voor andere clubs om nieuwe ideeën op te doen. De pagina's met het jaarprogramma zijn daarvoor vaak een betere bron dan de homepage.
    - Houd de tekst op maximaal 120 tekens per taal. De app toont de opmerking op twee regels en kapt een langere tekst af. Eén idee per opmerking is vaak genoeg.
    - `Remark` bevat minimaal een Nederlandse (NL) en een Engelstalige (EN) vertaling. De iOS app kiest automatisch de weer te geven taal op basis van de iOS instellingen.
    
7. Voeg voor aangesloten clubs hun vier-cijferig Fotobondnummer ("fotobondNumber") toe. Zie TemplateMax.level1.json voor voorbeelden.
    - Dit bestaat uit 3 tekstregels. Als een club geen lid is van de Fotobond, dan dient men die 3 regels weg te laten: hiermee weet de app of een club aangesloten is bij de Fotobond.
 
8. Deze controlestap is vooral nuttig als je [JSON Editor Online](https://jsoneditoronline.org) __niet__ gebruikt.
    - Er is bij [JSON Editor Online](https://jsoneditoronline.org) geen aparte JSON controle nodig.
      Het controleert namelijk tijdens invoer continue of de tekst voldoet aan de JSON spelregels.
      Hiermee worden bepaalde invoerfouten meteen als rode waarschuwing gesignaleerd, inclusief het regelnummer waar de fout gevonden is.
    - Om handmatig in deze stap een tekstbestand op dit soort fouten te controleren, kan je de volledige inhoud kopiëren naar [JSON Editor Online](https://jsoneditoronline.org).
        - JSON Editor Online vindt de eerste fout. Na correctie (kan binnen JSON Editor Online) gaat het op zoek naar een volgende fout.
        - Het JSON formaat let nogal nauw ten aanzien van komma's, dubbele punten, openen/sluiten van haakjes en aanhalingstekens. 
          Vandaar dat we hier aanraden om uit te gaan van een voorbeeldbestand.
        - Daarentegen is JSON totaal _niet_ kieskeurig wat betreft de hoeveelheid spaties, tabs of nieuwe regels.
          Inspringen van de tekst is heel nuttig voor menselijke lezers, maar de software analyseert de
          inhoud volledig aan de hand van de genoemde leestekens. Voorbeeld: het fragment
          ``` json
          "coordinates": {"latitude": 51.39184, "longitude": 5.46144}
          ```
          en
          ``` json
          "coordinates": {
             "latitude": 51.39184,
             "longitude": 5.46144
          }
          ```
          zijn wat de software (en de JSON standaard) betreft gelijkwaardig.
    </br>
    
    > Tip: het is handig om de clubs in alfabetische volgorde van __town__ (gemeente) in het Level 1 bestand te zetten:
    > dan valt het op als een club dubbel op de lijst voorkomt of als een club per ongeluk ontbreekt.

9. **Stuur** ons het gemaakte `level1.json` bestand. Dat mag ook een tussentijdse versie zijn. Wij zullen proberen binnen 24 uur te reageren.
    - Onze rol is om een de _technische_ juistheid te bewaken en om hulp te bieden.
      Wij kijken niet of de aangeleverde clubinformatie zelf correct is. Correcties en aanvullingen kunnen altijd naderhand.
    - Wij zetten, na technische controle, het bestand op een webserver en regelen waar nodig de integratie met de app.
      In de toekomst komt er (vroeger of later) de mogelijkheid om een Level 1 bestand op een eigen locatie online te zetten.
      Dan vindt de app het bestand op een vast adres. Maar kan het bestand "lokaal" bijgewerkt worden zonder centrale betrokkenheid.

10. **Controleer** of alles naar wens werkt via de [Photo Club Hub](https://www.fotobond-brabantoost.nl/nieuws/fotoclub-hub-app/) iOS app.
Of via een door ons gegenereerde webpagina die bereikbaar is vanuit [/hub/nl/clubs](https://www.fcDeGender.nl/hub/nl/clubs).

## Als een club mogelijk gestopt is: het logboek

Een club of museum dat gestopt lijkt te zijn, moet niet uit het Level 1-bestand verwijderd worden. Het blijft in het bestand staan, met een `logbook`: een lijst korte regels met wat er gevonden is, door wie en wanneer.
Wie later naar de club kijkt, begint met deze verzameling aantekeningen.

Hier is een (denkbeeldig) voorbeeld:

``` json
"optional": {
    "website": "https://www.new-site.example.org",
    "badWebsites": [ "https://www.old-site.example.org" ],
    "logbook": [
        { "date": "2026-09-12", "author": "generator", "text": "Website went down: timed out on three attempts in a row." },
        { "date": "2026-10-29", "author": "afdeling contact", "text": "Informed us that the club has disbanded.", "status": "inactive" }
    ]
}
```

- Voeg een nieuwe regel **onderaan** de lijst toe. Alleen de volgorde van de lijst telt, niet de datums. Pas eerdere regels niet aan en verwijder ze niet: schrijf liever een nieuwe regel, ook als je jezelf wilt verbeteren.
- Elke regel heeft nodig:
   - `date`: de dag waarop je de regel schrijft, als `JJJJ-MM-DD`.
   - `author`: je rol, bijvoorbeeld `list maintainer`, `club` of `afdeling contact` (deze rollen blijven in het Engels), of als dat gepast is je naam. Bedenk wel dat het bestand openbaar is.
   - `text`: in het Engels, wat je gevonden hebt en hoe zeker je ervan bent. Laat nieuws schrijf je bijvoorbeeld als "Learned today that the club stopped in 2025".
- Om de club te verbergen, voeg je een `"status"` toe aan de regel die uitlegt waarom:
   - `"inactive"` als een bron bevestigt dat de club gestopt is, zoals de club zelf, de contactpersoon van de afdeling of een handelsregister.
   - `"possiblyInactive"` als de club gestopt lijkt, maar niemand dat nog bevestigd heeft.

   Om de club weer te tonen, voeg je later een regel toe met `"status": "active"`. De laatste regel met een `"status"` beslist. Voor een museum gelden dezelfde waarden.
- `"rejected"` is voor een organisatie buiten scope, zoals een kunstkring. Die blijft in het bestand staan zodat niemand hem opnieuw voorstelt, en is verborgen tenzij de "Buiten scope" schakelaar (onder Instellingen) dit afdwingt.
- Een club die zijn activiteiten tijdelijk stillegt (zo'n voorbeeld zijn we tegengekomen), is niet inactief. Geef zo'n club liever een gedateerde `remark`, en laat hem zichtbaar.
- `badWebsites` bevat oude webadressen die niet meer als website van de club gebruikt mogen worden, bijvoorbeeld een adres dat een spammer heeft overgenomen. Zet de huidige, geldige website van de club, indien die bekend is, in `website`.

## Hoe zit het met `level1URLIncludes`?

Dit hoofdstuk is vooral relevant voor bestanden met "onhandig" veel clubs: 
het biedt de mogelijk om grote Level 1 bestanden op te knippen in kleinere bestanden.
Het geheel wordt ondanks het opknippen nog steeds als geheel gezien door de app
omdat de bestanden naar elkaar kunnen doorverwijzen (zeg maar via "links").

Dus, bij twijfel, sla gerust dit hoofdstukje over "include" bestanden over.

### Hoe zit het precies?

In het vorige hoofdstuk is beschreven hoe men bijvoorbeeld een nieuwe bestand genaamd
`naam.level1.json` kan aan te maken. Maar er zijn 2 open vragen:

Q: Hoe weet de app eigenlijk dat het bestand `naam.level1.json` geladen moet worden?.

A: De app kan dit ontdekken als er een _ander_ bestand is met een verwijzing naar het `naam.level1.json` bestand.

Q: Kan het bestand `naam.level1.json` zelf ook verwijzingen bevatten naar andere Level 1 bestanden?

A: Ja. Deze andere bestanden kunnen beschouwd worden als integraal deel ("include") van `naam.level1.json`.

Beide aspecten maken gebruik van één en hetzelfde mechanisme: ieder Level 1 bestand 
kan via `level1URLIncludes` opgeven dat er extra onderliggende Level 1 bestanden geladen moeten worden.
Alleen het allereerste (hoogste, `root.level1.json`) bestand wordt gevonden via een vaste naam en locatie (URL).
We gaan hier nu iets dieper op in: 

### Opknippen van Level 1 bestanden

Hier is een voorbeeld van een bestand dat `clubsNL.level1.json` heet.
Het beslaat direct of indirect de clubs in Nederland:

``` json
{
    "level1Header": {
        "level1URL": "https://raw.githubusercontent.com/vdhamer/Photo-Club-Hub/refs/heads/main/JSON/clubsNL.level1.json",
        "level1URLIncludes": [
            "https://raw.githubusercontent.com/vdhamer/Photo-Club-Hub/refs/heads/main/JSON/clubsNL03.level1.json",
            "https://raw.githubusercontent.com/vdhamer/Photo-Club-Hub/refs/heads/main/JSON/clubsNL16.level1.json"
        ],
        "maintainerEmail": "vdhamer@msn.com"
    }
}
```

In dit geval bevat het geen losse clubs,
maar bevat alleen verwijzingen naar 2 onderliggende bestanden: `clubsNL03.level1.json` en `clubsNL16.level1.json`.
Het kan uitgebreid worden met meer verwijzingen.
Bij het inlezen van `clubsNL.level1.json` zullen de apps kijken of er clubs direct in het bestand staan
(in dit geval niet) en bovendien de beide genoemde lagere Level 1 bestanden inlezen.

Voor de gebruikers van de app is er geen verschil tussen een `clubsNL.level1.json` bestand met 80 clubs
en een `clubsNL.level1.json` bestand met 2 verwijzingen naar bestanden die samen die 80 clubs bevatten.

Het voordeel van opsplitsen is vooral organisatorisch:
door het opknippen van een lange lijst met clubs in kortere deellijsten
kan je duidelijk afspreken (en via `maintainerEmail` zien) wie welk deelbestand onderhoudt.

### Vinden van alle Level 1 bestanden

In bovenstaand voorbeeld wordt `clubsNL03.level1.json` gevonden via een verwijzing vanuit `clubsNL.level1.json` (clubs in Nederland).
Op een soortgelijke manier zou `clubsNL.level1.json` gevonden kunnen worden vanuit een bestand dat `clubs.level1.json` heet (clubs in alle landen), maar zo'n bestand bestaat nog niet.
Nu wordt `clubsNL.level1.json` direct gevonden vanuit een bestand dat `root_.level1.json` heet.
Dat bestand is het enige level1.json dat de software vindt via een vaste naam en locatie.
Alle andere level1.json bestanden worden via verwijzingen gevonden.

### Samenvatting Include mechanisme

De apps lezen vanuit een vaste naam zoals `root.level1.json` via verwijzingen alle relevante Level 1 bestanden in.
In deze boomstructuur van bestanden vindt men naast een tak (`clubsNL.level1.json`) met Nederlandse clubs
ook de tak (`museums.level1.json`) met internationale fotomusea. Dat ziet er momenteel zo uit:

``` json
{
    "level1Header": {
        "level1URL": "https://raw.githubusercontent.com/vdhamer/Photo-Club-Hub/refs/heads/main/JSON/root_.level1.json",
        "level1URLIncludes": [
            "https://raw.githubusercontent.com/vdhamer/Photo-Club-Hub/refs/heads/main/JSON/clubsBE.level1.json",
            "https://raw.githubusercontent.com/vdhamer/Photo-Club-Hub/refs/heads/main/JSON/clubsNL.level1.json",
            "https://raw.githubusercontent.com/vdhamer/Photo-Club-Hub/refs/heads/main/JSON/museums.level1.json",
            "https://raw.githubusercontent.com/vdhamer/Photo-Club-Hub/refs/heads/main/JSON/templates.level1.json"
        ],
        "maintainerEmail": "vdhamer@msn.com"
    }
}
```

Hierbij verwijst `clubsNL.level1.json` op zijn beurt door naar de regionale afdelingen van de Nederlandse Fotobond.
De afdelingen bevatten de lijsten met `clubs` per afdeling.

Opgelet: deze boomstructuur dient vooral om de invoergegevens beheersbaar te houden. 
Momenteel wordt de boomstructuur tijdens het inlezen niet bewaard of aan de gebruiker getoond.

Er zijn overigens tijdelijk twee versies van het start bestand:
`root_.level1.json` (voor nieuwe versies van de software) en `root.level1.json` voor oude versies van de software.

## Bonusinformatie

### Het `Level1.json` formaat
<details><summary>Details (klik om uit te klappen)</summary></p>

- [JSON](https://en.wikipedia.org/wiki/JSON) is zeer bekende standaard in de IT wereld.
[Hier](https://codebeautify.org/json-cheat-sheet) is een korte uitleg van JSON.
Voor ons doel is het waarschijnlijk voldoende om nauwgezet de beschikbare voorbeeldbestanden te volgen:
[TemplateMax.level1.json](https://github.com/vdhamer/Photo-Club-Hub/blob/main/JSON/TemplateMax.level1.json) en
[TemplateMin.level1.json](https://github.com/vdhamer/Photo-Club-Hub/blob/main/JSON/TemplateMin.level1.json).

- Alle informatie tussen de haakjes in het `optional: { }` gedeelte van het bestand mag weggelaten worden.
Dat is geen JSON-conventie, maar een keus binnen deze app. 
Het zijn dus velden die men later kan toevoegen, bijvoorbeeld zodra de vereiste gegevens inmiddels verzameld zijn.
</details></p>


### Invoervelden over clubs
<details><summary>Details (klik om uit te klappen)</summary></p>

- Een gedetailleerde Engelstalige omschrijving van alle ondersteunde velden in een 'level1.json' bestand is te vinden in het [README.md](https://github.com/vdhamer/Photo-Club-Hub/blob/main/.github/README.md#level-1-adding-clubs) bestand.
Het is vaak praktisch om een bestaand Level 1 zoals [dit echte](https://github.com/vdhamer/Photo-Club-Hub/blob/main/JSON/clubsNL16.level1.json)
of [dit schematische](https://github.com/vdhamer/Photo-Club-Hub/blob/main/JSON/TemplateMax.level1.json) voorbeeld uit te gaan.

- Alle velden die onder `clubs:` een individuele fotoclub omschrijven in een Level 1 bestand, komen terug in de `club:` gedeelte bovenaan een Level 2 bestand. De velden worden in [die documentatie](https://github.com/vdhamer/Photo-Club-Hub/blob/main/Photo%20Club%20Hub/Documentation/Level2_aanmaken_NL.md) wat uitvoeriger beschreven.

- Wat betreft de belangrijkste velden over Clubs:
   - `level1Header` omschrijft het bestand zelf.
      - `level1URL` is het webadres van de meesterversie van dit document (vermoedelijk op GitHub).
      - `level1URLIncludes` kan een lijst van in te lezen [ondergeschikte](https://github.com/vdhamer/Photo-Club-Hub/blob/main/Photo%20Club%20Hub/Documentation/Level1_aanmaken_NL.md#hoe-zit-het-met-level1urlincludes) Level 1 bestanden bevatten.
      - `maintainerEmail` is de contactpersoon voor problemen met dit bestand.
   - `clubs` bevat een lijst met fotoclubs. Deze wordt samengevoegd met eventuele clubs gevonden via `level1URLIncludes`. De individuele leden binnen een afdeling worden als extra club behandeld door de app (met `fotobondNumber` 1600 voor b.v. afdeling 16).
      - `idPlus` is de identificatie van een club. `town` en `fullName` moeten samen uniek zijn. `nickName` moet ook uniek zijn en liefst voor Nederland een formaat zoals "fcMijnClub" (Fotoclub) of "fgMijnClub" (Fotogroep) hebben; stap 3 noemt alle voorvoegsels.
      - `coordinates` zijn lengtegraad en breedtegraad van waar de club bijeenkomt of exposeert (formaat: 51.53557 resp 5.62722 maar minder precisie mag ook - meer heeft geen zin).
      - `optional`
         - `website` bevat het adres van een bestaande website van de club.
         - `wikipedia` bevat een webadres in Wikipedia, maar zal bij clubs (itt musea) vrijwel nooit voorkomen.
         - `level2URL` bevat het webadres van het level2.json bestand met ledenlijst informatie voor deze club.
         - `remark` bevat een enkele zin (in Nederlands en Engels) met iets belangrijks of onderscheidends over de club. Liever niets dat voor vele clubs zou gelden: dat leest men zelf maar via de website.
         - `maintainerEmail` van de Level 2 bestand. Omdat dezelfde gegevens ook in het Level 2 bestand van de club staan, is invullen hier niet belangrijk.
         - `nlSpecific` bevat informatie die alleen betekenis heeft voor Nederlandse clubs
            - `fotobondNumber` is het Fotobondnummer (b.v. 1641) van een club die aangesloten is bij de Fotobond. Bij Nederlandse clubs die niet (meer) aangesloten zijn bij de Fotobond dient men de `fotobondNumber` regel weg te laten. De app kan hierdoor weten of een club momenteel lid is van de Fotobond. 
         - `luSpecific` bevat informatie die alleen betekenis heeft voor clubs in Luxemburg
            - `flpaMember` is `true` voor een club die aangesloten is bij de FLPA (Fédération Luxembourgeoise de la Photographie Artistique). De FLPA kent geen clubnummers, dus dit is een ja/nee-veld. Bij een club die niet aangesloten is, laat men de regel weg. De apps gebruikt dit veld nog niet. Het wordt wel (via rechtstreeks inlezen van de JSON bestanden) gebruikt voor de Review pagina voor Luxembourg.
         - `badWebsites` en `logbook` leggen adressen vast die niet gebruikt mogen worden voor het veld `website`. Voorbeeld: een club die mogelijk gestopt is. Zie [het logboek](#als-een-club-mogelijk-gestopt-is-het-logboek).
         - `isTemplate` markeert de denkbeeldige voorbeeldclubs en -musea in de Template-bestanden. De apps verbergen die, tenzij een instelling erom vraagt. Het veld werkt alleen in bestanden waarvan de naam met Template begint. Elders, zoals in een kopie van een Template-bestand, wordt het genegeerd.
   - `museums` bevat een lijst met musea met een opmerkelijke fotografie collectie.
Voor Nederland worden fotoclubs en fotomusea in gescheiden bestanden opgeslagen,
en zal men dus geen musea aantreffen in bestanden over Nederlandse fotoclubs.
Musea worden verder uitgelegd in het [README_NL.md](https://github.com/vdhamer/Photo-Club-Hub/blob/main/.github/README_NL.md) document. 

</details></p>

### Meer over JSON Editor Online
<details><summary>Details (klik om uit te klappen)</summary></p>

- Bovenaan het scherm staat iets over "inloggen" en "prijzen".
  Men kan dat voor ons doel negeren: de gratis versie is meer dan genoeg.
  De site doet vrijwel alles zonder je te registreren. Dat scheelt weer het onthouden van een extra wachtwoord.

- De site toont een linker en een rechter paneel. Die twee panelen kunnen verschillende bestanden (b.v. een voorbeeldbestand en een nieuw bestand) bevatten. Er zijn knopjes om de inhoud van het ene paneel naar het andere te kopiëren. Dat kan je gebruiken om dezelfde JSON inhoud op 2 verschillende manieren tegelijk te bekijken. Of om een kopie te maken en die kopie te gebruiken om de wijzingen in aan te brengen.

- In JSON wordt de __volgorde__ van de elementen binnen een `[ ]` paar (=lijst) of een `{ }` paar (=samenstelling) genegeerd. Bij het vergelijken van 2 versies van een bestand in [JSON Editor Online](https://jsoneditoronline.org) zal dus een verschil in volgorde __niet__ als verschil in inhoud opgevat worden.

- Het is riskant om blindelings JSON Editor Online gedetecteerde fouten te laten herstellen ("Autorepair"). Dit verhelpt vaak de foutmelding, maar vaak niet op de correcte manier. Op termijn gaan we dit oplossen (via JSON Schema).

- Gebruikers van de Apple Safari browser (macOS, iPad) die de beschikbare horizontale schermruimte krap vinden kunnen de reclame aan de rechterrand verwijderen.
Dit gaat via de Safari [Hide distracting items](https://support.apple.com/nl-nl/guide/safari/ibrwb68cc4bf/mac) functie. Gebruikers van een groot scherm zullen hier minder behoefte aan hebben. Maar laptops hebben bijvoorbeeld kleinere schermen.
</details></p>

### Kan het eenvoudiger?
<details><summary>Details (klik om uit te klappen)</summary></p>

Dit is een belangrijk punt: wij willen de drempel voor een club om mee te doen zo laag mogelijk krijgen.
Maar er zijn 3 complicaties in dit specifieke geval.

Ten eerste hebben we momenteel niet de mankracht. De belastingdienst lukt het wel om gewone burgen gegevens
in te laten vullen die vervolgens automatisch verwerkt worden ("makkelijker kunnen wij het niet maken").
Er werkt een heel team bij de belastingdienst aan hun Web app.

Ten tweede, zijn wij huiverig voor oplossingen die een extra wachtwoord vereisen. 
Een mens heeft al zoveel wachtwoorden nodig, inloggen betekent extra stappen, en die stappen leiden vaak tot problemen.
Bijvoorbeeld omdat het wachtwoord zoekgeraakt is, of omdat het wachtwoord gewijzigd moeten worden, of gedeeld moeten worden door 2 mensen. 
Dus ook daar willen we hergebruik maken van bestaande technologie die clubs al vaak gebruiken (b.v. Wordpress website).

Ten derde willen wij voorkomen dat er kosten gemaakt worden. Kosten geven organisatorisch gedoe ("kan het niet goedkoper").

Toekomstige versimpelingen sluiten we zeker niet uit. Maar dit vereist wel slimme ideeën, en de deskundigheid en energie om ze uit te voeren.
</details></p>
