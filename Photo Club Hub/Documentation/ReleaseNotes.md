### 3.0.6 (GitHub commit ???????, build 4673) ??-??-2026

This build is meant for the App Store. It includes everything listed under builds 4672 and 4671 below, which went to TestFlight only.

<details>
<summary><b>STRUCTURAL</b>: to be built with Data 3.12.0</summary>

* Keeps build 4671's reset key, `dataResetPending306b4671`: the data reloads once when updating from 3.0.5, and not again when updating from build 4671 or 4672.

</details>

---------------------------------------------------------------------------

### 3.0.6 (GitHub commit f4f208df, build 4672) 23-12-2026 - prerelease version only

This build went to TestFlight only, before the holidays, so that testers get the changes below early. It also includes all changes listed under build 4671 below.

USER-FACING CHANGES

- **31 clubs in Luxembourg.** Luxembourg appears for the first time, with the 27 photo clubs of its national federation, the FLPA, and four more. 23 of them have a website, and most have a short description in English and Dutch. ([Data#135](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/135))

- **27 more clubs in the Netherlands and Belgium.** A search of Facebook found 17 more Dutch clubs, none of them a member of the Fotobond, and 10 more in Flanders. Five more stay hidden unless you ask for them in the Organizations section of the Settings tab: 4 clubs that may have stopped ("Show inactive organizations") and one group that was left out because it is not a photo club ("Show out-of-scope organizations"). ([Data#134](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/134))

- **6 more clubs that use the Fotoclubsite.nl website builder.** Five are in the Netherlands and one is in Flanders. None of them is a member of the Fotobond. ([Data#138](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/138))

- **The opening screen on the foldable iPhone Duo.** The photo square on the opening screen is now in the middle of the screen, whether the iPhone Duo is folded or open. The blue Next button sits in the bar along the side, where the tabs keep their buttons. ([#848](https://github.com/vdhamer/Photo-Club-Hub/issues/848))

- **Opening the iPhone Duo automatically causes the app to leave the opening screen.** The iPhone Duo opens like a book, and the opening screen is the app's cover: opening the device, even halfway, now takes you to the tabs, just like the Next button. Folding it brings the opening screen back, and opening it again returns you to where you were. While the Duo stays folded, the Next button and a tap on the background work as before. ([#920](https://github.com/vdhamer/Photo-Club-Hub/issues/920))

- **The Next button on the opening screen is a standard button.** It is now the same kind of button the app uses in its other bars, so iOS gives it its usual size on every iPhone and iPad, a little smaller than before. It stays blue, at the bottom right, or on the iPhone Duo in the bar along the side. ([#925](https://github.com/vdhamer/Photo-Club-Hub/issues/925))

- **A flick stops neatly at a card.** On the Maps and People tabs, a flick now moves a few cards at most and stops with a card at the top of the screen, on an iPhone, an iPad and the iPhone Duo, folded or open. Before, a flick on an iPad or the open Duo could run on past many cards and stop halfway down one, and on an iPhone a hard flick did the same. To make each card fit, a map on the Maps tab is less tall on a short screen, such as the folded Duo, and the title of the Maps tab shows only at the top of the list. On an iPhone held sideways a card is still too tall to fit, so there scrolling stays as it was, as it does on iOS 17. ([#921](https://github.com/vdhamer/Photo-Club-Hub/issues/921))

- **The open iPhone Duo gets the iPad layout.** Opened up, the iPhone Duo has a screen almost as roomy as a small iPad, and the app now uses it that way: larger names of clubs and museums on the Maps tab and of photographers on the Clubs tab, and the iPad look on the opening screen. The Readme keeps its iPhone layout there, because it opens as a sheet that iOS treats like one on an iPhone. The same goes for an iPad app window that is large in both directions. A narrow window on an iPad, for example beside another app, now gets the iPhone sizes, which fit it better. Folded, the Duo looks like any other iPhone, as before. ([#863](https://github.com/vdhamer/Photo-Club-Hub/issues/863))

- **The Clubs tab counts its members.** Under its title, the Clubs tab now says how many members and clubs it lists, as in "172 members in 11 clubs with a member list". Only clubs that share their member list have members in the app, which is why there are fewer clubs here than on the Maps tab. A member of multiple clubs counts multiple times, once under each club. Once you scroll down and the title shrinks, the shorter "172 members in 11 clubs" is shown. ([#929](https://github.com/vdhamer/Photo-Club-Hub/issues/929))

- **The Maps tab is always called "Maps".** With museums hidden in the Settings tab, the Maps tab used to be titled "Clubs", the same as the Clubs tab next to it. It now keeps the name of its tab button, and the count under the title says whether it lists clubs, museums or both, as in "720 clubs". ([#929](https://github.com/vdhamer/Photo-Club-Hub/issues/929))

- **On an iPad, the Next button is in the middle.** On the opening screen of an iPad, the blue Next button now sits at the bottom in the middle, away from the small handle in the corner that resizes the app's window. On an iPhone it stays at the bottom right, and on the iPhone Duo in the bar along the side. In a narrow iPad window, for example beside another app, it stays at the bottom right too. ([#928](https://github.com/vdhamer/Photo-Club-Hub/issues/928))

USER-FACING BUG FIXES

- M**inor: the Return key works on the opening screen again.** With a keyboard connected, for example to an iPad, Return now moves on from the opening screen to the tabs, just like Space and Esc. ([#848](https://github.com/vdhamer/Photo-Club-Hub/issues/848)). This has no real impact for regular users, because generally there is no hardware keyboard attached to the device. It could happen though (iPad cover with keyboard).

- **Zooming in on the opening screen lands where you tapped.** After zooming out of the opening picture, a tap zoomed in on the spot you had tapped the time before, instead of the spot you just tapped. It now zooms in on the right spot. ([#924](https://github.com/vdhamer/Photo-Club-Hub/issues/924))

- **A search shows its results from the top.** On the Maps and People tabs, typing a search while scrolled down the list could jump to the end, showing the gray notes at the bottom with the last result cut off, or on People no result at all. On Clubs, a search could leave the first matches out of sight above the screen. The list now scrolls to the first result. Clearing the search takes you back to where you were on Maps and People, and on Clubs it reverts to the spot you were looking at in view, among its club's other members. ([#926](https://github.com/vdhamer/Photo-Club-Hub/issues/926))

- **The Maps and People lists no longer stop on the statistics line.** Near the top of the list, a scroll could come to rest with the line "210 photographers" at the top of the screen instead of a card, with the search field gone but the large title still there. The statistics now sit under the tab's title, so a scroll near the top ends at the very top of the list or on a card. While you search, they also show just above the results, because the search field takes the title's place. On iOS 17 and 18 the statistics stay where they were, above the list. ([#929](https://github.com/vdhamer/Photo-Club-Hub/issues/929))

- **The Readme calls the tabs "tabs".** Its paragraph on searching and two picture captions spoke of the Maps, Clubs, People and Settings "screens". They now say "tab", in English and in Dutch. A minor detail.

<details>
<summary><b>DATA</b>: 64 clubs added: 31 in Luxembourg, 22 in the Netherlands, 11 in Belgium</summary>

| Region | Clubs in build 4671 | Clubs in build 4672 | of which Fotobond |
|---|--:|--:|--:|
| Netherlands | 446 | 468 | 209 |
| Belgium | 210 | 221 | N/A |
| Luxembourg | 0 | 31 | N/A |

* `clubsLU.level1.json` (new), `root_.level1.json`
A new Level 1 file for the clubs of Luxembourg, one file without regions, included from `root_.level1.json` between the Belgian and the Dutch clubs, and bundled through the Data package's `Package.swift`. 27 come from the club list of the Fédération Luxembourgeoise de la Photographie Artistique (flpa.lu). Four more were found through event listings, the company register and communes' lists of associations: Camera on t'Our (Clervaux), Photo-Frënn Réimech (Remich), Mandiac Photoclub (Manternach) and the Luxembourg Streetphoto Collective. 27 have a `maintainerEmail`, the address the FLPA or the club's own site gives for the club. The file also holds seven records with a status, which the app doesn't show: one club that probably stopped, three dissolved associations and three groups that aren't clubs. Adding clubs needs no data reset.

* `clubsNL01` to `clubsNL17` and the Flemish `clubsBE-` files
30 clubs and 2 status records from a search of Facebook pages and groups: 19 clubs in the Netherlands and 11 in Flanders, all with a website, 23 with a description in English and Dutch. Three of the 30 may have stopped: Fotoclub Wierden, Fotovrienden Vision (Brunssum) and Fotovrienden Gent. The status records are Fotokring Lyndacker (Heist-op-den-Berg), which may have stopped, and Foto Collectief Heusden, an umbrella of the Heusden clubs rather than a club. The counts in the table are clubs shown with the default settings.

* `clubsNL01`, `clubsNL06`, `clubsNL14`, `clubsNL15`, `clubsNL17` and `clubsBE-WestVlaanderen`
6 clubs from the club list of the website builder Fotoclubsite.nl (fotoclubsite.nl/Platform/Clubs): Fotoclub De Marner Kiek (Warfhuizen), Fotoclub Winssen, FC West Zeeuws-Vlaanderen (Waterlandkerkje), Fotoclub Klikkus (Tilburg), Fotoclub Vossenvuur (Brunssum) and Fotoclub Fotoflare (Zwevezele). All have a website, and five have a description in English and Dutch. FC West Zeeuws-Vlaanderen doesn't say where it meets, so its pin is at the village church where it exhibits every year. The other 40 entries on that list were already in the data, or are test sites, empty placeholders, businesses or not photo clubs.

</details>

<details>
<summary><b>STRUCTURAL</b>: built with Data 3.11.3</summary>

* Built using v3.11.3 of the Photo Club Hub Data package, as build 4671, so it keeps that build's reset key, `dataResetPending306b4671`: the data reloads once when updating from 3.0.5, and not again when updating from build 4671. The copies of the data files bundled with the package are still those of 10 Dec 2026, so this build gets the clubs added since then online only.

- Tested with Xcode 27.3 (27C47) and iOS 27.3.1 (24C101), and macOS 27.3.1 (26C91)

- Tested on the iPhone Duo in split view and across the fold. The stacked video layout could not be run in the simulator and moves to [#933](https://github.com/vdhamer/Photo-Club-Hub/issues/933). ([#923](https://github.com/vdhamer/Photo-Club-Hub/issues/923))

- Removed example.com based Level2URL addresses from all JSON files.

- `ScrollTargetBehavior.cardAligned` (new file `ScrollTargetBehavior+CardAligned.swift`) is the snapping shared by the Maps and People tabs. On Maps, each map's height follows the list's full height, and a `TracksListTop` modifier empties the title away from the top of the list. It shows the title within 10 points of the top and hides it beyond 250: with a single threshold, the bar resizing as the title came and went moved the list back across it, and the app froze in a layout loop. ([#921](https://github.com/vdhamer/Photo-Club-Hub/issues/921))

- The opening screen's photo square is a `ConcentricRectangle` whose `minimum` is the old corner radius, so it looks the same as before. The square sits too far from the display's corners for a concentric radius to be anything but 0, on an iPhone, an iPad and the iPhone Duo, folded or open. ([#922](https://github.com/vdhamer/Photo-Club-Hub/issues/922))

- Layout sizes follow the size classes instead of `UIDevice.isIPad`: the 14 checks that pick an iPad or an iPhone size (Readme image heights and chapter-title boxes, the title fonts on Maps and Clubs, the opening screen's corner radius and copyright padding) read `bothSizeClassesRegular`, a new computed `EnvironmentValues` property in `EnvironmentValues+BothSizeClassesRegular.swift`. It needs both axes `.regular`, because an iPhone held upright is vertically `.regular` too. `UIDevice.isIPad` remains for the three checks about the hardware: GPS, haptics versus a sound, and the "iPhone/iPad Settings" label. To stay within SwiftLint's `type_body_length`, §3.07 to §3.13 of the Readme's "Features and Tips" chapter moved to a new `ReadmeSectionOnFeaturesAndTips2.swift`. ([#863](https://github.com/vdhamer/Photo-Club-Hub/issues/863))

- The opening screen's Next button, a `.bottomBar` `ToolbarItem`, gets a second flexible `ToolbarSpacer` after it when `bothSizeClassesRegular` is true, which centers it. The `.status` placement also centers it, but on the open iPhone Duo it removes the side bar and shrinks the photo square. The Duo's side bar ignores the spacers. ([#928](https://github.com/vdhamer/Photo-Club-Hub/issues/928))

- The toolbar's search button on Maps, Clubs and People has a title, "Search" ("Zoeken"), as Apple recommends for every toolbar item. The toolbar still shows only the magnifying glass. VoiceOver reads the title, and iOS would show it if the button ever moved into an overflow menu. ([#918](https://github.com/vdhamer/Photo-Club-Hub/issues/918))

</details>

---------------------------------------------------------------------------

### 3.0.6 (GitHub commit 54caad5c, build 4671) 13-12-2026 - prerelease version only

USER-FACING CHANGES

- **40 more Dutch clubs.** A search for clubs not yet listed found 40 more in the Netherlands, none of them a member of the Fotobond. 32 of them appear on the Maps tab, most of them in the Fotobond regions Kennemerland (8), Amsterdam (6) and Noord-Holland Noord (5). The other 8 stay hidden unless you ask for them in the Organizations section of the Settings tab: 2 that may have stopped ("Show inactive organizations"), and 6 groups that were checked and left out because they are not photo clubs, such as an open darkroom and a social-work program ("Show out-of-scope organizations"). ([Project#30](https://github.com/vdhamer/Photo-Club-Hub-Project/issues/30))

- **Shorter club descriptions.** The description shown below a club or museum on the Maps tab now always fits on its two lines: 361 descriptions that ran over were shortened, in English and in Dutch.

- **Sample clubs and museums are hidden.** A few clubs and museums in the app are imaginary: they exist as examples for the people who edit the club data files. They no longer appear on the Maps, Clubs and People tabs, and the club count in the Readme no longer includes them. To see them anyway, turn on "Show template organizations" in the Organizations section of the Settings tab; the line below it says what they are for. Since 3.0.3 they were shown like any other club, so that a maintainer could compare a data file with what the app shows; the new toggle keeps that possible. ([#900](https://github.com/vdhamer/Photo-Club-Hub/issues/900), [Data#111](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/111))

- **Four toggles decide which clubs and museums you see.** The Organizations section of the Settings tab now starts with "Show standard organizations", on by default, followed by "Show inactive organizations", "Show template organizations" and "Show out-of-scope organizations". Each toggle adds its own group: with only "Show inactive organizations" on, the maps show just the clubs and museums that stopped or may have stopped. "Show out-of-scope organizations" brings back groups that were checked and left out because they are not photo clubs, such as an art circle; the line below it says they are meant for the people who maintain the data. On the maps they appear as muted pins with a cross instead of a camera. All four toggles apply to the Clubs tab as well. The People tab follows all of them except "Show inactive organizations": a photographer's card already lists former memberships, so a membership of a club that stopped still shows there. With all four off, the Maps and Clubs tabs stay empty and say why; so does the People tab with standard, template and out-of-scope all off, and a warning below the toggles says so too. While only clubs or only museums are shown, the toggles say "clubs" or "museums" instead of "organizations". ([#900](https://github.com/vdhamer/Photo-Club-Hub/issues/900), [#914](https://github.com/vdhamer/Photo-Club-Hub/issues/914), [#915](https://github.com/vdhamer/Photo-Club-Hub/issues/915))

- **Expertise counts match the People tab.** The list of expertises at the bottom of the People tab now counts only the photographers the tab shows, so the counts follow the same toggles. It lists only the expertises those photographers have, and the totals below the list count only those. ([#912](https://github.com/vdhamer/Photo-Club-Hub/issues/912))

- **A one-time reload after updating.** The first time you open the app after updating, it takes a little longer: it reloads all its data once. Four Dutch clubs now spell out "AFV" in their name as "Algemene Foto Vereniging": De Pollen (Warffum), Objectief (Hoofddorp), Blerick and het Motief (Landgraaf). Without the reload, each of them would appear twice.

USER-FACING BUG FIXES

- **The app keeps responding while data is loading.** If you unlocked a map, or searched on the Maps tab, while the data was still loading, the app could stop responding for a minute or longer. ([#906](https://github.com/vdhamer/Photo-Club-Hub/issues/906), [#901](https://github.com/vdhamer/Photo-Club-Hub/issues/901))

<details>
<summary><b>STRUCTURAL</b>: built with Data 3.11.3</summary>

**Built and tested**

* Built using v3.11.3 of the Photo Club Hub Data package ([release notes](https://github.com/vdhamer/Photo-Club-Hub-Data/releases/tag/v3.11.3)). It also carries bundled copies of the data files as they were on 10 Dec 2026, with 40 more Dutch clubs and every remark limited to max 120 characters.
  * **3.11.3** carries this build's one-time reset key, `dataResetPending306b4671`, needed because four clubs were renamed; otherwise it is identical to 3.11.2.
  * **3.11.2** reuses one shared `NLTokenizer` for performance reasons. This fix replaces creating one each time a name is checked for its town, which took 44% of the main thread during a reload with text in the Maps search field ([Data#130](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/130)), part of [#901](https://github.com/vdhamer/Photo-Club-Hub/issues/901). Its Core Data model `3_11_2` is identical to `3_11_1`.
  * **3.11.1** stops nearly every organization being saved again when unchanged data is reloaded: each such save made an unlocked map redo all its markers ([Data#123](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/123)), part of [#906](https://github.com/vdhamer/Photo-Club-Hub/issues/906). An empty `maintainerEmail` now leaves a stored address alone. Its Core Data model `3_11_1` is identical to `3_11_0`.
  * **3.11.0** adds an `isTemplate` flag, read from Level 1, for the imaginary template organizations, and `OrganizationTrait` with predicates that select organizations by trait ([Data#111](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/111)), which [#900](https://github.com/vdhamer/Photo-Club-Hub/issues/900) builds on. `Organization.count(context:organizationTypeE:including:)` replaces `count(context:organizationTypeE:)`; the README passes it `[.standard]`, so its club count covers the regular clubs whatever the Settings switches show. It adds `PhotographerExpertise.inScopeFetchRequest(expertiseID:)`, moved in from the HTML app ([Data#124](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/124)), and checks whether a name contains the word at all before creating an `NLTokenizer` ([Data#113](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/113)), part of [#901](https://github.com/vdhamer/Photo-Club-Hub/issues/901). Its Core Data model `3_11_0` adds the `isTemplate` column.

- Tested with Xcode 27.3 RC1 (27C47) and iOS 27.3 RC (24C64)

</details>

---------------------------------------------------------------------------

### 3.0.5 (GitHub commit 6094ec6f, build 4670) 30-11-2026

IN SHORT

- **479 more clubs**, 624 in all: every club on the Fotobond's roster, many independent clubs, and the first 210 in Belgium.
- **Search by town in your own language**, such as "Keulen" (NL) for Köln.
- **The location button no longer spins forever** when the app doesn't have your permission to access it.
- **A one-time reload** the first time you open the app after updating.
- **Clubs that may have stopped are hidden**, unless you ask for them in the Settings tab.
- **A request to update the app** when the club data needs a newer version.

USER-FACING CHANGES

- **479 extra clubs, now also in Belgium.** The Maps tab lists 624 clubs, up from 145. Every club on the Fotobond's list of member clubs is now included, together with many independent clubs all over the Netherlands. Groningen, Kennemerland, Zeeland and Brabant West, which had no clubs yet, now have between 11 and 49 each. Belgium appears for the first time, with 210 clubs: 77 in the province of Antwerp, 124 in the other four Flemish provinces and 9 in Brussels. The new clubs appear on the Clubs tab once a club shares its member list. ([Data#89](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/89), [Data#90](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/90), [Data#95](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/95), [Data#105](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/105), [Data#110](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/110), [Data#120](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/120))

- **Find a club or museum by its town in your own language.** The search on the Maps tab now also matches the town spelled exactly as the app shows it. In Dutch, "Keulen" finds Museum Ludwig in Köln, and in English "Cologne" will work. Searching by the local name (\_endonym\_), such as "Köln", still works. The town is Apple's name for the place on the map, so it is sometimes a neighboring village or a city district. The section headers on the Clubs tab can show the town the same way, but omit it when the club's name already contains the town name. So does the line below each member's name on the Clubs tab, and the caption below each picture on the People tab. Searching on the Maps, Clubs and People tabs now also finds a name typed with the curly apostrophe of the iPhone keyboard, as in ’s-Hertogenbosch. ([#890](https://github.com/vdhamer/Photo-Club-Hub/issues/890), [Data#88](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/88), [Data#99](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/99), [Data#100](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/100))

- **A one-time reload after updating.** The first time you open the app after updating, it takes a little longer: it reloads all its data once. Names and towns are now stored with plain apostrophes and hyphens, so that what you type in a search field finds them. Without the reload, the few clubs and museums whose name held a curly apostrophe or a special dash would appear twice. The reload also removes the old Fotobond number of Foto Expressie Groep Gemert, which left the Fotobond. And it removes the old entry of Fotowerkgroep Kiek Nauw in Helmond, whose name no longer ends in "(IVN)" and which would otherwise appear twice. ([Data#100](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/100), [#896](https://github.com/vdhamer/Photo-Club-Hub/issues/896))

- **Clubs that may have stopped are hidden.** Clubs and museums that have stopped, or show clear signs of having stopped, no longer appear on the Maps tab or the Clubs tab, so you won't try to inadvertently contact a club that no longer meets. On the Maps tab they lose their card and their pin, and they are no longer counted or found by search. To force them to show up anyway, turn on "Show inactive organizations" in the Organizations section of the Settings tab. As the line below it says, it also applies to the Clubs tab. They then come back as pale pins with a dotted outline, and their card on the Maps tab and their header on the Clubs tab say "No longer active" or "May no longer be active". On iOS 26 and later, such a header is shown in grey instead of orange. ([#891](https://github.com/vdhamer/Photo-Club-Hub/issues/891), [#892](https://github.com/vdhamer/Photo-Club-Hub/issues/892))

- **Hints point to the Settings tab.** When the Maps or Clubs tab is empty because of a setting, its hint now always sends you to the Settings tab, and so does the third tip below the Maps tab's list. Some of them spoke of "Preferences", a "Preferences page" or a "Settings page". ([#892](https://github.com/vdhamer/Photo-Club-Hub/issues/892))

- **Settings sections renamed.** The first three sections of the Settings tab are now called Organizations, Club members and People, instead of Maps tab, Clubs tab and People tab (in Dutch: Organisaties, Clubleden and Personen). ([#892](https://github.com/vdhamer/Photo-Club-Hub/issues/892))

- **Settings icons show what the maps show.** In the Organizations section of the Settings tab, each toggle has a map pin as its icon, depicted as the maps draw it with that setting: a blue club or museum pin, the pale ghost pin for inactive clubs or museums, and for Fotobond highlighting a club pin in the highlighting color you picked, or in plain blue while highlighting is off. A toggle that is off shows no pin, just as the maps then show none. ([#892](https://github.com/vdhamer/Photo-Club-Hub/issues/892))

- **Settings show only what applies.** In the Organizations section, the highlighting options now sit right below "Show clubs", and are hidden while clubs are. While one of the two highlighting toggles is on, only that one is shown; the other used to say that the first was already enabled. So each toggle now reads on its own: "Highlight Fotobond clubs" and "Highlight non-Fotobond clubs" (in Dutch "Benadruk niet-Fotobond clubs" instead of "Benadruk overige clubs"). The old "NL" was dropped: clubs outside the Netherlands, which have no Fotobond membership, are highlighted together with the Dutch non-Fotobond clubs. "Highlighting color" can be chosen before highlighting is turned on. "Show inactive organizations" is hidden while clubs and museums are both off, and reads "Show inactive clubs" or "Show inactive museums" while only one of them is shown. With both off, a warning below the section says that Maps will show no markers. ([#892](https://github.com/vdhamer/Photo-Club-Hub/issues/892))

- **Club members settings work the same way.** In the Club members section of the Settings tab, each icon now shows only while its toggle is on, so the icons together show which kinds of members the Clubs tab lists. "Show current club officers" is hidden while current members are shown, as officers are current members; it used to say so in grey text instead. The same goes for "Show deceased members" while former members are shown. With every kind of member off, a warning below the section says that Clubs will show no members. ([#892](https://github.com/vdhamer/Photo-Club-Hub/issues/892))

- **Settings toggles are silent.** "Show current members" and "Show former members" no longer click when switched, like every other toggle in the Settings tab. ([#892](https://github.com/vdhamer/Photo-Club-Hub/issues/892))

- **A request to update when the club data needs it.** When a newer version of the app is needed to show the most recent club data, a tip at the top of the Clubs tab says so, with a button that opens the App Store. It appears up to three times, after the opening screen, and again each month for as long as you haven't updated; closing it with ✕ hides it until the next month. The app keeps working with the data it has: the tip only appears when the club data needs it, not for every new version. No data file asks for this yet: it prepares for a later version that moves the club data to a new layout, which this version cannot read yet. The older layout then stays in place but is no longer updated, and this tip tells you this, and how to fix the issue through updating the app ([#899](https://github.com/vdhamer/Photo-Club-Hub/issues/899), [Data#107](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/107))

USER-FACING BUG FIXES

- **The location button no longer spins forever.** If you chose not to let the app use your location, the button that shows where you are on an unlocked map kept spinning, waiting for a location it would never get. The button is now hidden until you allow it. The Maps tab then shows a short tip, at most twice, with a link to the app's page in the Settings app. Allow the location there, and the button and the dot showing your current location come back immediately. ([#889](https://github.com/vdhamer/Photo-Club-Hub/issues/889))

- **Birthdays show the same date everywhere.** On devices west of GMT, such as in the Americas, the People tab showed a birthday one day early. The People tab now also shows a birthday on the day after, as was intended.

- **"1 member" instead of "1 members".** A club card on the Maps tab now uses the singular for a club with one member, in English and in Dutch ("1 lid").

<details>
<summary><b>DATA</b>: 479 clubs added in 16 Dutch afdelingen and Belgium, clubs that stopped flagged, 2 museum pins fixed, plainer text</summary>

| Region | Clubs in 3.0.4 | Clubs in 3.0.5 | of which Fotobond |
|---|--:|--:|--:|
| 01 Groningen | 0 | 16 | 6 |
| 02 Friesland | 1 | 13 | 5 |
| 03 Drenthe-Vechtdal | 18 | 20 | 6 |
| 04 Transijssel | 2 | 12 | 4 |
| 05 Twente | 2 | 13 | 9 |
| 06 Gelderland Zuid | 36 | 44 | 13 |
| 07 Utrecht-'t Gooi | 2 | 31 | 25 |
| 08 Noord-Holland Noord | 1 | 12 | 7 |
| 09 Kennemerland | 0 | 11 | 9 |
| 10 Amsterdam | 1 | 10 | 4 |
| 11 Zuid-Holland Noord | 1 | 27 | 13 |
| 12 Zuid-Holland Zuid | 1 | 20 | 16 |
| 14 Zeeland | 0 | 12 | 0 |
| 15 Brabant West | 0 | 49 | 31 |
| 16 Brabant Oost | 79 | 87 | 29 |
| 17 Limburg | 1 | 37 | 32 |
| Belgium, Antwerp | 0 | 77 | N/A |
| Belgium, Brussels | 0 | 9 | N/A |
| Belgium, East Flanders | 0 | 28 | N/A |
| Belgium, Flemish Brabant | 0 | 32 | N/A |
| Belgium, Limburg | 0 | 27 | N/A |
| Belgium, West Flanders | 0 | 37 | N/A |
| **Total** | **145** | **624** | **209** |

Counted in the Level 1 files at the v3.0.4 tag and on 30 Nov 2026. Only active clubs count, and the template clubs are left out. The Fotobond column includes the Persoonlijke Leden entries of afdelingen 03 and 16.

**Clubs added**

* `clubsNL15.level1.json`
Afdeling Brabant West, until now an empty placeholder, lists 41 clubs: the 31 Fotobond clubs on the Fotobond's roster, and 10 independent clubs.

* `clubsNL01.level1.json`
Afdeling Groningen, until now an empty placeholder, lists 6 clubs: Trefshot (Groningen), plus 5 from the list on fotoclubs.startpagina.nl below.

* `clubsNL01`, `02`, `05`, `06`, `07`, `09`, `10`, `11`, `12`, `14`, `16`, `17`
38 Dutch clubs added from the list on fotoclubs.startpagina.nl ([vdhamer/Photo-Club-Hub-Data#89](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/89)), 20 of them Fotobond clubs: 5 in NL01, 3 in NL02, 2 in NL05, 2 in NL06, 3 in NL07, 3 in NL09, 2 in NL10, 6 in NL11, 6 in NL12, 2 in NL14 (Zeeland, until now an empty placeholder), 1 in NL16 and 3 in NL17.

* `clubsBE.level1.json` (new), `clubsBE-Antwerpen.level1.json` (new), `root_.level1.json`
A new Level 1 file for Belgian clubs, included from `root_.level1.json`, with 4 clubs from the same list: Fauna Flora Fotoclub Schoten, Renovat Foto (Sint-Truiden), CreaFoto (Wommelgem) and FotoDigiClub De Teut (Zonhoven). Bundled through the Data package's `Package.swift`. A fifth club, Koninklijke Fotoclub Argus Boom, was added from its entry on verenigingsloket.be, a sixth, Fotoclub In de lens (Kontich), from its own website, and a seventh, Fotokring FIDIFOK (Mol), from its own website too.
`clubsBE.level1.json` now includes a second new file, `clubsBE-Antwerpen.level1.json`, for the member clubs of Fotogroep Antwerpen, the photo club federation for the province of Antwerp ([vdhamer/Photo-Club-Hub-Data#105](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/105)). It started with 61 clubs: 58 added from the federation's club list, 6 of them outside the province because they belong to this federation, plus CreaFoto, Fauna Flora Fotoclub Schoten and Fotokring FIDIFOK, which moved there from `clubsBE`. A move keeps a club's town and full name, so no data reset is needed. 12 of the added clubs have a `logbook` entry saying how their website or activity was checked: 7 list a lost domain in `badWebsites`, and 3 that show no activity since 2024 or earlier get a `"status"`: 1 `inactive` and 2 `possiblyInactive`. 2 entries on the list were left out: Apertura, with no town and no activity since 2022, and Pro Forma, a single photographer rather than a club. The new one is bundled through the Data package's `Package.swift` too.

* `clubsNL04`, `07`, `08`, `10`, `11`, `12`, `17`
21 Dutch clubs added from the list of clubs using the Manders driehoek on mandersdriehoek.nl ([vdhamer/Photo-Club-Hub-Data#90](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/90)), 16 of them Fotobond clubs: 2 in NL04, 4 in NL07, 3 in NL08, 4 in NL10, 2 in NL11, 4 in NL12 and 2 in NL17.

* `clubsNL16.level1.json`
Fotocafé Visual (Hapert) and Fotoclub Nepos Boxmeer (Sambeek), independent clubs, added.

* `clubsNL01`, `02`, `09`, `17`
4 clubs found by the second dry run of the rule-based club-list generator ([vdhamer/Photo-Club-Hub-Data#81](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/81)), 2 of them Fotobond clubs: Fotoclub Objectief (Ten Boer) in NL01, Fotoclub Objectief Hurdegaryp in NL02, AFV Objectief (Hoofddorp) in NL09 and Fotoclub Venray in NL17.

* `clubsNL05`, `06`
10 independent clubs whose activity couldn't be confirmed when afdeling 06 was filled, now confirmed and added ([vdhamer/Photo-Club-Hub-Data#94](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/94)): Fotoclub IJsselstroom (Brummen), Fotoclub Meinerswijk (Elst), Fotogroep Gendringen, Beeldgenootschap Rivierenland (Geldermalsen), Fotoclub Zilvercam (Huissen), Fotogroep Nijmegen Noord, Fotoclub Ochten, Fotoclub Lucky Shot Otterlo and Fotokring Oost Gelre (Varsseveld) in NL06, and Fotoclub 't Bruggert (Enschede) in NL05.

* `clubsNL01`, `02`, `04`, `05`, `07`, `08`, `09`, `11`, `12`, `17`
89 Fotobond clubs from the Fotobond's roster that were still missing, added ([vdhamer/Photo-Club-Hub-Data#95](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/95)): 4 in NL01, 3 in NL02, 2 in NL04, 6 in NL05, 20 in NL07, 4 in NL08, 7 in NL09, 9 in NL11, 8 in NL12 and 26 in NL17. Every club on the roster is now listed.

* `clubsNL01`, `02`, `03`, `04`, `05`, `08`, `10`, `11`, `12`, `14`, `15`, `17`
38 independent clubs found by a web search of 13 afdelingen in the same run (all except 03, 06 and 16, which were searched earlier): 4 in NL01, 4 in NL02, 2 in NL03, 4 in NL04, 1 in NL05, 3 in NL08, 1 in NL10, 3 in NL11, 1 in NL12, 9 in NL14, 3 in NL15 and 3 in NL17.

* `clubsNL01`, `02`, `06`, `08`, `10`, `14`, `15`
7 more independent clubs from a follow-up check of that search's unclear finds: Fotoblok050 (Groningen), Fotoclub 8-88 (Stiens), Werkgroep Fotografie IVN Ede, De ZesFotografen (Oosthuizen), De Online Fotoclub (Monnickendam), Sasse Fotokring (Sas van Gent) and Fotowerkgroep KNNV Tilburg.

* `clubsBE-Antwerpen`, `clubsBE-Brussel`, `clubsBE-Limburg`, `clubsBE-OostVlaanderen`, `clubsBE-VlaamsBrabant`, `clubsBE-WestVlaanderen` (the last five are new)
Belgium now has one Level 1 file for each Flemish province and one for Brussels, all included from `clubsBE.level1.json`, which no longer holds clubs itself. Clubs were added from the member list of the KAVF, the second federation in the province of Antwerp ([vdhamer/Photo-Club-Hub-Data#110](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/110)), and from club indexes for the rest of Flanders and Brussels ([vdhamer/Photo-Club-Hub-Data#120](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/120)). The clubs outside the province of Antwerp moved from the Antwerp file and from `clubsBE` to the file of their own province. As above, a move needs no data reset. The six files hold 228 clubs, of which 210 are active.

* `clubsNL05`, `10`, `11`, `15`, `17`
10 more clubs: Fotocollectief Dinkelshoot (Losser) in NL05, Almeerse Fotoclub (Almere) in NL10, Fotoclub Alphoto, Fotoclub Aquarijn and Fotoclub De Wielewaal (all Alphen aan den Rijn), Fotocollectief Van Blankenburg (Den Haag), Fotoclub WelZijn Krimpenerwaard Schoonhoven and Fotogroep Vlist (Stolwijk) in NL11, BeeldCollectief WestBrabant (Roosendaal) in NL15, and Fotokollektief ZENZR (Itteren) in NL17, which is a Fotobond club.

* `clubsNL03`, `04`, `05`, `06`, `08`, `16`
18 organizations listed with a `logbook` entry and a `"status"`, so that they stay hidden unless you ask for them ([vdhamer/Photo-Club-Hub-Data#91](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/91), [vdhamer/Photo-Club-Hub-Data#94](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/94)). They aren't in the counts above. 3 are `inactive`: Fotoclub VAFS (Sleen), Fotoclub de Betuwe (Meteren) and Fotoclub Texel. 13 are `possiblyInactive`: Fotoclub DigiDia and Fotoclub Lucide (both Apeldoorn), Fotocollectief Twello, Fotoclub Fisheye (Urk), Fotoclub Noordoostpolder (Emmeloord), Fotogroep Eninver '73 (Almelo), Fotogroep Arnhem, Fotogroep Anders (Ede), Fotoclub Heteren, Fotokring Meer Licht (Nijmegen), Fotoclub Velp, Fotoclub Blik (Zelhem) and Fotocollectief ISO 2016 (Den Bosch), which 3.0.4 had removed. 2 are `rejected`, and never shown: Kunstkring Voorst (Twello) and Fotocollectief Arnhem.

**Other data changes**

* `museumsCN.level1.json`
Fotografiska Shanghai and the Lianzhou Museum of Photography had each other's coordinates, so each pin was in the other's city and each card showed the other's town. Swapped back. The Lianzhou remark no longer blames the coordinates; its website still doesn't respond, which a new `logbook` entry records, without listing it in `badWebsites` because it may only be unreachable from outside China. Both museums are geocoded again on their own, so no data reset is needed. ([Data#98](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/98))

* `clubsNL16.level1.json`
Corrections from the second dry run of the club-list generator ([vdhamer/Photo-Club-Hub-Data#81](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/81)): Fotogroep Argus's website removed (its domain is now for sale), Fotogroep Vught's website and nickname corrected, Fotoclub Rapenland's Fotobond number and Fotoclub Bommelerwaard's website added.

* `clubsNL16.level1.json`
The remark of Foto-videoclub DAF now says that, according to its website, its activities are temporarily on hold. The club stays listed.

* `clubsNL03`, `05`, `06`, `16`, `museums`, `museumsDE`, `museumsNL` and `fgOirschot`
30 values now use plain typography: 28 remarks lose their curly quotes, curly apostrophes and no-break spaces, a museum's nickname loses its curly apostrophe, and the MOMus Wikipedia link writes its en dash percent-encoded (same page). Website visitors search the remarks with the browser's Find, and the review-page scripts read these files directly. Four organization names keep their curly apostrophe or en dash until most devices run 3.0.5, because older versions would show a straightened name as a second organization ([Data#101](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/101)). `root.level1.json` is unchanged ([Data#100](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/100)).

* `museums`, `museumsAU`, `CN`, `DE`, `GB`, `JP`, `NL`, `US` and `TemplateMax`
35 museum nicknames renamed to plain identifiers, such as "V&A London" to `VandA_London` and "F/M Vrijthof" to `FM_Vrijthof`. A nickname now uses only ASCII letters, digits and `_`, because a club's nickname becomes its Level 2 file name and part of its web addresses. Nothing showed a museum's nickname, and every load overwrites it, so no data reset is needed. The README (English and Dutch) now states the rule ([Data#102](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/102)).

</details>

<details>
<summary><b>STRUCTURAL</b>: built with Data 3.10.1, location access, settings that survive a new field, a hint to update, a release column for the line counts</summary>

**Built and tested**

* Built using v3.10.1 of the Photo Club Hub Data package ([release notes](https://github.com/vdhamer/Photo-Club-Hub-Data/releases/tag/v3.10.1)), which includes 3.8.0, 3.9.0 and 3.10.0. It also carries bundled copies of the data files listed above, as they were on 24 Nov 2026. Clubs and files added after that, such as the five new Belgian files, are only in the online copies until the next Data release.
  * **3.10.0** replaces the new flag for "former" clubs and museums, before any release read it, with a log entry's `"status"` (`active`, `rejected`, `inactive` or `possiblyInactive`), `OrganizationStatus` and predicates for active and in-scope organizations ([Data#116](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/116)), which [#891](https://github.com/vdhamer/Photo-Club-Hub/issues/891) and [#892](https://github.com/vdhamer/Photo-Club-Hub/issues/892) build on. Its Core Data model `3_10_0` adds the status column.
  * **3.9.0** stores names, towns and Apple's towns with plain typography ([Data#100](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/100)), which changes the identity of a few organizations, so it carries this build's one-time reset key, `dataResetPending305b4670`. It gives the role line "Member of Club (Town)" the town in the uiLanguage ([Data#99](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/99)), which [#890](https://github.com/vdhamer/Photo-Club-Hub/issues/890) uses, and adds `minimumDataPackageVersion` to Level 1 headers ([Data#107](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/107)), which [#899](https://github.com/vdhamer/Photo-Club-Hub/issues/899) builds on. Its Core Data model `3_9_0` renames the removal flags to `obsolete` ([Data#39](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/39)); existing data migrates in place before the reset runs.
  * **3.8.0** adds log entries ([Data#91](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/91)) and `Organization.fullNameLocalizedTown(for:)` ([Data#88](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/88)), which [#890](https://github.com/vdhamer/Photo-Club-Hub/issues/890) uses. It brought two new packages, WebURL (`karwa/swift-url` 0.4.2) and `apple/swift-system` 1.8.1 ([Data#93](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/93)), and an additive Core Data model `3_8_0`.

- Tested with macOS 27.2.1 and Xcode 27.2 (27B52), Xcode 27.3 beta 2 (27C5035i), iOS 27.3 beta (24C5049d) and iOS 27.2.1

**Code: location access** ([#889](https://github.com/vdhamer/Photo-Club-Hub/issues/889))

* `LocationManager` now tracks whether the app may use the location, as a `LocationAccess` value that the Maps tab reads. On iOS 18 and later it asks with a `CLServiceSession` and reads the diagnostics of each `CLLocationUpdate`; on iOS 17 a `CLLocationManagerDelegate` in `LocationAuthorizationObserver1717` reports it, to be deleted with iOS 17 support. `MapsViewMap` leaves out `MapUserLocationButton` without access, and the new `LocationDeniedTip` appears only when the user denied this app, not when Location Services are off for the whole device or restricted. The tip ignores the one-tip-per-day limit, because after a fresh install the Clubs tab's tips use up that day's tip. `calloutTipStyle(tint:)` moved next to `CalloutBox`, so the Clubs and Maps tabs share it. New `LocationAccessTest` (25 cases)

**Code: hiding inactive organizations** ([#891](https://github.com/vdhamer/Photo-Club-Hub/issues/891))

* `organizationPredicate` and `memberPredicate` in `SettingsStruct` now add the Data package's status predicates: active organizations only, or every organization except rejected ones when `showInactiveOrganizations` is on. The shortcut in `organizationPredicate` for clubs and museums both on now returns the status predicate instead of `TRUEPREDICATE`. With every toggle off, both return `FALSEPREDICATE`. New `OrganizationStatusPredicateTest` (8 cases)

* The People tab leaves out memberships of rejected organizations, and indirectly all photographers who have no other membership (`Photographer.peopleTabMemberships` and `isShownOnPeopleTab`, used by `PhotographersThumbnails` and both filtered photographer views). Until now it listed them, although the predicates above kept those organizations off the Maps and Clubs tabs; found on a screenshot for [#902](https://github.com/vdhamer/Photo-Club-Hub/issues/902). Inactive organizations stay, as this tab has no Settings filters. 3 more cases in `OrganizationStatusPredicateTest`

**Code: settings survive a new field** ([#892](https://github.com/vdhamer/Photo-Club-Hub/issues/892))

* `SettingsStruct` now decodes each stored setting on its own, so a missing or unreadable field falls back to its default, and the other settings are kept. The synthesized decoder was all-or-nothing: without this change, adding `showInactiveOrganizations` would have reset every user's settings on updating to 3.0.5. The same now holds for a stored `highlightColor` that the color picker no longer offers. Encoding is unchanged. No released version lost settings this way, since the stored fields hadn't changed since 2.10.0. New `SettingsStructDecodingTest` (5 cases)

**Code: showing inactive organizations** ([#892](https://github.com/vdhamer/Photo-Club-Hub/issues/892))

* The Organizations section of the Settings tab gets the toggle for `showInactiveOrganizations`, with a second line saying that it also applies to the Clubs tab. `MapMarkerBalloon` draws a ghost for an organization whose `OrganizationStatus.isGhost` (`inactive` or `possiblyInactive`): a pale fill over white, a dotted outline and the symbol in the tint, grey for other organizations and purple for the card's own one, with Fotobond highlighting not applied. `init(mapOrganizationType:)` gains `isGhost` for the card's own marker. `MapMarkerBalloonDrawing` is no longer private: `SettingsViewOrganizationsSection.markerIcon` draws every icon of that section with it, each in the color `markerTint` gives that kind of pin (`plainMarkerColor`, `ghostMarkerColor`, or the highlighting color), sized over a hidden `mappin.square` so the labels line up; `isShown: false` makes the pin transparent while its toggle is off. `MapsViewInfo` and `MemberListSectionHeader` add the Data package's `displayNameForAppUI` below the town or the club name. On iOS 26+, `capsuleFill(tint:)` tints the header grey for a ghost, as `markerTint` does its marker. `sectionTitle(for:uiLanguage:)` now returns the club's status as well, as a `SectionTitle`. Six empty-list hints and the Maps tab's third caption (`Organizations_Caption_3`) were reworded to name the Settings tab. `markerTint` is no longer private, so `HighlightIconColorTest` can check that the highlighting icon has the color a club gets on the map, highlighted or, with highlighting off, plain, for every color in the picker. New `GhostOrganizationTest` (12 cases) and `HighlightIconColorTest` (36 cases). `FilteredMapsView`'s preview gives three pinned sample clubs a status (inactive, possibly inactive, rejected) and uses `inScopePredicate`, so it opens on two ghosts while the rejected club stays hidden. `MapsViewInfo`'s previews use English town and country names only

* `Color.plainMarkerColor` (blue) and `Color.ghostMarkerColor` (grey), new in `ShapeStyle+Colors.swift`, are now the only definitions of those two colors, used by `markerTint`, the Settings icons and the Clubs tab header. `SettingsViewOrganizationsSection` hides rows that can't apply instead of disabling them: the highlighting rows, which now follow "Show clubs", while clubs are off, the other highlighting toggle while one is on (replacing the two "Highlighting of … already enabled" texts), and the inactive row while clubs and museums are both off. The color picker shows whenever clubs do, so that both highlighting toggles animate alike. The inactive row's label takes `organizationLabel()`, as the Maps tab title does, in a new catalog entry "Show inactive %@". `emptyMapsFooter` adds a warning below the section while clubs and museums are both off.

* `SettingsViewMembersSection` follows the same rules: each `RoleStatusIconView` is transparent while its toggle is off, the officers and deceased rows are hidden while current or former members are shown (replacing the two "… includes …" texts), and `emptyClubsFooter` adds a warning while every member category is off, decided by the new `SettingsStruct.couldShowMembers`, which also decides `memberPredicate`. `couldShowOrganizations` does the same for the Organizations section's footer and `organizationPredicate`. Both are now passed to `FilteredMemberPortfoliosView` and `FilteredMapsView`, which used to recognize the all-off case by comparing their predicate with `FALSEPREDICATE`. Every toggle there now animates, so the footer slides in whichever toggle was last. The `didSet`s of `showCurrentMembers` and `showFormerMembers` no longer call `openCloseSound`, which made those two toggles click; the map lock keeps its sound. Translator comments in both sections say "in Settings" instead of "in Preferences".

* The Settings section headers "Maps tab", "Clubs tab" and "People tab" became "Organizations", "Club members" and "People". "Organizations" and "People" reuse the String Catalog entries of the Maps tab title and the People tab, so their Dutch follows those; "Club members" is a new entry ("Clubleden").

**Code: asking users to update** ([#899](https://github.com/vdhamer/Photo-Club-Hub/issues/899))

* A Level 1 file can name the oldest Data package that reads it as intended, in its header's `minimumDataPackageVersion` (Data 3.9.0, [Data#107](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/107)). When it names a newer one than this build contains, Data still loads the file and reports it in `LevelLoader.newerPackageRequest`. `ClubLoadCoordinator` now checks it after each load pass, startup or pull-to-refresh, and sets `AppUpdateTip.dataNeedsNewerApp`.

* New `AppUpdateTip`, a TipKit tip at the top of the Clubs tab: "Please update the app" ("Werk de app bij"), with the app's name localized in the message ("Fotoclub Hub" in Dutch) and an "Open App Store" action that opens `https://apps.apple.com/app/id1178324330` (no country, so the user's own storefront). In `MemberPortfolioView` the tip is tinted `.clubsColor`, so the button is orange rather than the black of the shared `calloutTipStyle`; the new `primaryTipImage()` keeps its icon (`square.and.arrow.down`) black on iOS 18 and later, where `tipImageStyle` exists. Its rules need `dataNeedsNewerApp` and `isPreludeGone`, which `RootView` sets once the Prelude screen is gone: the Clubs tab sits underneath the Prelude, and TipKit otherwise counts showings the Prelude hides. Its id names the app version and the calendar month (`AppUpdateTip-3.0.5-2026-12`), so `MaxDisplayCount(3)` and a ✕ apply per version and per month: a user who doesn't update is reminded monthly. `IgnoresDisplayFrequency(true)` keeps the app's one-tip-per-day limit from delaying it. Three new String Catalog entries (title, message, button), in English and Dutch. There is no check that the device can install the newer app: a device running this version can install any version with the same deployment target, and the release checklist ([#896](https://github.com/vdhamer/Photo-Club-Hub/issues/896)) keeps it that way.

* For testing, the launch argument `-level1RootURL <URL>` makes the app load another Level 1 root, passed to `LevelLoader.loadAllLevels(level1RootURL:)`, which Data already supports for [#829](https://github.com/vdhamer/Photo-Club-Hub/issues/829). Data's own test file asks for 99.0.0: `-level1RootURL https://raw.githubusercontent.com/vdhamer/Photo-Club-Hub-Data/main/Tests/Photo%20Club%20Hub%20DataTests/JSON/Level1/minimumVersionHighTest.level1.json`. Deleting the app resets the tip's count. The test clubs stay in the store after such a run, until a pull-to-refresh. The launch argument `-forceAppUpdateTip YES` instead shows the tip over the normal data, as a user of an outdated app would see it. Both are saved, unticked, in the shared scheme, together with the app's other launch arguments, which the new "Launch arguments" section of `.github/CONTRIBUTING.md` lists.

* `AppUpdateTipTest` checks the tip's id across a month boundary and for another version, and that this build's Data package reports a Level 1 root written by the test only when its `minimumDataPackageVersion` is 99.0.0, not 1.0.0 or absent.

**Tooling: release column in the line counts** spreadsheet ([Project#25](https://github.com/vdhamer/Photo-Club-Hub-Project/issues/25))

* `LineCount.csv` gains a last column, `release`, so the line-count graphs can mark each app release with its version. `countLines.sh` writes every release tag (such as `v3.0.4`) not yet in the column onto the latest row on or before the tagged commit's date, which fills in the history on its first run and adds a release on the first commit after its tag is pulled. Rows without the column, as an old branch could merge back, are padded. 19 releases whose date had no row, some for months, now have one rebuilt from the tagged commit, so their marker sits on the release date. A row carries one label: when two releases share a row, the newer one wins, as with v2.2.3 over v2.2.2

</details>

---------------------------------------------------------------------------

### 3.0.4 (GitHub commit 0cc03046, build 4669) 25-10-2026

USER-FACING CHANGES

- **42 extra clubs.** The Maps tab shows 33 new clubs in the Fotobond's Gelderland Zuid region, now 36 in all. Drenthe and the Vechtdal gain 7 clubs. The new clubs now come with a short remark about what makes them special, such as a yearly photo chain or a photo book project. They appear on the Clubs tab once a club shares its member list. ([Data#68](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/68), [Data#77](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/77))

- **A one-time reload after updating.** The first time you open the app after updating, it takes a little longer: it reloads all its data once. This removes four clubs in Drenthe that would otherwise appear twice, because their names were corrected: Fotoclub Westerveld e.o. (now listed in Wapserveen, where it meets), FotoClub De Wolden, Vereniging van Natuurfotografen Drenthe and Fotogroep Meppel. It also clears the old entry of Collectief de Verbeelding, now listed in Eindhoven instead of Waalre, and removes Fotocollectief ISO 2016 in Den Bosch, which is no longer active. ([#883](https://github.com/vdhamer/Photo-Club-Hub/issues/883))

- **Portfolios on vdhamer.com open over a secure connection.** The portfolios of former Fotogroep Waalre members, and the page shown for a member without a portfolio, now load over an encrypted connection, like every other site the app opens. ([#145](https://github.com/vdhamer/Photo-Club-Hub/issues/145))

- **Settings sections follow the order of the tabs.** The Settings tab now lists its sections in the same order as the tabs at the bottom of the screen: Maps, Clubs, People, and then Advanced. ([#887](https://github.com/vdhamer/Photo-Club-Hub/issues/887))

USER-FACING BUG FIXES

- **Map highlighting changes take effect immediately.** Turning the highlighting of Fotobond or non-Fotobond clubs on or off, or picking another highlight color, now shows up on the Maps tab right away. Before, it only showed after relaunching the app. ([#885](https://github.com/vdhamer/Photo-Club-Hub/issues/885))

- **Tidier Settings on iOS 27.** On iOS 27, the icons in rows with a switch almost touched their text. All rows have the same spacing again. ([#888](https://github.com/vdhamer/Photo-Club-Hub/issues/888))

DATA

* `clubsNL06.level1.json`
33 clubs added to the 3 nature clubs already listed: 13 Fotobond clubs and 18 independent ones, found in the second search pass of [Data#68](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/68) and reviewed in [Data#77](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/77), plus two independent ones found on fotoexpositie.nl: the Oostgelders Fotografen en Kunstenaars Collectief (Aalten) and Fotocollectief Natuurmoment (Buren). The remarks of the 3 nature clubs were rewritten too. Additions only, so no data reset is needed. Mirrored identically in the Data package's bundled copy.

* `clubsNL03.level1.json`
7 clubs added, all independent: AFV Goed Licht (Coevorden), FotoFun Emmen, Fotoclub Dalfsen, Fotoclub Noordenveld (Norg), Fotoclub Ommen, Fotoclub Spijkerboor and Fotogroep Rolde. They come from the first search pass of [Data#68](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/68), reviewed with the afdeling's contact. Afovera's pin moved to the centre of Assen, as the club no longer meets at its old address. Four existing clubs had their name or town corrected; the one-time reload above ([#883](https://github.com/vdhamer/Photo-Club-Hub/issues/883)) clears their old entries. Mirrored identically in the Data package's bundled copy.

* `clubsNL04.level1.json`
Fotoclub Positief (Hasselt) added, an independent club. Mirrored identically in the Data package's bundled copy.

* `clubsNL05.level1.json`
Fotoclub Berkelland (Haarlo) added, Fotobond club 0588.

* `clubsNL16.level1.json`, `TemplateMax.level1.json` and `TemplateMin.level1.json`
Where two clubs had exactly the same coordinates, one was moved by 0.0001° (about 10 m), so that both markers can be seen and tapped. In `clubsNL16` that is Fotocollectief 2020 in Vught.

* `clubsNL16.level1.json`
Collectief de Verbeelding now links to its new website, collectief-de-verbeelding.nl: its old domain serves a casino site. Its town is now Eindhoven instead of Waalre, and its pin moved there. A town is part of a club's identity, so the one-time reload above ([#883](https://github.com/vdhamer/Photo-Club-Hub/issues/883)) clears the old entry.

* `clubsNL03`, `clubsNL16`, `TemplateMax`, `Persoonlijk03` and `fcVeghel`
The translations of each text are now listed in order of language code (DE, EN, FR, NL). The app ignores the order; it only makes the files easier to check.

* `root.level1.json`
"New York" is now "New York City", and Collectief de Verbeelding moved from Waalre to Eindhoven, as in `clubsNL16`. Only app versions before 2.9.0 read this particular file; they will stil show that club twice because they cannot .

* `fgWaalre.level2.json` and `fcEricamera.level2.json`
All 38 portfolio links (`level3URL`) to vdhamer.com now use https, which that server offers since 23 Oct 2026 ([Project#5](https://github.com/vdhamer/Photo-Club-Hub-Project/issues/5)). Older app versions follow them as well. Mirrored identically in the Data package's bundled copy.

STRUCTURAL

* The App Transport Security exception for vdhamer.com is gone from `Photo-Club-Hub-Info.plist`, so the app no longer allows plain http to any host. This needs the Data release that makes `emptyPortfolioURL` and the default `level2URL` https ([Data#86](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/86)). The `SinglePortfolioView` preview URL switched too. ([#145](https://github.com/vdhamer/Photo-Club-Hub/issues/145))

* `scripts/roadmap/`, the roadmap and its questionnaire pages, moved to [Photo-Club-Hub-Project](https://github.com/vdhamer/Photo-Club-Hub-Project), together with its two `.gitignore` rules. None of it was part of the app. `CLAUDE.md` now names that fourth repo. ([Project#1](https://github.com/vdhamer/Photo-Club-Hub-Project/issues/1))

* [#596](https://github.com/vdhamer/Photo-Club-Hub/issues/596), supported expertises sometimes shown as temporary on the People tab, is closed without a code change in this release: it no longer occurs since Data 2.11.4 loads Level 0 before Level 2. Three fresh installs gave the expected 29 supported and 5 temporary expertises.

* The Maps test modes and the live-map counter used to compare scrolling approaches ([#870](https://github.com/vdhamer/Photo-Club-Hub/issues/870), [#867](https://github.com/vdhamer/Photo-Club-Hub/issues/867)) are removed, together with their debug-only section of the Settings tab. Phase 2 is now the only behavior: a locked map shows as an image after a fixed 175 ms delay, and only an unlocked map is live. Users see no change. ([#876](https://github.com/vdhamer/Photo-Club-Hub/issues/876))

* Built using v3.7.2 of the Photo Club Hub Data package ([release notes](https://github.com/vdhamer/Photo-Club-Hub-Data/releases/tag/v3.7.2)). Its 3.7.1 part ([release notes](https://github.com/vdhamer/Photo-Club-Hub-Data/releases/tag/v3.7.1)) carries this build's one-time reset key, `dataResetPending304b4669` ([#883](https://github.com/vdhamer/Photo-Club-Hub/issues/883)), and https for the empty-portfolio page and the default `level2URL` ([Data#86](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/86)), which the removal of the App Transport Security exception above depends on. A changed club nickname now reaches existing installs without a reset ([Data#75](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/75), Question 1). 3.7.2 only updates the bundled copy for Collectief de Verbeelding's move to Eindhoven. It also carries the bundled copies of the data files listed above.
* Tested with iOS 27.0.1, Xcode 27.1 (27A9275), Xcode 27.2 RC1 (27B48) and iOS 27.2 beta (24B114)

This build #4669 was made using Xcode 27.2 RC1 and is intended for the App Store.

---------------------------------------------------------------------------

### 3.0.3 (GitHub commit bfa5cad6, build 4668) 13-10-2026

USER-FACING CHANGES

- **Map lock behavior.** An unlocked map that scrolled a few cards away and back used to jump back to its club, while its lock stayed open. And a map left unlocked stayed unlocked after restarting the app, catching the swipes meant for scrolling the list. The lock and the map's view now live and reset together: both survive scrolling away, and the app always starts with every map locked. ([#866](https://github.com/vdhamer/Photo-Club-Hub/issues/866))

- **A locked map is now a picture of the map, so scrolling through Maps requires much less memory.** The 15 km limit above was not enough for the iPad Pro on iPadOS 26, which still crashed on a fast scroll ([#804](https://github.com/vdhamer/Photo-Club-Hub/issues/804)). A locked map cannot pan or zoom anyway, so it is now shown as an image of the club's own view, made by MapKit at the card's exact size, in light or dark mode, with the markers drawn on top. Unlocking a map turns it into a live map at once, as before. A card that is flung past in a fast scroll gets neither: its map appears only after the card has been on screen for a moment (175 ms), and then fades in. The image leaves out your own location; the live map still shows it. Measured on a fast scroll to the bottom of Maps and back, peak memory dropped from 1.6 GB to 0.25 GB on an iPhone 15 Pro, from 2.5 GB to 0.2 GB on an M1 iPad Pro, and from 4.4 GB (a crash) to 0.1 GB on an M5 iPad Pro with iPadOS 26. ([#870](https://github.com/vdhamer/Photo-Club-Hub/issues/870), [#867](https://github.com/vdhamer/Photo-Club-Hub/issues/867))

- **New map markers, the same on locked and unlocked maps.** The colored circle now runs into a longer point whose tip marks the club's exact location. The icon next to the club's name, above its map, is now the same marker. MapKit's own marker had a short point in the map's outline color, which was nearly invisible in dark mode. On a locked map, names that would overlap other names or markers are left out, as the live map already did. ([#867](https://github.com/vdhamer/Photo-Club-Hub/issues/867))

- **Settings now apply the moment you change them.** Each change now takes effect and is saved immediately, as in the iPhone's own Settings app. The Save and Cancel buttons were removed and "Reset to defaults" is visible whenever the settings differ from the defaults. ([#878](https://github.com/vdhamer/Photo-Club-Hub/issues/878))

USER-FACING BUG FIXES

- **The People tab no longer loses a club after pull-to-refresh.** A photographer who belongs to two or more clubs could display only one thumbnail after a refresh. The data was complete, but the photographer's card was not redrawn. A refresh loads the clubs concurrently, so the card appears as soon as the first club is found, and the second membership arrives later on the same object. The thumbnail row held that object without observing it, so SwiftUI saw unchanged inputs and skipped redrawing. The row, the card's text lines and the thumbnail image view now observe the object they display, and the thumbnail image view also observes the photographer, whose own image can arrive from another club's file later. For the same reason, a row in a club's member list now observes the photographer too, so expertise tags from a second club's file appear. On Maps, a club that changes its coordinates now shows its new town and country as soon as they have been looked up, instead of after leaving and reopening Maps. The first (thumbnails in People) is an observed bug; the rest are preventive. ([#862](https://github.com/vdhamer/Photo-Club-Hub/issues/862))

- **Scrolling fast through Maps no longer runs an iPhone out of memory.** Every club on the Maps screen has its own live map, and each map drew a marker for every club, over 250 of them. A fast scroll creates a hundred maps, so memory grew into the gigabytes until iOS killed the app, without leaving a crash report. A locked map, which is the default, can only show the area around its own club, so it now draws only the clubs within 15 km. An unlocked map still draws every club, so zooming far enough can still display all clubs. When you lock a map again, it now jumps back to the area around its club. Otherwise, a map zoomed out to the whole country would suddenly lose all its distant markers, because a locked map only shows the clubs nearby. ([#804](https://github.com/vdhamer/Photo-Club-Hub/issues/804))

- **Maps no longer reads club data from SwiftUI's background thread.** On iPadOS 26, SwiftUI lays out the list of maps partly on a background thread of its own, and asked each card for its identity there. That identity, the club's name and town, came straight from the database, which may only be read on the main thread. With Xcode's thread checker on, the app stopped on it at once; without it, the app would mostly get away with it, with an occasional crash nobody could reproduce. Each card's identity is now worked out beforehand on the main thread. ([#867](https://github.com/vdhamer/Photo-Club-Hub/issues/867))

- **Purple map marker always visible.** The club that is the subject of a map is always drawn on top of nearby markers and always shows its name, also where clubs share an address. ([#867](https://github.com/vdhamer/Photo-Club-Hub/issues/867))

- **Former and deceased club officers no longer appear when filtering on officers.** A club's file keeps a member's role, such as chairman, when that member leaves or dies, and the app then describes them as a former chairman. But the officers filter in Settings still counted every role as current, so these people showed up even with only "Show current members" on. Officers are current members with an extra task, so the filter now leaves out anyone marked as former or deceased. They still appear when "Show former members" or "Show deceased members" is on. To match, the toggle is renamed "Show current club officers". The README and the Level 2 instructions now say that a club marking someone as former or deceased can leave their roles as they are. ([#609](https://github.com/vdhamer/Photo-Club-Hub/issues/609))

- **The "no remark" text is now in Dutch too.** A club or museum without a remark showed "No remark currently available for club …" in English, also to Dutch users, and the word "club" or "museum" was never translated either. Fixed in Photo Club Hub Data 3.7.0 ([release notes](https://github.com/vdhamer/Photo-Club-Hub-Data/releases/tag/v3.7.0)).

DATA

* `fegGemert.level2.json`
The club's only listed member has left the club. He is marked as a former member (`isFormerMember`, with a `membershipEndDate` but no known start date) rather than removed: the file stays valid, so the loader needs no change, and no data reset is needed because the next load updates the existing record. He still appears on the People tab, and on the Clubs tab only when Settings ▸ Show former members is on. Mirrored identically in the Data package's bundled copy.

* `root.level0.json`
12 typos fixed in the expertise descriptions (the "usage" texts, Dutch and English). Expertise names and ids are unchanged. Abstract's `dateAdded` moved into `optional`, like all the others; the apps don't read it, and it is now documented in the README. Mirrored identically in the Data package's bundled copy.

* `clubsNL03`, `clubsNL04`, `clubsNL16` and `museums*.level1.json`
About 80 typos and spelling errors fixed in the remarks about clubs and museums (Dutch, English and one German), and the English remarks now use US spelling ("center", "organization"), like the rest of the project. A Level 2 remark overrules the Level 1 one and is what users actually see, so the same fixes went into four Level 2 files (`Persoonlijk03`, `fcVeghel`, `ffcShot71`, `fgOirschot`), and the `Persoonlijk16` Level 1 remark now copies its Level 2 wording. The `TemplateMax` and `XampleMax` remarks, which explain this override, were corrected too and no longer mention the legacy `root.level1.json`. Only remark text changed, not any club's name or town, so no data reset is needed. Mirrored identically in the Data package's bundled copies.

* `IndividueelBO.level2.json` removed
Replaced in Dec 2025 by `Persoonlijk16.level2.json` ([#641](https://github.com/vdhamer/Photo-Club-Hub/issues/641)). Only iOS releases up to v2.8.7 still fetch it, through hardcoded code. Without the online file they fall back to their bundled copy, or keep the data they already stored: no crash in release builds.

* `clubsNL17.level1.json`
Fotoclub Océ (Venlo) added, the first club in Fotobond afdeling 17. An employee photo club of Canon Production Printing (formerly Océ), at Level 1: the club agreed to being listed, but not to listing its members.

STRUCTURAL

- Built using v3.7.0 of the Photo Club Hub Data package. Besides the translated "no remark" text, it carries the bundled copies of the data files listed above, applies "a deceased member is always a former member" after reading both status keys, and makes `OrganizationType.organizationTypeEnum` public, so this app's own copy of it was removed.
- All 10 App Store screenshots now generated by the `capture-screenshots.sh script`, in listing order and light mode only, for the iPhone (1206 × 2622, the size App Store Connect now requires) and the 13" iPad. Four were made by hand until now: two maps of Fotografiska New York (one in 3D) and two portfolio images, one in landscape. Portfolio presets name their gallery image by file name instead of position for robustness. The App Store JPGs go into an `AppStore` subfolder, apart from the transparent PNGs, which App Store Connect rejects ([#880](https://github.com/vdhamer/Photo-Club-Hub/issues/880))
- Tested with Xcode 27.2 beta (27B5028f), Xcode 27.1 RC1 (27A9275), iOS 27.2 beta (24B5089g) 

This build #4668 was made using Xcode 27.1 RC1 and is intended for the App Store.

---------------------------------------------------------------------------

### 3.0.2 (GitHub commit 2429df3e, build 4667) 21-09-2026

USER-FACING

- **One-time database reset on first launch of build 4667.** 
The stored data is wiped and reloaded from scratch, so the first launch after updating takes noticeably longer. Triggered by the `dataResetPending302b4667` key. It is needed because five members' family names were corrected in the data, and a photographer is identified by their name rather than by any id: without the reset, a device that had already loaded the old spelling would keep that photographer alongside the corrected one and show those five people twice, indefinitely ([#841](https://github.com/vdhamer/Photo-Club-Hub/issues/841)). The same holds for a club, which is identified by its name and town: the reset also clears out the old spelling "Fotogroep Zoomm" (Veghel), now corrected to "Fotogroep Zooomm"

- **The two template clubs are now treated as regular clubs.** `TemplateMin` and `TemplateMax` exist so that a club maintainer can compare their JSON with what the apps show, which only works if they are visible. The *Show template clubs* toggle was thus removed from Settings: the two are shown and counted like any other club, so the numbers visible in this app and the website equivalent now match ([#858](https://github.com/vdhamer/Photo-Club-Hub/issues/858))

* __A Level 1 file without a bundled copy still loads from its online copy.__
The loader looked for a bundled copy of each file before trying the online one, and gave up on the file when there was no bundled copy: skipped in release builds, a trap in debug builds. Because the Level 1 tree is read from live data, it can "Include" files newer than the app reading it, and on 19 Sept 2026 fourteen new `clubsNLxx` files did exactly that. All released versions of the app skipped them, and the debug build of the iOS app crashed on launch (with a console message). A missing bundled copy is now reported as an error only when the bundle is the sole source (`useOnlyInBundleFile`, as in the tests), where it really is a build mistake. Otherwise it is logged, and the online copy is used. Released apps keep the old behavior until their users update to the newer version (Data#62).

DATA

* `clubsNL01`, `clubsNL02`, `clubsNL04` to `clubsNL12`, `clubsNL14`, `clubsNL15`, `clubsNL17` (new), `clubsNL03`, `clubsNL16`, `clubsNL.level1.json`
Fourteen nature photography clubs, none of them Fotobond members, placed in one Level 1 file per Fotobond afdeling, each included from `clubsNL.level1.json`. Five more files (`clubsNL01`, `clubsNL09`, `clubsNL14`, `clubsNL15`, `clubsNL17`) are empty placeholders, so every afdeling now has a file to add clubs to. The fourteen new files are bundled through `Package.swift`. Mirrored identically in the iOS repo's live copy (Data#59).

* `clubsNL16`, `root.level1.json`, `fcVeghel.level2.json`
One Club in Veghel is "Fotogroep Zooomm" (nickname `fgZooomm`), as it spells itself, not "Zoomm". Renamed everywhere, including other clubs' remarks. Because a club is identified by name and town, a device that loaded the old spelling keeps it until the iOS app's 3.0.2 data reset. Mirrored identically in the iOS repo's live copy.

STRUCTURAL

- **The line-count row is written by a Git pre-commit hook.** `scripts/linecount/pre-commit.sh` runs `countLines.sh` on every commit in this repo and stages `LineCount.csv`, so each commit appends or updates a row for the current day, a day without commits gets no extra row, and the CSV no longer sits modified between running the script by hand and the next commit, which would stamp Debug builds as `-dirty`. It is installed per clone as a symlink, on the primary Mac only, and never blocks a commit; `countLines.command` is gone. A launchd agent, a pre-push hook and GitHub Actions were weighed and rejected ([#850](https://github.com/vdhamer/Photo-Club-Hub/issues/850))

- **Maps stops reverse-geocoding clubs it has already resolved.** Every time a club's card was added to the view hierarchy, `FilteredMapsView` asked Apple's server for a town and country name it was already holding, then wrote the answer back without comparing it. Measured on iOS 26.5: leaving Maps for another tab and returning re-geocoded the same club, because the teardown makes `.onAppear` fire again — one rate-limited request per card that renders, on every visit, indefinitely, and a Core Data write each time. The card now asks only when it holds no address in the uiLanguage, or when the club's coordinates have moved since that address was derived, which takes the steady state to zero requests. Since re-deriving on every appearance was also what kept those names current, both cases are now handled deliberately rather than as a side effect: a club that relocates is re-geocoded, and a switch to another supported language finds no stored address and derives one. **One deliberate change of behaviour comes with it.** The request never said which language it wanted, and an unqualified reverse-geocode answers in the *device's* language rather than the app's. Measured on a Spanish simulator: the same club and the same coordinates returned "Reusel, Países Bajos" with no language specified and "Reusel, Netherlands" with one. The request now names the language it wants, which makes the languages this line can appear in exactly the languages the app is localized in. That ceiling is intended: a country name arriving in a language the rest of the screen cannot speak is not an improvement on one it can, and the way to serve a German audience is to localize the app for them. Note the asymmetry with `MapsViewRemark` on the same card, which still follows the device's preferred languages — a remark is somebody's translation work, which is worth showing wherever it exists, while a town and country are derived labels that this app can always produce itself. Requires Photo Club Hub Data 3.2.0. Moving the geocoding call itself into the package, where the website generator already queues and caches its requests, is Photo-Club-Hub-Data#38 ([#827](https://github.com/vdhamer/Photo-Club-Hub/issues/827))

- The People tab screenshot anchors on Edjoe Osinski, so Rien den Otter's card — a card with two thumbnails — sits in the middle of the shot instead of at the top, where it made the single-thumbnail cards below look unfinished. The readiness gate now exempts the anchor: it previously required a `featuredImage`, which Osinski does not have, so the capture waited forever ([#826](https://github.com/vdhamer/Photo-Club-Hub/issues/826))
- Tested with iOS 26.7 (23H24), iOS 27.2 beta (24B5084k), Xcode 27.0 (final), Xcode 27.1 (27A9269), Xcode 27.2 beta (27B5019j)
- Built using v3.4.0 of the Photo Club Hub Data package. v3.3.0 carries the name normalization this build's one-time database reset exists for, and the https placeholder thumbnail (vdhamer/Photo-Club-Hub-Data#52). v3.4.0 carries the Language.isSupported flag.

DATA MAINTENANCE

- Added 14 nature photography clubs from across the Netherlands, none of them Fotobond members ([vdhamer/Photo-Club-Hub-Data#59](https://github.com/vdhamer/Photo-Club-Hub-Data/issues/59)). They are split into one Level 1 file per Fotobond Afdeling: nine new files (`clubsNL02`, `clubsNL04` to `clubsNL08`, `clubsNL10` to `clubsNL12`), all included from `clubsNL.level1.json`, plus one club each in the existing `clubsNL03` and `clubsNL16`. Empty placeholder files were also created for the remaining Afdelingen (`clubsNL01`, `clubsNL09`, `clubsNL14`, `clubsNL15`, `clubsNL17`).
- Compound family names, the kind formed on marriage, are now written one way instead of seven. There were seven such names in the data and no two were spelled alike: the separator varied between a hyphen, a spaced hyphen and hyphens replacing the spaces. Five were corrected, two already conformed. Only the separator needed fixing: the first family name's infix was already in the `infixName` field wherever there was one, which is what makes the person sort under their own family name rather than under "de". The convention and its reasoning are in the issue, and it applies to anyone writing a `level2.json` by hand. The scavenger script `scripts/scavenger/draft-level2.py` now writes compound names in this convention too, instead of copying whatever spelling a club website uses. The separator rule is also enforced in code: since Photo Club Hub Data 3.3.0, a compound family name is normalized while it is loaded, so a `level2.json` that writes the hyphen another way still yields one person rather than two. The file itself is not corrected, and the infix rule is not enforced ([#841](https://github.com/vdhamer/Photo-Club-Hub/issues/841))
- Corrected the name of the photo group in Veghel from "Fotogroep Zoomm" to "Fotogroep Zooomm" (nickname `fgZooomm`), as the group spells it itself, including in other clubs' remarks and in `root.level1.json`. It also got a new website link and remark. Fotoclub Zzzoom (Eersel) got a remark without a member count.

This build #4667 was made using Xcode 27.0 and was made available on the App Store.

---------------------------------------------------------------------------

### 3.0.1 (GitHub commit f7c6756, build 4666) 26-08-2026

USER-FACING

- Increased contrast of club names on Clubs screen ([#816](https://github.com/vdhamer/Photo-Club-Hub/issues/816))
- **One-time database reset on first launch of build 4666.** The stored data is wiped and reloaded from scratch, so the first launch after updating takes noticeably longer. Triggered by the `dataResetPending301b4666` key; the reason and the mechanism are in Photo Club Hub Data's own 3.0.1 release notes, not repeated here ([#810](https://github.com/vdhamer/Photo-Club-Hub/issues/810)).
- Revised versioning information in Settings app ([#814](https://github.com/vdhamer/Photo-Club-Hub/issues/814))
- Dutch and English wording for the "About this build" rows in the Settings app ([#814](https://github.com/vdhamer/Photo-Club-Hub/issues/814))
- Empty Clubs list now says the data still needs loading, instead of blaming the Settings toggles ([#821](https://github.com/vdhamer/Photo-Club-Hub/issues/821))
- Maps screen now explains an empty page, instead of leaving you with just "0 organizations" — including the case where all club and museum categories are switched off ([#821](https://github.com/vdhamer/Photo-Club-Hub/issues/821))
- Pull-to-refresh no longer briefly claims that nothing is loaded while it works — on Clubs, Maps and People alike, since all three share one empty-list explanation ([#821](https://github.com/vdhamer/Photo-Club-Hub/issues/821))
- People screen now explains an empty page, instead of leaving you with just "0 photographers" ([#821](https://github.com/vdhamer/Photo-Club-Hub/issues/821))
- Clubs, Maps and People show a spinner while the database is being filled for the first time, rather than an empty screen with no explanation ([#821](https://github.com/vdhamer/Photo-Club-Hub/issues/821))
- TODO: Refreshed some of the screenshots on App Store (Clubs tab changed somewhat)

STRUCTURAL

- Tested with macOS 26.6.2 (25G76) and on iOS 26.6.1 and SwiftLint 0.65.1  and Xcode 27 beta 6 (27A5252f)
- Cleaned up naming of User Defaults keys ([#820](https://github.com/vdhamer/Photo-Club-Hub/issues/820))
- Build stamps moved out of the Info.plist Xcode regenerates, into their own `BuildStamp.plist`, plus a test that catches a stamp that stops arriving ([#822](https://github.com/vdhamer/Photo-Club-Hub/issues/822))
- Archiving refuses a build number that already has a `b<number>` tag ([#818](https://github.com/vdhamer/Photo-Club-Hub/issues/818))
- Bug fix: build stamps in Settings fell back to placeholders after a rebuild ([#822](https://github.com/vdhamer/Photo-Club-Hub/issues/822))
- MapsView preview no longer starts a Level 1 load of the legacy `root.level1.json`. It renders the sample club it creates, so it is deterministic and offline. Required before this app can move off Data 3.0.1, the last release in which the per-level readers were public ([#825](https://github.com/vdhamer/Photo-Club-Hub/issues/825))

---------------------------------------------------------------------------

### 3.0.0 (GitHub commit b4b7617, build 4665) 18-08-2026

App Store users last received 2.10.0, so this release also delivers everything from 2.11.2 below,
which reached TestFlight only.

USER-FACING

* Jump to version 3.x related to introduction of stricter versioning rules and the creation of a reusable library package
* Settings app now accurately reports, for the copy you are actually running: app version and build number, when
  it was built, the source commit it came from, and the version of the Photo Club Hub Data library it
  was built against. All grouped under "About this build" ([#807](https://github.com/vdhamer/Photo-Club-Hub/issues/807))
* Bug fix: pulldown-to-refresh crash on various screens (known issue in 2.11.2 beta version)
* Bug fix: sometimes incorrectly displayed "orange "?" placeholder thumbnail (missing `@ObservedObject`)
* Updated screenshots in App Store (and in GitHub README)
* Renamed Maps Screen → Maps Tab (and two more) in Settings
* Bug fix: changed icon color of "Thumbnails" on Settings tab (very minor)

STRUCTURAL

* Built using v3.0.0 of the Photo Club Hub Data package, now pinned "up to next major". The library
  uses plain semantic versioning — its number is a compatibility contract — while an app version is a
  label for users; the two were aligned once at 3.0.0 and float apart from there.
* Every build stamps its git commit and build time into the app, so any install on any device can be
  traced back to the exact source it came from ([#808](https://github.com/vdhamer/Photo-Club-Hub/issues/808)).
* Archiving now refuses a working tree that is dirty or not pushed to origin, so a shipped build can
  always be tied to a commit that exists on GitHub ([#808](https://github.com/vdhamer/Photo-Club-Hub/issues/808)).
* New documentation file ReleaseProcess.md: the two-Mac split, version numbering, tag conventions, and what contributors should not touch ([#808](https://github.com/vdhamer/Photo-Club-Hub/issues/808)).
* Retired ReleaseTrainTest and AppVersion: app and library version numbers are no longer required to match.
* New utility scripts: `list-archives.sh` (which commit each kept archive came from) and `restore-workspace.sh`
- Tested with Xcode 27.0 beta 5 (27A5237l), iOS 27.0 beta 5 (24A5408d) and macOS 26.6.1 (25G76).
  Archived on the release Mac with Xcode 26.6, which is what this build was compiled with.

---------------------------------------------------------------------------

### 2.11.2 (GitHub commit 0001cae, build 4664) 03-08-2026 - prerelease version only

USER-FACING

* Bug fix: sometimes incorrectly displayed "orange "?" placeholder thumbnail (missing `@ObservedObject`)
* Updated screenshots in App Store (and in GitHub README)
* Renamed Maps Screen → Maps Tab (and two more) in Settings
* Bug fix: changed icon color of "Thumbnails" on Settings tab (very minor)

STRUCTURAL
* Tested with Xcode 27.0 beta 4 (27A5228h) and iOS 27.0 beta 4 (24A5390e)
* Script-based screenshot capture (allows more frequent screenshot updates)

This build #4664 was made using Xcode 27.0 beta. A next build is intended to go the App Store. But the next build was renamed to v3.0.0

---------------------------------------------------------------------------

### 2.10.0 (GitHub commit 2bcbbf9, build 4663) 20-07-2026

USER-FACING

* Top-level navigation between screens now uses Tabs (was: Buttons). 
* Tabs have new icons and new names:  Photographers > People, Members > Clubs, Organizations > Maps, Preferences > Settings.
* Detailed behavior of the Search bar has changed. Fixed: there were 2 search buttons under iOS 27.0 beta 1 (filed a bug report with Apple).
* First use of TipKit for onboarding new users.
* Fixed a visual glitch that sometimes showed up at the start of the Preview Screen.
* People screen: when using Search, only relevant (non-empty) clubs are shown.

README SCREEN

* Fixed typos in EN and NL versions and updates related to UI changes.
* Updated 4 screenshots in the Readme screen

STRUCTURAL

* Merging of 2627 and 1718 versions of [Filtered]MemberPortfoliosView into single source files.
* Renaming of filenames and symbols ending on 2626 to 2627 (iOS 27.0 betas are now available)
* Tested with MacOS 26.5.2, Xcode 27.0 beta (27A5218g), Xcode 26.6 (17F113), iOS 27.0 beta (24A5380g), iOS 26.5.2 and  SwiftLint 0.65
* Synchonized code with Photo Club Hub HTML
* Fixed missing CoreData import (gave warnings under Xcode 27.0)
* Fixed string catalog flaw regarding roles and status (incorrectly labeled "stale")
* Added missing uniqueness constraint
* Significantly increased number of tests
* JSON files used only for testing are no longer shipped inside the app
* Tests didn't support iOS 17 (was accidentally set to 18+)
* Filed a bug report (FB23527033) to Apple on Xcode (27 beta) Test Navigator. Not a big deal.
* Filed a bug report (FB23634536) to Apple on a bug in a TipKit macro
* Running automated testing has become more robust.
* For practical reasons we support iOS 17.5 (was 17.6) and newer. Not sure 17.5 works because that simulator fails on Xcode beta.
* Switched from manual updating of the LineCount.xlsx spreadsheet to a scripted version, countLines.sh (with help from Claude).

DOCUMENTATION MAINTENANCE

* Updated data model in README.md
* Updated screen shots within in-app Readme
* Translated GitHub README into README_NL.md
* Most screenshots in App Store updated.

This build #4663 was made using Xcode 26.6 and was submitted to the App Store.
Amount of code and data lines changed since previous release: 14,934 additions and 4,010 deletions across 467 files.

---------------------------------------------------------------------------

### 2.10.0 (GitHub commit 04488a0, build 4662) 12-07-2026

USER-FACING

* Top-level navigation between screens now uses Tabs (was: Buttons). 
* Tabs have new icons and new names:  Photographers > People, Members > Clubs, Organizations > Maps, Preferences > Settings.
* Detailed behavior of the Search bar has changed. Fixed: there were 2 search buttons under iOS 27.0 beta 1 (filed a bug report with Apple).
* First use of TipKit for onboarding new users.
* Fixed a visual glitch that sometimes showed up at the start of the Preview Screen.
* People screen: when using Search, only relevant (non-empty) clubs are shown.

README SCREEN

* Fixed typos in EN and NL versions and updates related to UI changes.
* TODO: updated 4 screenshots in the Readme screen <<<<<

STRUCTURAL

* Merging of 2627 and 1718 versions of [Filtered]MemberPortfoliosView into single source files.
* Renaming of filenames and symbols ending on 2626 to 2627 (iOS 27.0 betas are now available)
* Tested with MacOS 26.5.2, Xcode 27.0 beta (27A5218g), Xcode 26.6 (17F113), iOS 27.0 beta (24A5380g), iOS 26.5.2 and  SwiftLint 0.65
* Synchonized code with Photo Club Hub HTML
* Fixed missing CoreData import (gave warnings under Xcode 27.0)
* Fixed string catalog flaw regarding roles and status (incorrectly labeled "stale")
* Added missing uniqueness constraint
* Significantly increased number of tests
* JSON files used only for testing are no longer shipped inside the app
* Tests didn't support iOS 17 (was accidentally set to 18+)
* Filed a bug report (FB23527033) to Apple on Xcode (27 beta) Test Navigator. Not a big deal.
* Filed a bug report (FB23634536) to Apple on a bug in a TipKit macro
* Running automated testing has become more robust.
* For practical reasons we support iOS 17.5 (was 17.6) and newer. Not sure 17.5 works because that simulator fails on Xcode beta.
* Switched from manual updating of the LineCount.xlsx spreadsheet to a scripted version, countLines.sh (with help from Claude).

DOCUMENTATION MAINTENANCE

* Updated data model in README.md

This build #4662 was made using Xcode 26.6 RC 3. The next build is intended to go the App Store.
Amount of code and data lines changed since previous release: 1340 additions and 1255 deletions across 55 files.

---------------------------------------------------------------------------

### 2.9.3 (GitHub commit eb0baaf, build 4660) 14-05-2026

PREFERENCES SCREEN

* User can switch between seeing FeaturedImage and PhotographerImage in the thumbnails of club members.
* New titlebar on Preferences screen with options to discard changes and revert to factory defaults.
* Fixed bug (in b4658, not provided via App Store): Thumbnail toggle state for Photographers was incorrect.

MEMBERS SCREEN

* Thumbnails can show a portrait of the photographer (instead of a featured image) if available. See PREFERENCES.
* Fixed bug: title of screen on iOS 17 and iOS 18.
* Fixed bug: club officers ("bestuurslid", "other") didn't have a proper icon

PHOTOGRAPHERS SCREEN

* Clicking on image will toggle between portfolio/portrait if portrait is available
* Clicking on photographer's name takes you to photographer's personal website
* Clicking on image caption will bring you to portfolio in that club

README SCREEN

* Added a close button at top of the screen (for consistency with Preferences).
* Updated built-in readme text (including adding recently added featurres).
* Minor bug fixes (especially for iOS 17/18, updated Preferences screenshot).

CODE MAINTENANCE

* Fixed 1 test ("Parse TemplateMin.level2.json").
* Tested with iOS 26.5, MacOS 26.5 and Xcode 26.5 (17F42).
* Fixed GitHub merging issue (push and fetch stopped working from within Xcode).
* Sync code with Photo Club Hub HTML code.
* Refactoring ReadmeView and OrganizationView code to avoid having separate files for iOS 17/18 and iOS 26.

DATA MAINTENANCE

* Updated info for clubs fgDeGender and fgOirschot.
* Club fcBorgerOdoorn is no longer a member of the Dutch Fotobond. Don't know yet if they still exist as a club.
* Added a photography-only gallery in Amsterdam

DOCUMENTATION MAINTENANCE

* Fixed broken links in Level2_aanmaken_NL.md and updated Level2_creation_NL.md
* Updated documentation of Include feature (Level1_aanmaken_NL.md). No English translation yet.
* Updated Level2_aanmaken_NL.md
* Updated README.md

This build #4660 was made using Xcode 26.5 and is intended for distribution via the app store.
Amount of code and data lines changed since previous release: 4,996 additions and 3,160 deletions in 544 files.
GitHub's change statistics is too high - likely because multiple succesive changes to same file are counted double.

---------------------------------------------------------------------------

### 2.9.2 (GitHub commit acc336e, build 4657) 26-02-2026

ORGANIZATIONS SCREEN

* The XampleMin/XampleMax example clubs were renamed to TemplateMin/TemplateMax to stress what their role is.

PREFERENCES SCREEN

* Rename `Include test clubs` to `Include template clubs` (the file and club names changed).
* Shortened list of available highlight colors (hiding semi-translucent colors).

DATA MAINTENANCE

* The XampleMin/XampleMax JSON files are now renamed to TemplateMin/TemplateMax to stress their usage.
* Added new expertise tag for "Motorsport" (car and motorcycle racing).
* Removed fwgZienDoorzien club. It no longer exists although the website still does.
* Forced a data reset with `dataResetPending292b4657` (related to `TemplateMin/Max` and fcVeghel).
* Level 2 maintenance by fcVeghel.

CODE MAINTENANCE

* Fixed: crash if a required JSON file cannot be downloaded from GitHub. This can happen when data files are renamed.
* Removed UrlComponents.swift as it no longer used.
* Changed from using SemanticColorPicker v1.0 to v2.0.
* Tested with iOS 26.4 beta (23E5207p) and Xcode 26.3 and Xcode 26.4 beta 2 (17E5170d)

DOCUMENTATION MAINTENANCE

* The instruction .md files referencing XampleMin/Max now reference TemplateMin/TemplateMax.
* Updated `FotoclubHubIntro_NL.ppt` to introduce the nesting of Level 2 files.

This build #4657 was made using Xcode 26.3 and is intended for the App Store.
Amount of code and data lines changed since previous release: 476 additions and 441 deletions in 38 files.

---------------------------------------------------------------------------

### 2.9.1 (GitHub commit 749f85a, build 4656) 15-02-2026

ORGANIZATIONS SCREEN

* Screen was previously called "Clubs and Museums" or "Clubs en Musea".
* Preferences allow you to highlight club markers that are/aren't federated into the Dutch Fotobond.
* Screen title is now dynamic: it may read "Organizations", "Clubs", or "Museums" depending on the list's contents.
* Screen statistics changed to match title change.
* Fixed missing Wikipedia link (often visible for museums)

PHOTOGRAPHERS SCREEN

* Screen was previously called "Who's Who" or "Namenlijst".
* Count of visible photographers is shown at top of screen.

CODE MAINTENANCE

* Tested with SwiftLint 0.63.2, iOS 26.3, MacOS 26.3 and Xcode 26.3 RC1 (17C519)
* Fixed minor TODO item in Model.swift (carryover from release 2.9.0)
* Added first member to some empty clubs (containing just name of contact)

DATA MAINTENANCE

* Added "Studio" as newly supported expertise (for Feb 2026).
* Prepared for likely onboarding of club ffcShot71.
* Created initial Level 2 for fcGemert
* Added initial members list for fcVeghel
* Added a prospective member to fgDeGender
* Supported expertise tags have a new "dateAdded" field.
* Forced a data reset with `dataResetPending291b4656` (related to `TemplateMin/Max` and fcVeghel).

DOCUMENTATION

* Updated FotoclubHubIntro_NL.ppt to cover the Level1includeURL feature.

This build #4656 was made using Xcode 26.3 and is intended for the App Store.
Amount of code and data lines changed since previous release: 2,816 additions and 720 deletions in 65 files.

---------------------------------------------------------------------------

### 2.9.0 (GitHub commit 436e910, build 4655) 13-01-2026

PORTFOLIOS, CLUBS & MUSEUMS, WHO'S WHO SCREENS

* Minimize size of search bar when not searching (iOS 26 only).

PREFERENCES SCREEN

* New "Show template clubs" toggle (replaces a toggle in iOS Settings "Load test clubs").
* New "Show clubs" and "Show museums" toggles. These filter list of organizations and pins visible on maps.
* Changed section headers (minor).
* Taller Preferences window ("sheet") on iPad.

DATA MAINTENANCE

* Level 1 files (list of Clubs and Museums) can now have "Include" URLs that point to child Level 1 files.
* Moved clubs and museums from the `root.level1.json` file into a dozen shorter "Included" level1.json files.
* Added "Mobile" as a supported expertise for Jan 2026. It replaced temporary expertise "iPhone".
* Renamed `contactEmail` to `maintainerEmail` (in the JSON format, but also in internal CoreData database).
* Shortened "Persoonlijke Leden Afdeling Drenthe - Vechtdal" to "Persoonlijke Leden Drenthe - Vechtdal".
* Forced a data reset with `dataResetPending290b4655` (related to `persoonlijk03`).
* Prepared for likely onboarding of club fcVeghel.
* Added four more museums to the Fotografiska network: Berlin, Oslo (not open yet), , Shanghai, Tallinn. 
* Level 2 data update provided by fkGestel (Sint-Michelsgestel, NL).

CODE MAINTENANCE

* `PreferencesIcon` moved to a separate file (had identical code for pre-iOS26 and post-iOS26)
* Tested with SwiftLint 0.63.

PERFORMANCE

* Faster loading of fgWaalre (that club is special because it is still a mix of two ways to handle Portfolios).

DOCUMENTATION

* Updated data schema image in GitHub README.md.
* Updated Level2_aanmaken_NL.md.

This build #4655 was made using Xcode 26.2 and is intended for the App Store.
Amount of code and data lines changed since previous release: 5,636 additions and 663 deletions in 80 files.

---------------------------------------------------------------------------

### 2.8.8 (GitHub commit d6a09d9, build 4654) 22-12-25

CLUBS AND MUSEUMS SCREEN

* Added 10 clubs in Drenthe, a district of the Netherlands. They are so far at Level 1. Thanks to AJH.
* Renamed `IndividueelBO` to `Persoonlijk16` (to match Fotobond convention: "Persoonlijke leden" for non-club membership)
* Fixed smart scrolling of Clubs and Museums screen (iOS 26-related; bug was limited to iPhones)

PORTFOLIO SCREEN

* Data source is displayed again (but it still needs some more work).
* Added loader for members of `Persoonlijk03.level2.json` (but initial file has zero members).

DOCUMENTATION

* Added `GitHub_bestandsbeheer_NL` with procedure to submit file updates directly to the project's repository on  GitHub. It is uses `GitHub Desktop`. Contact us if you are awaiting `GitHub_filemanagement_EN`.

DATA MAINTENANCE

* Forced a data reset with `dataResetPending288b4654` (related to former members of fgDeGender).
* Removed former members of fcDeGender who don't have portfolios in the app (including PdW).
* Added portfolio's for 5 former members of fgDeGender (they disappeared after changed file locations).
* Added support for `Printing` Expertise tag (the tag for December 2025).
* Fixed link in level 1 file to level2 file for fgDeGender.
* Schema change around `FotobondNumber`.
* Added a dummy test file named `whiteboard.txt` for to allow testing of `GitHub_bestandsbeheer_NL`.
* Changed town for `Persoonlijk03.level2.json` from Hoogeveen to "Drenthe - Vechtdal"

CODE MAINTENANCE

* Synchronized code with Photo Club Hub HTML.
* Tested with Xcode 26.2 (17C52), MacOS 26.2 (25C56) and iOS 26.2 (23C55) and SwiftLint 0.62.2_1.
* Improved handling of Level2URL field.
* Split organization.swift into 4 source files.
* Fixed bug: OrganizationListView1718 was used instead of OrganizationListView2627 for iOS 26. Oops.
* Split organization.swift into 4 smaller files.

This build #4654 was made using Xcode 26.2 and is intended for the App Store.

---------------------------------------------------------------------------

### 2.8.7 (GitHub commit 09e9bcf, build 4653) 16-11-25

PRELUDE SCREEN (iOS v26 only)

* Alternative background images show up when you tap on the logo.
* Supports horizontal swiping (left/right) to view the alternative images.
* The Bayer matrix grid is now hidden when image is fully zoomed out.
* Added image-specific copyright messages. Text can be position in 9 spots.
* Added support for device's light and dark mode.

CODE MAINTENANCE

* Removed Viewmodel/Lists JSON files. There were for backwards compatibility.
* Tested with XCode 26.1.1 (17B100), and iOS 26.1 (23B86).

DOCUMENTATION

* Updated Level2_expertise texts (both Dutch and English versions).

This build #4653 was made using Xcode 26.1.1

---------------------------------------------------------------------------

### 2.8.6 (GitHub commit bf1c49f, build 4652) 08-11-25

CODE MAINTENANCE

* Tested with SwiftLint 0.62.2, XCode 26.1 (17B55), macOS 26.1 (25B74) and iOS 26.1 (23B77).
* Quick test of Memory Integrity Enforcement. Passed, but not sure that means anything unless you have a physical iPhone 17.

DATA MAINTENANCE

* Added "Sport" Expertise tag (for November 2025).
* Fixed fgWaalre.level2.json (/#anker become #anker).
* Fixed expiring FeaturedImage for member SB of IndividueelBO. Related to linking to an Instagram image.
* Removed 3rd Expertise for 2 members of fgDeGender.
* Forced a data reset at dataResetPending286b4652 (related to removing 2 expertise tags applied for fgDeGender).

DOCUMENTATION

* Major update to PhotoClubHubIntro_NL.ppt (in Dutch).
* Added technical documentation on reading in the FeaturedImage: FeaturedImagePipeline.md.
* FAQ_nl.md updated.

This build #4652 was made using Xcode 26.1 and was published in the App Store.

---------------------------------------------------------------------------

### 2.8.5 (GitHub commit 8a15801, build 4651) 23-10-25

WHO'S WHO SCREEN

* Fixed: the total count of expertises at bottom of screen was 1 off ("Too many expertises" was also counted).
* Changed footnote text at bottom of screen.
* Search bar autocapitalizes

PORTFOLIOS SCREEN

* Search bar autocapitalizes
* Cleaned up capitalization of member roles.

README SCREEN

* Text and screenshot updates to the Dutch language Readme text.
* Search function screenshot shown depends on iOS version (before/after introduction of Liquid Glass).
* Count of photo clubs is now dynamically generated rather than hard coded.

CODE MAINTENANCE

* Sync of code updates from Photo Club Hub HTML.
* Tested with Xcode 26.0.1 (17A400), Xcode 26.1 beta (17B5045g), and iOS 26.1 beta (23B5073a).
* Expertises are now classified as supported or temporary (was: supported or temporary)

DATA MAINTENANCE

* Added 6 photo clubs.
* Updated members and expertises for fgDeGender and IndividueelBO.
* Added "Nature" Expertise tag (for October 2025).
* Removed 2 members of fcBellusImago.
* Forced a data reset at dataResetPending285b4651 (related to removing members from fcBellusImago).

This build #4651 was made using Xcode 26.0.1 and is intended for release via the App Store.

---------------------------------------------------------------------------

### 2.8.4 (GitHub commit bc4dcb7, build 4650) 17-09-25

PRELUDE SCREEN

* Continue button converted to support Liquid Glass when run on iOS 26.0.

PORTFOLIOS SCREEN

* Fixed: fkGestel no longer repeats Sint-Michielsgestel twice.
* Support for club fkGestel.

CODE MAINTENANCE

* Tested with Xcode 26.0 (17A324), macOS 26.0 (25A354), iOS 18.7 (22H20), iOS 26.0 (23A341), SwiftLint 0.61.
* Prepare user interface files for additional Liquid Glass related changes (#606).
* Sync of code updates from Photo Club Hub HTML.
* Forced a data reset at dataResetPending284b4650 (related to extertise change in IndividueelBO).
* Added 7 tests about deciding whether Town gets appended to fullName in Organizaiton.fullNameTown.

CLUBS AND MUSEUMS SCREEN

* Improved layout of statistics shown at top of screen.

DATA MAINTENANCE

* Added members to club IndividueelBO.
* Support for club fkGestel.

This build #4650 was made using Xcode 26.0 and is intended for release via the App Store.

---------------------------------------------------------------------------

### 2.8.3 (GitHub commit c45aaea, build 4649) 29-08-25

Who's Who screen
* Fixed: 2 minor translation errors.

Prelude screen
* Button prepared for Liquid Glass style (on iOS 26). Not fully enabled yet (needs Xccode 26).

Setup screen
* New debug toggle in iOS Settings app (about CoreData merge conflicts).

Code Maintenance
* Fixed: club coordinates in Level2 files were incorrectly handled.
* Fixed: and club optional fields in Level2 files were ignored.
* Tested with Xcode 26 beta 7 (17A5305k), macOS 26 beta 8 (25A5349a), macOS 15.6.1, iOS 26 beta 8 (23A5330a/23A5324a).
* Made handling of expertise names fully case-insensitive to avoid duplicate records, and bad database content.
* Organization.contactEmail now only uses nil when no data is available (it could return "" instead)
* Fixed: Level2JsonReader now checks whether club is the right club using both fullName and town.
* Reduced complexity/length of readRootLevel2Json(NSManagedObjectContext:String:FileSelector)
* Fixed: testing problem due to use of random town name. Test still require moving data files into test module.

Data Maintenance
* Forced a data reset at dataResetPending283b4649 (related to Street-Art).
* Fixed a few lower-case Expertises in club IndividueelBO.
* Fixed nickname of FG deGender -> fgDeGender and FG Oirschot -> fgOirschot
* Added "Industrial heritage" (NL: "industrieel erfgoed") Expertise tag (for September 2025).
* Updated fgDeGender.level2.json file (in time for release of 2.8.3)

This build #4649 was made using Xcode 16.4 and is suitable for release to the App Store.

---------------------------------------------------------------------------

### 2.8.3 (GitHub commit c5245aa, build 4648) 17-08-25

Who's Who screen
* Fix: some Supported Expertises (in footnote #4 at bottom of Who's Who) incorrectly displayed as Temporary.
* Extra line in footnote #4 specifying how many of the Expertises are Supported (listed in root.level0.json).

Settings
* Fix: localization of "Data refresh pending" toggle

Code Maintenance
* Tested with macOS 26.0 (25A5338b), iOS 18.6.1, iOS 26 beta 6 (23A5318c)
* Code sync with Photo Club Hub HTML

This build #4648 was made using Xcode 26.0 build 5 and and therefore cannot be released via the App Store.

---------------------------------------------------------------------------

### 2.8.2 (GitHub commit ede2aa2, build 4647) 05-08-25

Who's Who screen
* Preventing the image captions from taking up too much space (Dynamic Type related).
* If there is no personal website, don't add a text line stating this.
* Only show birthdays if birthday is very soon (and the info was provided).

Code Maintenance
* Tested with macOS 15.6, iOS 26 beta (23A5297i)
* Code cleanup for dataResetPending

Data Maintenance
* Forced a datareset at dataResetPending282b4647 (related to fgOirschot changes).
* Added 2 clubs (cVerbeelding, wgIVNBest)
* Data update for club fgOirschot

This build #4647 was made using Xcode 16.4 and is intended for release via the App Store.

---------------------------------------------------------------------------

### 2.8.2 (GitHub commit 5c2a2ef, build 4646) 28-07-25

Portfolio screen
* By default clubs fgOirschot and IndividueelBO now show up. Previously only load when "loadTestClubs" setting enabled.

Code Maintenance
* Minor code fix in dataResetPending logic
* Tested with Xcode 26.0 beta 4 (17A5285i), iOS 26 beta (23A5297f)

Data Maintenance
* Forced a datareset at dataResetPending282b4646 (related to IndividueelBO, TemplateMax and TemplateMin town changes).
* Added data for member PdJ of fgDeGender.

Documentation
* Created a story in Dutch summarizing current project status (Nieuwsbrief_Aug_2025_app).

This build #4646 was made using Xcode 23.0 beta 4 and can thus only be used for beta testing.

---------------------------------------------------------------------------

### 2.8.1 (GitHub commit bc51dba, build 4645) 14-07-25

* Added "Theater" Expertise tag (for August 2025).

Portfolio screen
* User can filter on Expertise (in local language) using the Search bar.

Code Maintenance
* Tested with Xcode 26.0 beta 2 (17A5276g), iOS 26 beta (23A5287g)
* Fixed file name of IndividueelBOMembersProvider.swift.
* Removed obsolete UserData key dataResetPending280.
* Minor cleanups to unit Test code.
* More consistent use of the term "expertise tag".

Data Maintenance
* Update to membership list for IndividiueelBO.level2.json

Documentation
* Updated Level2_expertise_NL documentation.
* Created English language documentation: Level2_expertise_EN

This build #4645 was made using Xcode 16.4 and was released via the App Store.

---------------------------------------------------------------------------

### 2.8.0 (GitHub commit e70a9fe, build 4644) 07-07-25

Code Maintenance
* Changed message asking permission to access user's location (minor).

Data Maintenance
* Fixed spelling of a name MK in fgWaalre.
* Forced a datareset at dataResetPending280b4644 (related to member name fix).

This build #4644 was made using Xcode 16.4 was released via the App Store.

---------------------------------------------------------------------------

### 2.8.0 (GitHub commit cda6e56, build 4643) 06-07-25

Data Maintenance
* Added Pennings Foundation (Eindhoven) to the list of photo museums.
* Removed test Expertises "Aaa" and "Bbb" from fcEricamera.
* Added interim FeaturedImages for fcDenDungen (the club should select preferred images themselves).
* Added individueelBO as a placeholder for individual members of the Dutch national Fotobond.

Code Maintenance
* Cleaned up translation table (minor).
* Bug: "Too many expertises" could show up multiple times in UI Expertise list. Fixed, but also no longer shown at all.
* Bug: List of expertises often showed incorrect icons, due to no intermediate CoreData save().

Settings App
* Added a toggle (default is Off) to load the TemplateMin, TemplateMax, and (temp) IndividueelBO and fgOirschot clubs.
* Forced a datareset at dataResetPending280b4643 (related to new Settings switch).

This build #4643 was made using Xcode beta 2 (17A5241o) and can thus only be used for beta testing.

---------------------------------------------------------------------------

### 2.8.0 (GitHub commit 0d8cd34, build 4642) 28-06-25

Portfolio screen
* Bug fix: when a club hasn't provide a FeatauredImage yet, an orange question mark was shown instead of red disc.

Code Maintenance
* Tested with Xcode 26.0 (17A5241o), iOS 26 (23A5276e)

Data Maintenance
* replaced "keyword(s)" by "expertise(s)" in JSON files
* Triggered a forced data refresh when release 2.8.0 is first run (related to duplicate member in fgW)
* Temporarily disabled fgOirschot (awaiting more complete data)

This build #4642 was made using Xcode 16.4.

---------------------------------------------------------------------------

### 2.8.0 (GitHub commit 407e7cc, build 4641) 20-06-25

Code Maintenance
* Bug fix: Fotoclub Den Dungen is no longer displayed as "Fotoclub Den Dungen (Den Dungen)"
* Bug fix: display of GitHub URL and open source license type in iOS Settings app
* Turned localizeSortAndClip() into an initializer.
* Tested with Xcode 26.0 (17A5241e), iOS 26 (23A5260k)
* Added 2 new "recommended settings" present in Xcode 26 (17A5241e)
* Renamed database tables to transition terminology from Keywords to Expertises
* Code renaming to transition terminology from Keywords to Expertises

Data Maintenance
* Placeholder file for fcDenDungen (Den Dungen, NL)
* Added a new club Zien & Doorzien (Veghel, NL)

Documentation
* Filled out "accessibility nutrition labels" form for the App Store

This build #4641 was made using Xcode beta 1 (17A5241e) and can thus only be used for beta testing.

---------------------------------------------------------------------------

### 2.8.0 (GitHub commit c3e5229, build 4640) 09-06-25

Portfolio screen
* Display areas of expertise of club members.
* Fixed English translation of role "Other".

Readme screen
* Updated to mention new Expertise feature.
* Updated screenshot showing Search Bar.

Data Maintenance
* Added the new photography museum in Seoul (South Korea).

Code Maintenance
* Moved string translations for ReadmeView into dedicated file (was inconsistent).
* Removed more references in the code to Keyword (renamed to Expertise)

Documentation
* Updated FAQ_nl to reflect new Expertise terminology.
* Updated Readme_NL_2_8_0 & Readme_EN_2_8_0 to include Expertise feature.

This build #4640 was made using Xcode 16.4 and is intended for beta testing only

---------------------------------------------------------------------------

### 2.8.0 (GitHub commit 77ab4e2, build 4639) 04-06-25

Who's Who screen
* Keyword is renamed to Expertise
* Icon for Expertise changed from 🔑 to 🏵️ and 🪲

Code Maintenance
* Removed unused duplicate files
* Synchronized some of the code with Photo Club Hub HTML
* Moved some strings from one string catalog to another
* Tested with Xcode 16.4, SwiftLint 0.59.1, iOS 18.4.1, iOS 18.5 and macOS 15.5

Data Maintenance
* Added "Conceptual", "Bird", "Concert", "Multiple exposure" expertises.
* Updated membership list for fgDeGender and fgWaalre.
* Mentioned fkGestel in Level2_aanmaken_NL.md
* Updated usage text for expertises in root.level0.json
* Minor update to TemplateMin and TemplateMax demo files
* Added Level 2 for fgOirschot and fcEricamera

Documentation
* Updated dataModel.png in README.md
* New FAQ (in Dutch) Level2_expertise_NL.md

This build #4639 was made using Xcode 16.4 and is intended for beta testing only

---------------------------------------------------------------------------

### 2.7.3 (GitHub commit 65199f7, build 4638) 01-04-25

Code Maintenance
* Tested on Xcode 16.3, iOS 18.4, macOS 15.4, and visionOS 2.4.

Data Maintenance
* Change in membership for fgDeGender (BZ, PdW).
* Added images for fgDeGender based on Expo25.
* Added expertises for fgWaalre and fgDeGender members

This build #4638 was made using Xcode 16.3 and is intended for App Store distribution.

---------------------------------------------------------------------------

### 2.7.3 (GitHub commit 4985f44, build 4637) 26-03-25

Preferences screen
* Forced a data reset to clean up the content of the in-app database when 2.7.3 or higher is first run (JS of fgW related)

Who's Who screen
* added temp statistics about expertises near footer of Who's Who screen (for software testing)

Code Maintenance
* Aligned refreshFirstImage() code to make it more similar to Photo Club HTML code.
* Moved deleteAllCoreDataObjects() to a new file named Model.swift.
* Introduced use of Swift Testing framework for software unit testing.
* Tested on Xcode 16.3 RC (16E137), iOS 18.4 beta (24E241), macOS 15.3.1 and visionOS 2.4 beta (22O233).
* Removed .pptx files from GitHub repo to save space.
* Fixed typo in code, JSON files and README.md: isPropectiveMember -> isProspectiveMember.
* Added support for a new Level 2 club: fcBellusImago.

Data Maintenance
* Added fgDeVriendschap (near Sint-Oedenrode), Fotocollectief 2020 (Vught), 
* Fixed level2 url for fgDeGender in root.level1.json file (.com -> .nl).
* Updated TemplateMin.level1.json and TemplateMax.level1.json files.
* Updated admin role for fgWaalre.
* Added prospective members for fgDeGender.
* Updated membership data for fgWaalre.

Documentation
* Updated FAQ_nl.md
* Updated 

This build #4637 was made using Xcode 16.3

---------------------------------------------------------------------------

### 2.7.2 (GitHub commit 3a83a4f, build 4636) 10-02-25

Preferences screen
* Changed app default to "don't show former members".
* Forced a data reset to clean up the content of the in-app database when 2.7.2 or higher is first run

Code Maintenance
* Tested on iOS 18.3.1 and macOS 15.3.1
* Tested with SwiftLint 0.58.2
* Deleting the database content didn't cover 3 new tables (`Expertise`, `LocalizedExpertise`, `PhotographerExpertise`)

Data Maintenance
* Set Core Data debugging according to https://useyourloaf.com/blog/debugging-core-data/
* Updated membership of fgWaalre for 2025
* Added fcBrandevoort (in Helmond)
* Removed 2 clubs used only for demo purposes (they will hopefully show up again in the future)
* Updated club officer list for fgDeGender
* Changes status for MvA in TemplateMax file

This build #4636 was made using Xcode 16.2 and is intended for App Store distribution.

---------------------------------------------------------------------------

### 2.7.2 (GitHub commit 6ee4f43, build 4635) 29-01-25

Portfolios and Clubs-and-Museums screens
* Added two demo clubs (TemplateMin and TemplateMax) as examples for adding new clubs.

Preferences screen
* Bug fix: role "Other" didn't show up when filtering on club officers

Documentation
* Created 7-step instructions (Github Documentation directory) for creating a new `level2.json` file.

Code Maintenance
* Tested on iOS 18.3, and Xcode 16.2 and macOS 15.3
* Extended data model for expertise feature (and updated diagram in README.md on GitHub).
* Added documentation in README.md for expertise feature in Level 0 and Level 2 files.
* Automatically cleared any officer roles for a deceased member. Fatal error in debug version only.
* Removed remaining traces of e-mail and phone number support (feature disabled in 2.7.0 for privacy reasons).
* Moved isDeceased parameter into PhotographerOptionalFields struct.
* Moved the JSON files to a new directory with a simpler path.
* Added support for a contactEmail field for knowing who to contact if there is an issue with a Level2.json file.
* Migrated to String Catalogs for supporting multiple languages.

Data Maintenance
* Added AJ to fcBellusImago
* Updated fgDeGender (MW, ML, BZ)
* Created spreadsheet with timeline of former members of fgDeGender (precurser to updating fgDeGender.level2.json
* Added 10-ish former members to fgDeGender.level2.json
* Added a missing club fcAFCReusel
* Created empty collections in LR for former members of fgDeGender
* Updated fgWaalre (JJ)
* Created two demo Level 12 files: TemplateMin.level2.json and TemplateMax.level2.json
* Fixed broken link for ME of fgAnders (still don't have a real image though)

This build #4635 was made using Xcode 16.2 and is intended for TestFlight distribution.

---------------------------------------------------------------------------

### 2.7.1 (GitHub commit 675c26c, build 4634) 11-12-24

Working on a new standalone macOS app (see GitHub/vdhamer) that generates HTML membership lists for club web sites.
This version requires at least iOS version 17.6.

Who's Who screen
* Added support for a new role for club officers called "Other" (needed for fgDeGender).

Readme screen
* Updated Dutch and English versions of the text
* Fixed screen size on iPad under iOS 18 (using presentationSizing)
* Updated several screenshots
* Added "optional" to Level 1 example (although it hasn't been implemented yet)

Preferences screen
* Fixed screen size on iPad under iOS 18 (using presentationSizing)

Code Maintenance
* Added "optional:" keyword to level1.json files. Reason: easier to read and helps document the format.
* Consequence: users who don't want to or can't upgrade to newer versions get marginally reduced functionality.
* Tested on SwiftLint 0.57.1 and iOS 18.2 RC (22C150) and Xcode 16.2 beta (16C5023f) and macOS 15.1.1
* SwiftJSON imported as an external package. Preceding versions included it as a single Swift source file.
* Entered trader status (not a trader) in Apple App Store. And accepted new terms and conditions.
* Minor update to OrganizationType.swift (to stay in sync with Photo-Club-Hub-HTML).
* removed Organization parameter from Photographer.createFindUpdate() as it was used for debugging only.
* set LSMinimumSystemVersion to (macOS) 15.0.0 in case the app is run on a Mac.
* removed 7 source files that were no longer used
* renamed isScrollLocked to isMapScrollLocked in data model
* Level 2 support for photographerImage added. Not shown in the user interface yet.
* removed temproot.level1.json file (needed for beta testing build 4632/4633)
* Updates to README.md file for Github
* Updated data model screenshot using CoreData Model Editor 1.4.1.

Data Maintenance
* Added website for member WH in fgDeGender and added a few birthdays (not visible yet in user interface).
* Added 14 photo clubs in Brabant Oost (NL).
* Fixed web site URL for Collectief Brabant and Fotogroep Oirschot.
* Added examples of a remark to fgDeGender.level2.json file. Not needed, but nice if the file is used as a template.

This build #4634 was built using Xcode 16.2 and was distributed via the App Store.

---------------------------------------------------------------------------

### 2.7.0 (GitHub commit 663471b, build 4630) 11-08-24

Portfolios screen
* added Fotogroep de Gender portfolios
* Swipe down refreshes database content

Organizations screen
* Swipe down refreshes database content

Who's who screen
* Swipe down refreshes database content

Code Maintenance
* Tested on Xcode 16.1 beta 1 (16B5001e), iOS 18.1 beta 2 (22B5023e), VisionOS 2.0 beta 1 (22N5297g), macOS 14.6.1.
* Updated dataModel.png as used in README.md
* Renamed MemberPortfolio.obsolete to MemberPortfolio.removeMember
* Settings switch to manucally force one-time reloading of json files.
* One-time reloading is also triggered when 2.7.0 or higher is first installed (when creating the key in UserDefaults).
* Minor sync of changes in GitHub's SwiftyJson

Data Maintenance
* Fixed spelling in name of member HN in fgAnders.
* Added FV as former member to fgDeGender.level2.json

This build #4630 was built using Xcode 15.4 and is intended for App Store distribution.

---------------------------------------------------------------------------

### 2.7.0 (GitHub commit ca3d871, build 4629) 06-08-24

Data
* The membership data for fgDeGender, fgAnders and fcBellusImago are now read from level2.json data files.
* The level2 data for fgDeGender and fgWaalre is now complete (26 and 16 current members resp).
* The app can now load and store Dutch fotobond membership numbers.
* The app can't load and store e-mail addresses and phone numbers of photographers (Level2 files are not encrypted).
* Added MK to fgWaalre
* Added ability to store date on which a member joined a club

Maintenance
* Initial ability to read list of club members from a data file (`fgDeGender.level2.json`).
* The membership data for 2 Dutch photo clubs (fgAnders, fgDeGender) are now read from level2.json data files.
* Added a wikipedia link for the club fgDeGender. The link is mainly for demo/testing purposes.
* Tested on iOS 18.0 beta 4 (22A5316j), Xcode 16.0 beta 4 (16A5211f), macOS 14.6 and Vision Pro 2.0 beta 4 (22N5286g).
* Incorporated pull request regarding try/catch for level 2 JSON loading submitted by Nikolay Dobychin (aka codifyme).

This build #4629 was built using Xcode 16.0 beta 4. It can only be used for TestFlight users (because it is a beta).

---------------------------------------------------------------------------

### 2.6.3 (GitHub commit fbeb334, build 4628) 13-07-24

Portfolios screen
* Removed function to delete rows by swiping left.

Clubs and Museums screen
* Removed function to delete rows by swiping left.
* Fixed bug causing remarks about clubs and museums to be missing.
* Changed the Dutch text if no localized remarks are available.
* Added smart scrolling with optimization for iOS 18.
* Updated notes at bottom of screen.

Preferences screen
* Added button to Photo Club Hub section of Settings app for advanced settings.

Readme screen
* Removed text about deleting elements by swiping left and general cleanup.
* Changed the opening image (now shows 3 level as screenshots) and removed apple-in-glass image.

iOS Settings
* Minor text changes.
* Settings will allow you to always choose all supported languages (UIPrefersShowingLanguageSettings).

Maintenance
* Tested on iOS 18.0 beta 3 (22A5307f), Xcode 16.0 beta 3 (16A5202i) and Vision Pro 2.0 beta 3 (22N5277g).
* Updated README documentation on GitHub.

This build #4628 was made with Xcode 15.4 and was distributed via TestFlight and the App Store.

---------------------------------------------------------------------------

### 2.6.2 (GitHub commit 9e14585, build 4627) 30-06-24

Prelude screen
* Changed color ordering to match app icon colors

Portfolios screen
* Swiping down the top of the screen will now erase and reload stored data

Clubs and Museums screen
* Swiping down the top of the screen will now erase and reload stored data

Who's Who screen
* Swiping down the top of the screen will now erase and reload stored data

Settings App
* Added version/build info to app's settings
* Added debug toggles

App Store
* Fixed old app name on Dutch app store

Maintenance
* Tested on iOS 18.0 beta 2 (22A5297f), Xcode 16.0 beta 2 (16A5171r), Vision Pro 2.0 beta.
* Icon prepared for home screen dark and tinted mode.
* Updated FGW member list: former coach Hans Zoete has passed away.
* Reduced number of CoreData save() transactions.

This build #4627 was made with Xcode 16.0 beta 2 (16A5171r) and distributed via the App Store.

---------------------------------------------------------------------------

### 2.6.2 (GitHub commit 1536a1e, build 4625) 16-06-24

This is build #4625.

Clubs and Museums screen
* Changed icon by which an organization type (other than club or museum) is displayed on map. It shouldn't show up.

Maintenance
* Tested on iOS 18.0 beta 1, and Xcode 16.0 beta (16A5171c).
* Improved robustness of OrganizationType.getter (gave crash if value was somehow missing).
* Forced one-time reloading (from scratch) of CoreData information when release is 2.6.2 or higher.
* Changes to prepare for Swift 6 language mode (with its static data-race checking).
* Added "Manual loading" mode (compile-time setting) for testing.
* Removed some hard-coded member data for FGW club that was no longer needed.

This is build #4625 and was distributed to TestFlight users only.

---------------------------------------------------------------------------

### 2.6.2 (GitHub commit a815fbb, build 4624) 28-05-24

Maintenance
* Tested on iOS 17.5.1
* Enabled full Xcode concurrency checking. Required several code changes. In preparation of Swift 6.0.
* Cleaned up code around OrganizationType. That code contained a temporary hack.

This is build #4624 and was distributed to TestFlight users only.

---------------------------------------------------------------------------

### 2.6.2 (GitHub commit 4fe7568, build 4623) 20-05-24

Who's Who screen
* Cleaned up usage notes at the bottom of the screen.

Documentation
* Cleaned up level 1 description of README.md file on Github.
* Removed section on Privacy (because sensitive info and associated encryption have been removed).

Maintenance
* Added Photo Club Bernheeze to the list (`root.level1.json`).
* Tested on macOS 14,5 (23F79), Xcode 15.4 (15F31d), SwiftLint 0.55.1, iOS 17.5 and Vision Pro 1.2 beta 5 (21O5565d).
* Fixed a SwiftLint coding rule warning (function explicitly returning void).
* Removed encryption using `git-crypt`. Member list of FGW is now fetched directly (removed data like phone numbers).

This is build #4623 and was distributed to TestFlight users only.

---------------------------------------------------------------------------

### 2.6.1 (GitHub commit f4d89a9, build 4622) 28-04-24

Who's Who screen
* Cleaned up vertical smart scrolling (scrolling stops on item boundaries)
* Display horizontal scroll indicator where applicable
* Always show birthday and URL info (to get fixed vertical view size)

Maintenance
* Removed (broken) external URL for Hans Zoete.

This is build #4622, was released via TestFlight, and was released as v2.6.1 on the App Store.

---------------------------------------------------------------------------

### 2.6.0 (GitHub commit fe447b0, build 4619) 21-04-24

Who's Who screen
* Added vertical smart scrolling (scrolling stops on item boundaries)

Maintenance
* Major: the Fotogroep Waalre portfolios were no longer accessible. Fixed by regenerating them on my own server.
* Tested on Xcode 15.4 beta 1, iOS 17.5 beta 2 (21F5058e), visionOS 1.2 beta 2 (21O5565d)
* Fixed ability to directly build GitHub (FGWPrivateMemberURL2 was missing)

This is build #4621 and will be released (with build #4619 changes) as v2.6.0 via the Apple App Store.

---------------------------------------------------------------------------

### 2.5.7 (GitHub commit fcd8918, build 4619) 7-04-24

Portfolio screen
* Delete caused app to terminate (bug) when deleting last member of a club (id).
* Changed the icon shown while loading an image. It's a tortoise, generated using AI (DiffusionBee))

Clubs and Museums screen
* Deleting a club or museum now works. Deleting a club removes all members, but leaves them on the Who's Who screen.
* Updated instructions in footer (delete-related).

Who's Who screen
* Captions are now below each image.
* Deletion of photographers was disabled in previous releases.
* Deleting a photographer automatically deletes all associated memberships (cascade).
* Updated instructions in footer (delete_related).
* Changed the icon shown while loading an image. It's a tortoise, generated using AI (DiffusionBee))

Documentation
* Documented swipe-to-delete in GitHub readme.

This is build #4619 and was distributed to TestFlight users only.

---------------------------------------------------------------------------
### 2.5.6 (GitHub commit 74a487d, build 4618) 4-04-24

Readme screen
* Mentioned the Search Bar as one of the app's features (because it may be overlooked).

Who's Who screen
* Fixed layout bug (for photographers with a website link and multiple portfolios).
* Updated one of the thumbnails.
* More space between horizontal scrolling thumbnails.

Documentation
* Added the search bar to the EN and NL readme.pages files.
* Added the search bar to the GitHub README.md file.

Maintenance
* Renamed 2 source files used for WhoIsWho screen (for consistency with other views).
* Moved both Readme_XX_2_5_5.pages files to Documentation directory.
* Removed unneeded EN screenshots for readme. Reduces package size somewhat.
* Renamed OrganizationList.swift to RootLevel1JsonReader.swift (and updated some comment text).
* Renamed Photographer.photographerWebsite to website.
* Tested on the short-leved iOS/iPadOS 17.4.1 build 21E237

This is build #4618 and was released as v2.5.6 on the Apple App Store.

---------------------------------------------------------------------------
### 2.5.6 (GitHub commit b7f46f7, build 4617) 31-03-24

Clubs and Museums screen
* Added a Search bar for filtering organizations on name and town (at top of screen).
* Shows stats at top of screen ("77 organizations", "2 organizations (of 77)"
* Disable deletion of a individual organizations because it deleted them all. Bug had no lasting impact.

Who's Who screen
* Shows stats that match stats of Clubs and Museums screen

Documentation
* Fixed a layout problem in the layout of `README.md` text on GitHub (`detail`/`summary`).
* Added screenshots of all screens to `README.md` text on GitHub.
* Improved documentation of JSON file formats in `README.md`
* Cleanup of `ReleaseNotes.md` (for better Markdown compliance)

Maintenance
* Renamed `OrganizationList.json` to `root.level1.json` (OrganizationList.json is still supported)
* Improved error message if `root.level1.json` file not found
* Renamed `memberList` field in `level1.json` files to `level2URL`
* Updated Level 2 (HTML) file for Fotogroep Waalre (GvdK)
* Added a Dutch photo club (FC Den Dungen)
* Cleaned up string translation issues
* Tested on macOS 14.4.1

This is build #4617 and was sent out to Apple Testflight users only.

---------------------------------------------------------------------------
### 2.5.5 (GitHub commit cffe1e4, build 4616) 20-03-24

Clubs and Museums screen
* Remarks can now be shown in any language (previously: just English and Dutch).

Maintenance
* Tested on iOS/iPadOS 17.4.1, macOS 14.4, Xcode 14.3, VisionOS 1.1 beta 4.
* Added the Photo Elysée museum in Lausanne.
* Added two local photo clubs: Boxtel, De Fotoschouw.
* Added Dutch translations for remarks for all museums.
* Updated opening image of README on GitHub.

This is build #4616, and was submitted as release 2.5.5 on the Apple App Store.

---------------------------------------------------------------------------
### 2.5.4 (GitHub commit 769676c, build 4615) 02-03-24

Readme screen
* Many changes to the English and Dutch versions of the built-in Readme text.
* Added description of how to add a photo club or museum to the app.
* Created a .pages version of English and Dutch Readme screen for reviewing.

Portfolios screen
* performance improvement: fewer calls to WkWebView(): from once per thumbnail to once per screen.

Who's Who screen
* performance improvement: fewer calls to WkWebView(): from once per thumbnail to once per screen.

Maintenance
* Tested with iOS 17.4 RC, macOS 14.3, Xcode 14.3 RC, VisionOS 1.1 beta 4.
* Added Fotogroep Best as a Level 1 supported photo club.
* Fixed broken shields in GitHub README.md.
* Removed empty targets for testing and UI testing.
* Removed Version2Changes.md file (no longer being updated).

This is build #4615, and is available as release 2.5.4 on the Apple App Store.

---------------------------------------------------------------------------
### 2.5.3 (GitHub commit 83a9e0c, build 4613) 12-02-24

Clubs and Museums screen
* Removed member count for photo museums and clubs with no available member data
* Show wikipedia URL for museums (clickable "W" icon if link is available). Data comes from JSON file.
* Added some Dutch translations.
* Removed support for kvkNumber. It worked, but is Netherlands only, and not very relevant.
* Clubs are shown before Museums.

Readme screen
* Significant text updates. Stored ReleaseNotesEN.pages in git repository.

Maintenance
* Renamed PhotoClub table to Organization table (because it can now contain museums)
* Replaced musea -> museums in English text.
* Tested with with iOS 17.4 beta 2, macOS 14.3, Xcode 14.3 beta 2, VisionOS 1.1 beta
* Converted SwiftyJSON from package to file (as a temp workaround)
* Added basic info about dozens of nearby photo clubs (as an example, and for screenshots)
* Removed image property in OrganizationList.json. User can see an image of the building via the Wikipedia link.
* fgDeGender has a new chairman. This info doesn't come from a json file yet.
* Refreshed screenshots on Apple App Store

This is build #4614, and was published on the Apple App Store (with the changes in build #4613)

---------------------------------------------------------------------------
### 2.5.3 (GitHub commit 02e860a, build 4613) 19-01-24

Clubs and Museums screen
* Renamed screen from `Photo Clubs` to `Clubs` to save space (for future mode picker).
* Maps can display various photography museums (example: there are three in Manhattan, NYC).
* Additional photo clubs (and museums) are loaded from a data file (OrganizationList.json hosted on GitHub).
* A photoclub's (or museum)'s country is determined from its GPS coordinates. This handles localization: "Frankrijk" (NL) = "France" (EN).
* Town names are also translated if applicable: "Den Haag" (NL) = "The Hague" (EN).
* No footnote anymore about pull-to-refresh.
* Museums are rendered on maps using a special marker pin.
* Top of screen shows how long the list is (e.g. "25 items").
* Single line remark can be provided per club/museum. That text is localized if the translation is available.

Portfolios screen
* Name of towns are now shown in the correct language.
* Limited the font size of the footers in case the device's text display size was increased (in Settings).
* Removed the 3 Test Fotoclubs. They are now shown correctly as museums.

Readme screen
* Significant text updates and added new pictures. Removed section on data model. It's on GitHub readme.

Maintenance
* Tested with with iOS 17.2.1, macOS 14.2.1, GitCrypt 0.7.0.1, Xcode 14.2
* Centralized code for loading and of input data (file: `PhotoClubHubApp`).
* Updated data model picture in GitHub README.md file.
* .xcloc localization files are no longer included in the Photo Club Hub target (not used in bundle).

This is build #4613, and was sent out to Apple Testflight users only.

---------------------------------------------------------------------------
### 2.5.2 (GitHub commit 7cc0780, build 4610) 16-12-23

Photo Clubs screen
* User location is shown on map when user presses a new MapUserLocationButton() control.
* Map controls are hidden when map is locked. In version 2.5.0 they were disabled, but not hidden.

Maintenance
* Tested with with iOS 17.2, macOS 14.2, Xcode 14.1, and swiftlint 0.53.0 (there are issues with 0.54.0).
* Updated GitHub README.md and portfolios.jpg screenshot.
* Updated status of BdG and PvdH within FG de Gender
* Corrected URL Fotomuseum Den Haag
* Fixed compiler warning about compound uniqueness constraint not being SwiftData compatible (yet?)
* Added package dependency for SwiftyJSon 5.0.1
* Localized NSLocationWhenInUseUsageDescription from EN to NL
* Renamed source directories and file names named "Fotogroep Waalre" (old app name)

This is build #4610 in Apple's App Store.

---------------------------------------------------------------------------
### 2.5.1 (GitHub commit 51501f7, build 4608) 22-11-23

Photo Clubs screen
* Added Fotogroep Anders (Eindhoven), Bellus Imago (partial), and Fotogroep de Gender (partial).
* Bug fix: the 2nd map from top could initially be displayed at default coordinates (lots of ocean blue).
* Maps have a few new features like rotate, 3D, compas, and scale. For some you need to zoom in. For compas you need to rotate. 
* Markers on map show a camera icon.
* Markers on the map show name of the club if you select them (touch).
* Minor layout changes.

Readme screen
* Removed deprecated text about ability to vote for Roadmap features (has been disabled for a while).
* Fixed text that now iOS 17.0 (rather than 16.4) is required,

Maintenance
* Replaced deprecated API Map calls by newer SwiftUI MapKit equivalent. This fixed 3 compiler warnings.
* Tested with macOS 14.1.1, Xcode 15.1 Beta 3 and iOS 17.1.1.
* Completed English list of localizable strings (also for cases where no translation is necessary).
* Set ITSAppUsesNonExemptEncryption to false in info.plist (to automate answer to question during releasing).
    
This is build #4608 in Apple's App Store.

---------------------------------------------------------------------------
### 2.5.0 (GitHub commit beafb53, build 4603) 3-11-23

Portfolios screen
* Minor design changes (e.g. separator lines, footer text).
* Club names like "Photo Club Waalre (Waalre)" are now displayed as "Photo Club Waalre".

Photo Clubs screen
* Added Fotogroep De Gender (with a single test member) for testing. Drag down Photo Clubs screen to load this data.

Who's Who screen
* Shows high-resolution image per club a photographer is associated with.
* Each image has an overlay caption explaining how the photographer is associated with that club.
* Clicking on one of these images brings you to the complete set of images in that Portfolio.
* Club names like "Photo Club Waalre (Waalre)" are now displayed as "Photo Club Waalre".

Maintenance
* Requires iOS 17.0 or higher.
* Cleaned up logging and passing of PersonName structs.
* Upgraded and tested with macOS 14.1, Xcode 15.1 Beta 2 and iOS 17.1.
    
This is build #4603 in Apple's App Store.

---------------------------------------------------------------------------
### 2.4.2 (GitHub commit 3548647, build 4596) 13-09-23

Portfolio screen
* Fixed bug where users were incorrectly labeled "former member". This release is to fix this bug.

Readme screen
* Fixed a typo in Dutch language version

Maintenance
* Upgraded and tested with macOS 13.5.2, SwiftLint 0.52.4, Xcode 15.0 RC1
    
This is build #4596 in Apple's App Store.

---------------------------------------------------------------------------
### 2.4.1 (GitHub commit 2ee61a1, build 4594) 9-09-23

Portfolio screen
* Added a 2nd admin for FGWaalre

Who's Who screen
* Display name in "familyName, givenName infixName" format.
* Supports Dutch convention of sorting names like "Jan van Doesburg" under the D (Doesburg) rather than the V (van).
* A trick to avoid a mix between the old and new member name formats when migrating data from older releases.

Maintenance
* Updated screenshot used on GitHub readme
* Changed sorting of photo clugs from `priority: Int` to `pinned: Bool`.
* Upgraded and tested with iOS 17.0 beta 8 (21A5325a), XCode 14.0 beta 8.
* Replaced NSSortDescriptor by newer SortDescriptor (in ViewModel files).
* Renamed PhotogroepWaalreApp.swift file.
* Updated documentation on GitHub README.md to cover concurrency approach.
* Changed the name of the CoreData model to reflect the name change of the app.

This is build #4594 in Apple's App Store.

---------------------------------------------------------------------------
### 2.4.0 (GitHub commit 276c9f3, build 4593) 4-08-23

This is build #4593 in Apple's App Store
* Bumped version number to 2.4.0 because of the new app name.

Prelude screen
* Adapted logo to new app name, Photo Club Hub.

Portfolio screen
* Replaced images for former FGWaalre coach Theo van Waas
* Moved Bettina from member to ex-member of FGWaalre

Readme screen
* Changed app icon as shown in Readme screen and iOS home screen

Concurrency
* Used com.apple.CoreData.concurrencyDebug = 1 to find concurrence errors around Core Data
* All photoclub data is fetched on a background thread
* Fetching info about thumbnails moved from foreground to background thread

Maintenance
* Upgraded and tested with iOS 17.0 beta 4 (21A5291g), XCode 14.0 beta 5, Swift 5.9 and SwiftLint 0.52.3
* Removed fatalError() wherever possible from shipping code
* Changed GPS coordinates of Test Photo Club Rotterdam (the museum plans to move)
* Cleanup of model (schema) versions
    
In Apple's App Store, the release notes of 2.3.6 and 2.4.0 are combined.*

---------------------------------------------------------------------------
### 2.3.6 (GitHub commit 4ccc917, build 4591) 21-06-23

This is build #4591, which was _not_ released in Apple's App Store

* Changed user-visible app name to Photo Club Hub (NL: Fotoclub Hub)

Settings screen
* By default "Former members" are now shown. The user can change this behavior in the Preferences screen.

Readme screen
* Textual changes and a new figure

Maintenance
* Upgraded and tested with iOS 17.0 beta 1 (21A5248u), XCode 14.0 beta 1, Swift 5.9
* Temporarily set new ENABLE_USER_SCRIPT_SANDBOXING = NO (swiftlint reading non-swift files)
* Reduced priority of Fotogroepw Waalre from 3 to 1 to ensure basic alphabetical order
---------------------------------------------------------------------------
### 2.3.5 (GitHub commit 62a54b7, build 4590) 30-05-23

Photo Clubs screen
* Displays a help message in the (rare) case that there are zero clubs loaded

Roadmap screen
* Disabled the Roadmap Screen because the underlying third-party countAPI service is currently down

Readme screen
* preview of coming name change for the app

Maintenance
* Removed fopen() warnings when Metal initializes the first time the app is run
* Changed URL from vdhamer.com to www.vdhamer.com (invisible to user)
* Upgraded and tested with iOS 16.5, macOS 13.4, XCode 13.4.1 RC, Swift 5.8.1 and SwiftLint 0.52.2
    
This is build #4590 in Apple's App Store.

---------------------------------------------------------------------------
### 2.3.4 (GitHub commit 5c3e710, build 4589) 02-04-23

Readme screen
* Roadmap voting screen `Search` function now searches descriptions (new) and titles
* therefore, temporarily, using vdhamer/Roadmap package fork instead of /AvdLee/Roadmap
* repositioned multi-language image within Readme screen text

Maintenance
* Built/tested using XCode 14.3, Swift 5.8, iOS 16.4, and SwiftLint 0.51
* Build now requires iOS 16.4. Removed `if #available(iOS 16.4, *)` in two places in code.
* Cleaned all references to Preferences screen (was a mix of Settings and Preferences)
* Removed minor unused `anythingVisible` computed property.

This is build #4589 in Apple's App Store.
In Apple's App Store, the release notes of 2.3.3 and 2.3.4 are combined.

---------------------------------------------------------------------------
### 2.3.3 (GitHub commit 26092a4, build 4588) 25-03-23

Readme screen
* Bug fix: colors of status field of Roadmap items didn't get triggered in Dutch translation
* Updated the Readme text
* Added "macOS support" to the Roadmap questionnaire

Maintenance
* Disabled support (in App store) for running the iPad version on macOS (because Photo Clubs screen crashed)
* Fixed bug in AvdLee/Roadmap related to `statusTintColor` when status strings are localized 
* Built using XCode 14.3 RC and tested with iOS 16.4 RC
* Removed WebView.swift (dead code)
* Disabled support for running the iPad version on macOS (because Maps crashed in Photo Clubs screen)

This is build #4588 (didn't make it to Apple's App Store)

---------------------------------------------------------------------------
### 2.3.2 (GitHub commit ef445ca, build 4587) 19-03-23

Readme screen
* User can vote on possible enhancements within the app (Readme > Features and tips > Vote on roadmap items)
* Fixed section header layout on iPad

Maintenance
* Required iOS version is now 16.2 (was 16.0)
* Disabled support for running the iPad version on macOS (because Maps crashed in Photo Clubs screen)
* Added Roadmap package
* Updated GitHub README and associated screenshot for GitHub
* Tested against XCode 14.3 beta 3

This is build #4587 in Apple's App Store.

---------------------------------------------------------------------------
### 2.3.1 (GitHub commit 1793262, build 4586) 05-03-23

Portfolios screen
* Section headers on Portfolios page are now gray to attract less attention

Readme screen
* Removed Done button

Preferences screen
* Removed Done button

Maintenance
* Tested against XCode 14.3 beta 2 and Swift 5.8
* Fixed text localization issue
* Improved Readme.md text on GitHub

This is build #4586 in Apple's App Store.
In Apple's App Store, the release notes of 2.3.0 and 2.3.1 are combined.

---------------------------------------------------------------------------
### 2.3.0 (GitHub commit 8d35bd6, build 4585) 02-03-23

Portfolios screen
* List of portfolios is now grouped into sections, each representing a different photo club.
* Increased font size of photographer's name
* Show data source per photo club (in section footer)
* Loads 3 dummy photo clubs (named start with Test) at startup to demonstrate multi-club support.

Photo Clubs screen
* Removed section header (it was redundant)

Who's Who screen
* Temporarily added count of names at top of screen

Readme screen
* Converted to `bottom sheet`

Preferences screen
* Converted to `bottom sheet`

Maintenance
* Tested against XCode 14.3 beta 1
* Updated GitHub README file
* FGWPrivateMembersURL? files point to different site (and temporarily use http)
* "?" is now a supported placeholder when birthdate is unknown

This is build #4585 (didn't make it to Apple's App Store).

---------------------------------------------------------------------------
### 2.2.10 (GitHub commit 09212fb, build 4583) 06-02-23

Photo Clubs screen
* Fixed bug w.r.t. dark mode.
* Replaced "Number of photo clubs displayed at top of screen" by...
* Photo club name displayed as section header

This is build #4583 in Apple's App Store.
In Apple's App Store, the release notes of 2.2.10 and 2.2.9 are combined.

---------------------------------------------------------------------------
### 2.2.9 (GitHub commit 21a6cd6, build 4582) 05-02-23

Portfolios screen
* Small layout change to scrolling list (saves some horizontal space).
* Number of portfolios displayed at top of screen.

Photo Clubs screen
* Small layout change to scrolling list.
* Number of photo clubs displayed at top of screen.
* Updated the text at the botton of the screen.
* Fixed bug when multiple photo clubs have same name (locks were not independent).
* Made lock settings persistent.
* Added an extra Test photo club (Test Club, in The Hague, NL)

Maintenance
* Tested on iOS/iPadOS 16.3.
* Updated .gitignore file.

This is build #4582 (didn't make to Apple's App Store).

---------------------------------------------------------------------------
### 2.2.8 (GitHub commit 426c09c, build 4581) 22-01-23

Portfolios screen
* Changed misleading wording of a Dutch text (shown when the returned Portfolio list is empty).

Photo Clubs screen
* Software can now support multiple photo clubs that share the same name but are in a different town.
* There is now a 4th photo club to test/demo this (drag-down-to-refresh in Photo Clubs screen).

Individual Portfolio screens
* Portfolio title now includes name of the corresponding photo club (`photographer` @ `club>`).

Documentation
* Cleaned up the GitHub README.md by adding collapsible text blocks (HTML `summary`, `details`).

Maintainability
* Added a PhotoClubID struct.
* Hardcoded photographer info can now contain photograperWebsite URL.

This is build #4581 in Apple's App Store.

---------------------------------------------------------------------------
### 2.2.7 (GitHub commit 0130c45, build 4580) 01-01-23

Portfolios screen
* Thumbnails are now shown for former members (etc).
* Thumbnails fetch thumbnail versions of the images (instead of the larger images themselves).
* Thumbnails automatically show the latest image per portfolio (based on latest capture date).
* Spinning progress indicator while waiting for thumbnail response.

Maintainability
* Thumbnails are now read from a config.xml file per portfolio (instead of being hardcoded).
* Used Swift 5.7 Regex Builder (introduced in iOS 16, replacing older Regex api).
* Made parsing of the Fotogroep Waalre membership HTML file more robust.
* Logging message cleanup. Focus on which photo club. And ERROR in caps.

This is build #4580 in Apple's App Store.

---------------------------------------------------------------------------
### 2.2.6 (GitHub commit e763662, build 4579) 25-12-22

* Adapted for iOS 16.2, Swift 5.7, XCode 14.2,  and SwiftLint 0.50.3
* Converted to NavigationStack and replaced deprecated NavigationLink (new in iOS 16)

Prelude screen (formerly known as Animation screen)
* on iPad and large iPhones: user can return to Prelude screen from Portfolios screen via nav bar
* if you press outside the central image, there is a brief flash to confirm the Button press
* debug features available on devices with a keyboard (such as iPad with Magic Keyboard)
* pressing "d" toggles a debug panel with coordinates of last tap on central image
* pressing "c" toggles crosshairs to identify indicate exact location of center of screen

This is build #4579 in Apple's App Store.

---------------------------------------------------------------------------
### 2.2.5 (GitHub commit 6f40286, build 4578) 10-12-22

Who's who screen
* Extract date of birth from (extended) membership file for FGW instead of hardcoding this data
* Birthdays are now also shown for former members
* Renamed corresponding SwiftUI `view` to `WhoIsWho` to match screen label in UI

Portfolios screen
* Changed vice-chairman status for Fotogroep Waalre (for now GvS)

Refactoring
* Improved robustness of HTML parsing in FGWMembersProvider class
* Split file FGWMemberProvider into 2 files to make SwiftLint happy
* Extra param called `okToUseEncryptedFile` in `getFileAsString()`  for testing purposes
* Deleted unused source control branches

This is build #4578 in Apple's App Store.

---------------------------------------------------------------------------
### 2.2.4 (GitHub commit 15c87ab, build 4577) 2-12-22

* Updated README.md file (mainly architecture topics)

Portfolios screen
* Changed vice-chairman status for Fotogroep Waalre (BdG)
* Updated hardcoded thumbnails uses various Expo2022 images

Refactoring
* Minor: tweaked capitalization of titles
* Upgraded to SwiftLint 0.50.1
* Removed file DeviceOwnership.swift (it was not part of the build, but SwiftLint was checking it)

This is build #4577 in Apple's App Store.

---------------------------------------------------------------------------
### 2.2.3 (GitHub commit 9d1dfed, build 4576) 23-10-22

Release notes for 2.2.3 also contain 2.2.2 release notes

Portfolios screen
* Yellow question mark is no longer used (replaced by orange question mark stored internally) 

This is build #4576 in Apple's App Store.

---------------------------------------------------------------------------
### 2.2.2 (GitHub commit 2462bf9, build 4575) 23-10-22

Photo Clubs screen
* Switched from MapPin to MapMarker on map (MapPin deprecated in iOS16)
* Adapted icon representing photo clubs to match MapMarker

Portfolios screen
* Changed one image thumbnail (for CK)

Who's Who screen
* Cixed incorrect admin role of one member (CK)

Refactoring
* Renamed TestClubMembersProvider class
* Added comments on club loading in Fotogroep_Waalre_App
* Renamed insertSomeHardcodedMemberData() method
* Renamed latestImageURL in database and struct
* Converted WhatNew.txt to ReleaseNotes.md
* Built with Xcode 14.1

This is build #4575 that didn't end up in Apple's App Store (forgot to merge a branch).

---------------------------------------------------------------------------
### 2.2.1 (GitHub commit 71b3b84, build 4574) 09-10-22

Preferences screen
* Bug fix (iPad only): incorrect attachment point at top of screen. Cosmetic flaw.
* Readme screen
* Bug fix (iPad only): incorrect attachment point at top of screen. Cosmetic flaw.

This is build #4574 in Apple's App Store.

-------------------------------------------------------------------------
### 2.2.0 (GitHub commit c9f0d16, build 4573) 08-10-22

* Minimum required iOS version is now 16.0 (16.0 is available for iPhone, 16.x is expected soon for iPad).

Portfolios screen
* Displays a (temp hardcoded) thumbnail image per portfolio for all current members of the FGW club
* Increased font size (on iPad only) within the Portfolio list.
* If no recent image is available yet (e.g. ex-members), a stylised question mark is shown.
* While downloading the thumbnail, a sketch of an anxious-looking snail is shown (only visible if download takes a while).
* Incidentally, both the question-mark and the snail were generated using Stable Diffusion text-to-image software.
* The App Store videos and screenshots have been updated to reflect the new thumbnails.
* Changed vice-chairmanship for Fotogroep Waalre.

Photo Clubs screen
* Swipe-left to delete an unneeded photo club (usually not needed). FGW can be deleted, but will reappears on restart.
* Added a brief explanation at the bottom of the screen (about swiping and more).
* Renamed "Test Photo Club" (was "Nederlands Fotografie Museum", which is simply not a photo club).

Who's Who screen
* Extended list of birthdays (still hardcoded) to cover all current members of FGW.

Preferences screen
* Minor text change (single to double quotes)

This is build #4573 (but it was rejected Apple's App Store because the screenshots showed device bezels).

---------------------------------------------------------------------------
### 2.1.1 (GitHub commit 4974461, build 4381) 11-09-22

Bug fix
* Immediate crash running GitHub version (due to file name error). No impact on App Store version.

Refactoring
* Renamed a CoreData table from Member to MemberPortfolio
* Renamed various SwiftUI views (e.g. MemberListView > MemberPortfolioView)
* Upgraded to XCode 14 and swiftlint 0.49.1
* SwiftUI previews
* Now all Previews of all Views work again

This is build #4381 in Apple's App Store.

---------------------------------------------------------------------------
### 2.1.0 (GitHub commit a658b52, build 4379) 17-08-22

* Minimum required iOS version is 15.5

GitHub support
* Source code is publically available on [GitHub](https://GitHub.com/vdhamer/PhotoClubWaalre)
* Mechanism to secure some data of photo club members (GitHub related)
* New README.md for GitHub web site (it is not included in or used by the App itself)

Robustness
* added an extra save() when app goes to background state
* Linked loading of Fotogroep Waalre data to .onAppear of first view
* Disabled autocorrection on Search text
* removed unneeded SwiftUIEnvirontValue.png graphic from build
* Removed dedicated accessibility feature for one specific user
* Added .mp4 "App Preview" video to App Store

This is build #4379 in Apple's App Store.

---------------------------------------------------------------------------
### 2.0.10 (not on GitHub, build 4303) 1-06-22

* Fixed bug regarding updating of version/build info in iOS Settings (build script -> startup code)

Preferences screen
* added checking on Done button
* added animation and sound to 2 toggles.
* Minor text changes

This is build #4303 in Apple's App Store.

---------------------------------------------------------------------------
### 2.0.9 (not on GitHub, build 4299) 23-05-22

* Many text changes in embedded Dutch language ReadMe (and a few to the English version)

Animimation screen
* Return, Esc and Space keys all dismiss the Prelude screen (if you have a keyboard attached)
* Used @EnvironmentObject to distribute deviceOwnership

This is build #4299 in Apple's App Store/

---------------------------------------------------------------------------
### 2.0.8 (not on GitHub, build 4298) 09-05-22

Preferences screen
* simplified Preferences page, while adding toggle to show club officers
* bug fix: sort oder on Photographers page was reversed
* various minor user interface improvements
* app has been tested on an M1 Mac

Portfolio screen
* introduced the term "portfolio" in the User Interface and Readme page

Who's who screen
* renamed the "Photographer" page to "Who's who" and "About" page to "Readme"
* numerous text changes to Dutch and English versions of the Readme page
* dark mode version of app icon

This is build #4298 in Apple's App Store.

---------------------------------------------------------------------------
### 2.0.7 (not on GitHub, build 4294) 01-05-22

Preferences screen
* fixed: "former members" no longer includes external coaches

Portfolios screen (called Members at the time)
* text "Members" didn't fit in navigation view when scrolling upwards
* iPad only: shifted location of search field on Members page

Prelude screen
* more precise alignment of logo in Opening page
* minimized chance of user getting stuck in the opening Prelude screen
* Photo clubs screen
* changed order of photo clubs

Readme screen
* rewritten Readme page and added a Dutch language version
* added scroll bar to the Readme page (it's fairly long)

This is build #4294 in Apple's App Store.

---------------------------------------------------------------------------
### 2.0.6 (not on GitHub, build 3982) 03-04-22

* fixed top layout of Readme page on iPhones
* new [i] button and Readme page
* extended the list of items under Preferences
* user can decide to show or hide current members via the Preferences page
* Member page can show warnings/tips if the page is empty or contains duplicate names
* animation of lock icon on Photo Clubs page (with sound)
* other minor user interface improvements: smaller click target for photo club URL, Done button, "Current members", "incl."
* prevented largest DynamicType setting from causing WAALRE to wrap in Prelude animation

This is build #3982 in Apple's App Store.

---------------------------------------------------------------------------
### 2.0.5 (not on GitHub, build 3976) 24-03-22

* made opening Prelude screen more interactive
* higher resolution version of opening image
* minor user interface improvements: icon for Preferences, URL for photo clubs
* scrolling and panning of maps can be locked by toggling a lock/unlock icon

This is build #3976 in Apple's App Store.

---------------------------------------------------------------------------
### 2.0.4 (not on GitHub, build 3974) 13-03-22

* changed membership status icons and various other user interface improvements
* new opening Prelude screen showing App icon morphing into Bayer color filter array
* internal improvements: handling of special colors
* updated App Store screenshots (to do)

This is build #3974 in Apple's App Store.

---------------------------------------------------------------------------
### 2.0.3 (not on GitHub, build 3966) 29-01-22

* new Search feature to search the lists of names
* the web addresses of club-external websites are now displayed (when the info is available)
* minor user interface improvements: Preferences page size, lilac theme color for Photo Clubs
* added club-internal websites for two people as demo within the Easter egg
* internal improvements: SwiftUI previews, full set of localization comments, colors stored in Assets
* internal: removed test code for non-existent photo club "Old Vic" in Reykjavík

This is build #3966 in Apple's App Store.

---------------------------------------------------------------------------
### 2.0.2 (not on GitHub, build 3956) 20-01-22

* map supports panning.
* user interface refinements in icons and colors.
* highlights a person's name if app "guesses" this may be the device owner (based on device's name).
* bug fix: deceased members were not displayable (even with Preferences toggle set).
* Easter egg: pull-to-refresh the map page for basic demo of multi-club support. Swipe individual members left to delete.
* iOS Settings app now displays version and copyright information of the Photo Club Waalre app.
* App Store: fixed issue with some screenshots still showing the old version 1.x
* Internal improvements: schema migration (like firstName_ to givenName_).
* And member roles converted to enums for robustness.

This is build #3956 in Apple's App Store.

---------------------------------------------------------------------------
### 2.0.1 (not on GitHub, build 3566) 09-01-22

* Minor: moved documentation files out of target / bundle.
* Minor: changed accent colors in all List sections. Causes .accentcolor to turn gray when a page loses focus.
* Stopped showing URLs in website
* App name localized to system level preferences (but not to app-level preference)
* switched to using WKWebView to run JavaScipt-based website. Uses NavigationLink instead of Link.
* icons show role of members (instead of first letter) in Members screen
* moved lists of members / photoclubs / photographers to separate pages
* added entitlement for app background fetches (not working?)
* display home location of any supported photo club (with surrounding photo clubs) on a map
* added icons to Preferences popup
* added 3000 to build number to allow shipping as Fotogroep Waalre bundel

This is build #3566 in Apple's App Store.

---------------------------------------------------------------------------
### 2.0.0 (not on GitHub) 01-01-22

* First version using SwiftUI and CoreData.
* First version designed to support more than one photo club.

This is build #31, but it didn't reach Apple's' App Store, because app was too website-like.

---------------------------------------------------------------------------
