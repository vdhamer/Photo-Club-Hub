## Creating a level1.json file for a Fotobond region

This step-by-step guide describes how to create a list of clubs, for example for a geographic region.
The resulting file is intended to be read automatically by [Photo Club Hub](https://github.com/vdhamer/Photo-Club-Hub)
and [Photo Club Hub HTML](https://github.com/vdhamer/Photo-Club-Hub-HTML). This is why there are requirements regarding the format ("Level 1" JSON).
Separate instructions exist for adding lists of _club members_ ("Level 2" JSON). Level 2 data can be added at a later time.

> 🕚 Creating a Level 1 file with one or two clubs for the very first time will probably take about 1 hour.
> That time is needed to understand the approach and to figure out how to work with the required software.
> After that, adding and adjusting the data will only take minutes per club.

1. If you wish, make a local copy of the [TemplateMin.level1.json](https://github.com/vdhamer/Photo-Club-Hub/blob/main/JSON/TemplateMin.level1.json) ("Min") and
   [TemplateMax.level1.json](https://github.com/vdhamer/Photo-Club-Hub/blob/main/JSON/TemplateMax.level1.json) ("Max") example files.
   _Min_ contains the smallest possible example. _Max_ is an example with almost all available options. Following the Min and Max links gives a "download" button at the top right.

3. Make a **copy** of the [Max](https://github.com/vdhamer/Photo-Club-Hub/blob/main/JSON/TemplateMax.level1.json) file and give it an appropriate file name:
   - For holding the clubs in say Belgium you could decide to call it `clubsBE.level1.json`. Don't worry too much about scoping: you can split large files later.

   </br>

   > Tip: If you prefer, you can also start from the [Min](https://github.com/vdhamer/Photo-Club-Hub/blob/main/JSON/TemplateMin.level1.json) file instead of Max.
   > The [Min](https://github.com/vdhamer/Photo-Club-Hub/blob/main/JSON/TemplateMin.level1.json) file
   > shows what it looks like when almost all optional fields are missing.
   > This means that you have to add any extra fields yourself, for example by copying extra lines from Max.
   > Because JSON tends to be a very strict format, you may introduce errors in the extended file. Typical errors are about commas or mismatched brackets.
   > Don't worry too much about that now: step 8 explains how you can check your file for common problems.

4. Adjust the naming for each **club**: `town`, `fullName`, and `nickName`:
    > Tip: to edit the file, use for example [JSON Editor Online](https://jsoneditoronline.org).
    > That program is specifically designed to create and check so-called "JSON" text files.
    > As an alternative you can use a bare-bones editor such as [Windows NotePad](https://en.wikipedia.org/wiki/Notepad), [NotePad++](https://en.wikipedia.org/wiki/Notepad%2B%2B) or [Sublime Text](https://en.wikipedia.org/wiki/Sublime_Text).
    Avoid using word processors like Microsoft Word or Apple Pages. These use much fancier proprietary file formats (.docx and .pages) that cannot be read by these apps.

    - For the short name, `nickName`, avoid spaces and punctuation in the nickname: a nickname is used in Level 2 file names and in web addresses. So a nickname of "Photo Club Twinkle" will give problems down the road.
    In the Netherlands we abbreviate the word a club name starts with, because most names start with one of these:

        | Prefix | Club name starts with | Example |
        |---|---|---|
        | `fc` | Fotoclub, and also a photo collective | `fcDenDungen` |
        | `fg` | Fotogroep | `fgWaalre` |
        | `fk` | Fotokring | `fkHeemskerk` |
        | `fwg` | Fotowerkgroep | `fwgKiekNauw` |
        | `afc` | Amateur Fotoclub | `afcReusel` |
        | `afv` | AFV: Amateur Fotografen Vereniging | `afvVlaardingen` |
        | `afv` | AFV: Algemene Foto Vereniging | `afvSchagen` |

    Whether an article such as "De" or "Het" stays after the prefix is a judgment call per club: keep it where it helps (`afvDePollen`), drop it where it is noise (`fcSluiter` for "Fotoclub De Sluiter"). If none of the prefixes fits, use the club's own abbreviation (`AFO`, `OFKC`). You may want to do something similar for other languages.
    A nickname must be unique across all files. If another club already has the nickname you want, the club that was listed first keeps it, and yours gets its town added: `fcPositievenBeuningen` next to `fcPositieven`.
    - For `town`, use the place name as it is used locally, in the local language: `Köln` (not Cologne), `Hurdegaryp` (Frisian, not Hardegarijp), `Den Bosch`. Latin letters only, so `Tokyo`. The app shows the town translated into the user's language, computed from the coordinates. Together with `fullName` the town identifies the club, so don't change it lightly.

5. Adjust the location of the club (`coordinates`):
    - The coordinates are used to indicate the nominal location of a club on maps. This lets you discover clubs nearby. The app does _not_ work with a traditional street address.
    - The coordinates can look like e.g. 51.12345 and 5.67890 (so containing decimal dots; both numbers can be negative if needed).
    - You can read the coordinates from [maps.google.com](https://maps.google.com) by right-clicking the chosen address with your mouse.
    - We normally choose the location where the club meets or exhibits. If you don't want to disclose that, you can choose a well-known
    square, station or monument in the neighborhood. Or you can use fewer digits after the decimal point. This introduces a less precise location that is still roughly correct.
    - If you accidentally leave out `coordinates`, the club is shown at coordinates 0, 0. That is in the ocean off West Africa. You will then see a map in the app with nothing but blue ocean as the nearest island is still far away.
    </br>

    > Tip: You don't need to complete the full list of clubs in one go:
    > you can first add just 1 or 2 clubs to see whether everything goes well.
    > And then make the list more complete in a later version.

6. Preferably add a remark (`remark`).
    - The remark is meant to highlight something special about this club. It makes the information a bit more interesting to browse through. Practical information can be fine as well ("we meet at midnight each full moon").
      Avoid a standard sentence that applies to almost all clubs (avoid "we strive to take better photos" or "our meetings are very friendly").
    - One good choice is an activity that sets the club apart, such as a photo chain in which each member responds only to the previous member's photo.
      Other clubs sometimes read such remarks as a source of new ideas. A club's program pages are often a better source for this than its home page.
    - Keep the text to at most 120 characters per language. The app shows the remark on two lines, and cuts off a longer text. One idea per remark is often enough.
    - `remark` contains at least an English (EN) translation, but Dutch (NL) would be nice too. The iOS app automatically chooses the language to display based on the iOS settings.

7. Unless you are based in the Netherlands, "fotobondNumber" doesn't apply to you. The Fotobond is a national federation of amateur photo clubs.
   If you want to fill it in, see step #7 of the Level1_aanmaken_NL.md (the Dutch equivalent of this document).

8. This verification step is mainly useful if you do __not__ use [JSON Editor Online](https://jsoneditoronline.org).
    - With [JSON Editor Online](https://jsoneditoronline.org) no separate JSON check is needed.
      It continuously checks during entry whether the text complies with the JSON rules.
      This flags certain input errors immediately as a red warning, including the line number where the error was found.
    - To manually check a text file for this kind of error in this step, you can copy the entire content into [JSON Editor Online](https://jsoneditoronline.org).
        - JSON Editor Online finds the first error. After correction (which can be done within JSON Editor Online) it checks for a next error.
        - The JSON format is rather strict regarding commas, colons, opening/closing of brackets and quotation marks.
          That is why we recommend starting from an example file.
        - On the other hand, JSON is completely _not_ picky about the amount of spaces, tabs or new lines.
          Indenting the text is very useful for human readers, but the software analyzes the
          content entirely based on the punctuation mentioned. Example: the fragment
          ``` json
          "coordinates": {"latitude": 51.39184, "longitude": 5.46144}
          ```
          and
          ``` json
          "coordinates": {
             "latitude": 51.39184,
             "longitude": 5.46144
          }
          ```
          are equivalent as far as the software (and the JSON standard) is concerned.
    </br>

    > Tip: it is handy to put the clubs in alphabetical order of __town__ (municipality) in the Level 1 file:
    > that way it stands out if a club appears twice on the list or if a club is accidentally missing.

9. **Send** us the `level1.json` file you created. That may also be an interim version. We will try to respond within 24 hours.
    - Our role is to safeguard the _technical_ correctness and to offer help.
      We do not check whether the supplied club information itself is correct. Corrections and additions can always be made afterwards.
    - After a technical check, we place the file on a web server and arrange the integration with the app where needed.
      In the future there will (sooner or later) be the option to place a Level 1 file online at your own location.
      The app then finds the file at a fixed address. But the file can be updated "locally" without central involvement.

10. **Check** whether everything works as desired via the [Photo Club Hub](https://www.fotobond-brabantoost.nl/nieuws/fotoclub-hub-app/) iOS app.
Or via a web page generated by us that is reachable from [en/clubs](https://www.fcDeGender.nl/en/clubs).

## When a club may have stopped: the logbook

A club or museum that seems to have stopped shouldn't be deleted from the Level 1 file. It stays in the file, with a `logbook`: a list of short entries saying what was found, who found it and when.
The next person to look at the club starts with this set of notes.

Here is an (imaginary) example:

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

- Add a new entry at the **bottom** of the list. Only the order of the list counts, not the dates. Don't change or delete earlier entries: write a new entry instead, even to correct yourself.
- Every entry needs:
   - `date`: the day you write the entry, as `YYYY-MM-DD`.
   - `author`: your role, for example `list maintainer`, `club` or `afdeling contact`, or, if appropriate, your name. Keep in mind that the file is public.
   - `text`: in English, what you found and how sure you are. Late news is written as, for example, "Learned today that the club stopped in 2025".
- To hide the club, add a `"status"` to the entry that explains why:
   - `"inactive"` when a source confirms that it stopped, such as the club itself, the afdeling contact or a company register.
   - `"possiblyInactive"` when it looks stopped, but nobody has confirmed it yet.

   To show it again, add a later entry with `"status": "active"`. The last entry that has a `"status"` decides. Museums use the same values.
- `"rejected"` is for an organization that is out of scope, such as an art circle. It stays in the file so that nobody proposes it again, and is hidden unless a switch in Settings overrules this.
- A club that pauses its activities (we found such an example) is not inactive. Give it a dated `remark` instead, and leave it visible.
- `badWebsites` lists old website addresses that are no longer allowed as the club's website, for example one that a spammer has taken over. Put the club's current valid website, if known, in `website`.

## What about `level1URLIncludes`?

This chapter is mainly relevant for files with an "unwieldy" number of clubs:
it gives the option of splitting large Level 1 files into smaller files.

So, feel free to initially skip this little chapter about "include" files.

### How exactly does it work?

The previous chapter described how you can create a new file called, for example,
`name.level1.json`. But there are 2 open questions:

Q: How does the app actually know that the file `name.level1.json` needs to be loaded?

A: The app can discover this if there is _another_ file with a reference to the `name.level1.json` file.

Q: Can the file `name.level1.json` itself also contain references to other Level 1 files?

A: Yes. These other files can be regarded as an integral part ("include") of `name.level1.json`.

Both aspects use one and the same mechanism: every Level 1 file
can specify via `level1URLIncludes` that additional underlying Level 1 files must be loaded.
Only the very first (highest, `root.level1.json`) file is found via a fixed name and location (URL).
Let's go into this a little deeper now:

### Splitting Level 1 files

Here is an example of a file called `clubsNL.level1.json`.
It covers, directly or indirectly, the clubs in the Netherlands:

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

In this case it contains no individual clubs,
but only references to 2 underlying files: `clubsNL03.level1.json` and `clubsNL16.level1.json`.
It can be extended with more references.
When reading `clubsNL.level1.json`, the apps will check whether there are clubs directly in the file
(in this case not) and additionally read the two lower Level 1 files mentioned.

For the users of the app there is no difference between a `clubsNL.level1.json` file with 80 clubs
and a `clubsNL.level1.json` file with 2 references to files that together contain those 80 clubs.

The advantage of splitting is mainly organizational:
by splitting a long list of clubs into shorter sub-lists
you can clearly agree (and see via `maintainerEmail`) who maintains which sub-file.

### Finding all Level 1 files

In the example above, `clubsNL03.level1.json` is found via a reference from `clubsNL.level1.json` (clubs in the Netherlands).
In a similar way, `clubsNL.level1.json` could be found from a file called `clubs.level1.json` (clubs in all countries), but no such file exists yet.
Today `clubsNL.level1.json` is found directly from a file called `root_.level1.json`.
That file is the only level1.json that the software finds via a fixed name and location.
All other level1.json files are found via references.

### Summary of the Include mechanism

Starting from a fixed name such as `root.level1.json`, the apps read all relevant Level 1 files via references.
In this tree structure of files, in addition to a branch (`clubsNL.level1.json`) with Dutch clubs
you also find the branch (`museums.level1.json`) with international photography museums. Currently that looks like this:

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

Here `clubsNL.level1.json` in turn refers on to the regional divisions of the Dutch Fotobond.
The divisions contain the lists of `clubs` per division.

Note: this tree structure mainly serves to keep the input data manageable.
Currently the tree structure is not preserved during reading or shown to the user.

There are, by the way, temporarily two versions of the start file:
`root_.level1.json` (for new versions of the software) and `root.level1.json` for old versions of the software.

## Bonus information

### The `Level1.json` format
<details><summary>Details (click to expand)</summary></p>

- [JSON](https://en.wikipedia.org/wiki/JSON) is a very well-known standard in the IT world.
[Here](https://codebeautify.org/json-cheat-sheet) is a short explanation of JSON.
For our purpose it is probably sufficient to carefully follow the available example files:
[TemplateMax.level1.json](https://github.com/vdhamer/Photo-Club-Hub/blob/main/JSON/TemplateMax.level1.json) and
[TemplateMin.level1.json](https://github.com/vdhamer/Photo-Club-Hub/blob/main/JSON/TemplateMin.level1.json).

- All information between the brackets in the `optional: { }` part of the file may be omitted.
That is not a JSON convention, but a choice within this app.
These are therefore fields that you can add later, for example once the required data has been collected.
</details></p>


### Input fields about clubs
<details><summary>Details (click to expand)</summary></p>

- A detailed English description of all supported fields in a 'level1.json' file can be found in the [README.md](https://github.com/vdhamer/Photo-Club-Hub/blob/main/.github/README.md#level-1-adding-clubs) file.
It is often practical to start from an existing Level 1 such as [this real one](https://github.com/vdhamer/Photo-Club-Hub/blob/main/JSON/clubsNL16.level1.json)
or [this schematic one](https://github.com/vdhamer/Photo-Club-Hub/blob/main/JSON/TemplateMax.level1.json) example.

- All fields that describe an individual photo club under `clubs:` in a Level 1 file also appear in the `club:` part at the top of a Level 2 file. The fields are described in somewhat more detail in [that documentation](https://github.com/vdhamer/Photo-Club-Hub/blob/main/Photo%20Club%20Hub/Documentation/Level2_creation_EN.md).

- Regarding the most important fields about Clubs:
   - `level1Header` describes the file itself.
      - `level1URL` is the web address of the master version of this document (presumably on GitHub).
      - `level1URLIncludes` can contain a list of [subordinate](https://github.com/vdhamer/Photo-Club-Hub/blob/main/Photo%20Club%20Hub/Documentation/Level1_creation_EN.md#what-about-level1urlincludes) Level 1 files to be read.
      - `maintainerEmail` is the contact person for problems with this file.
   - `clubs` contains a list of photo clubs. This is merged with any clubs found via `level1URLIncludes`. The individual members within a division are treated as an extra club by the app (with `fotobondNumber` 1600 for e.g. division 16).
      - `idPlus` is the identification of a club. `town` and `fullName` together must be unique. `nickName` must also be unique and preferably have a format such as "fcMyClub" (Fotoclub) or "fgMyClub" (Fotogroep) for the Netherlands; step 4 lists all prefixes.
      - `coordinates` are the longitude and latitude of where the club meets or exhibits (format: 51.53557 resp. 5.62722, but less precision is allowed too - more makes no sense).
      - `optional`
         - `website` contains the address of an existing website of the club.
         - `wikipedia` contains a web address in Wikipedia, but will almost never occur for clubs (unlike museums).
         - `level2URL` contains the web address of the level2.json file with member list information for this club.
         - `remark` contains a single sentence (in Dutch and English) with something important or distinctive about the club. Preferably nothing that would apply to many clubs: people can read that themselves via the website.
         - `maintainerEmail` of the Level 2 file. Because the same data is also in the club's Level 2 file, filling it in here is not important.
         - `nlSpecific` contains information that only has meaning for Dutch clubs
            - `fotobondNumber` is the Fotobond number (e.g. 1641) of a club that is affiliated with the Fotobond. For Dutch clubs that are no longer affiliated with the Fotobond, the `fotobondNumber` line should be left out. This allows the app to know whether a club is currently a member of the Fotobond.
         - `luSpecific` contains information that only has meaning for clubs in Luxembourg
            - `flpaMember` is `true` for a club that is affiliated with the FLPA (Fédération Luxembourgeoise de la Photographie Artistique). The FLPA has no club numbers, so this is a yes/no field. For a club that is not affiliated, leave the line out. The apps do not used the field yet, but it is used to generate the Review webpage for Luxembourg.
         - `badWebsites` and `logbook` record addresses that are not allowed for the `website` field. Example: a club that may have stopped. See [the logbook](#when-a-club-may-have-stopped-the-logbook).
         - `isTemplate` marks the imaginary example clubs and museums in the Template files. The apps hide these unless a special setting explicitly asks for them. The key only works in files whose name starts with Template. Elsewhere, such as in a copy of a Template file, it is ignored.
   - `museums` contains a list of museums with a notable photography collection.
For the Netherlands, photo clubs and photo museums are stored in separate files,
so you will not find museums in files about Dutch photo clubs.
Museums are further explained in the English [README.md](https://github.com/vdhamer/Photo-Club-Hub/blob/main/.github/README.md) document.

</details></p>

### More about JSON Editor Online
<details><summary>Details (click to expand)</summary></p>

- At the top of the screen there is something about "signing in" and "pricing".
  For our purpose you can ignore that: the free version is more than enough.
  The site does almost everything without registering. That again saves you having to remember an extra password.

- The site shows a left and a right panel. Those two panels can contain different files (e.g. an example file and a new file). There are buttons to copy the content of one panel to the other. You can use this to view the same JSON content in 2 different ways at the same time. Or to make a copy and use that copy to make your changes in.

- In JSON, the __order__ of the elements within a `[ ]` pair (=list) or a `{ }` pair (=composition) is ignored. So when comparing 2 versions of a file in [JSON Editor Online](https://jsoneditoronline.org), a difference in order will __not__ be interpreted as a difference in content.

- It is risky to blindly let JSON Editor Online repair detected errors ("Autorepair"). This often fixes the error message, but often not in the correct way. In due course we will solve this (via JSON Schema).

- Users of the Apple Safari browser (macOS, iPad) who find the available horizontal screen space tight can remove the advertising on the right-hand edge.
This is done via the Safari [Hide distracting items](https://support.apple.com/en-us/guide/safari/ibrwb68cc4bf/mac) function. Users of a large screen will need this less. But laptops, for example, have smaller screens.
</details></p>

### Can it be made simpler?
<details><summary>Details (click to expand)</summary></p>

This is an important point: we want to keep the threshold for a club to participate as low as possible.
But there are 3 complications in this specific case.

First, we currently do not have the manpower. The tax authorities do manage to have ordinary citizens fill in
data that is subsequently processed automatically ("we can't make it any easier for you").
A whole team works at the tax authorities on their Web app.

Second, we are wary of solutions that require an extra password.
A person already needs so many passwords, logging in means extra steps, and those steps often lead to problems.
For example because the password has been lost, or because the password has to be changed, or has to be shared by 2 people.
So there too we want to reuse existing technology that clubs already often use (e.g. a WordPress website).

Third, we want to avoid costs being incurred. Costs cause organizational hassle ("can't it be done cheaper").

We certainly do not rule out future simplifications. But this does require clever ideas, and the expertise and energy to carry them out.
</details></p>
