## Glossary

This page fixes what the words used for Photo Club Hub concepts mean, in English and in Dutch.
It is the one place where a term is defined: other documents, release notes and code comments link here instead of
explaining the term again.

The data model fixes names, but not what a reader should understand by them. "Rejected" is a precise status value,
yet it tells a reader nothing until someone explains it. Translations need the same anchor: the app, the website and
the review pages should all use one agreed Dutch term per concept.

### What an entry holds

Each topic has one table, with one row per defined term, so the whole glossary stays short enough to print.

- **Term:** the word as readers meet it. The broader term it belongs to follows in italics, for example
  *Out of scope (status)*, and a parent comes before its parts. Each term carries an invisible anchor, so other
  documents can link to it (for example `Glossary.md#out-of-scope`).
- **Meaning:** at most 15 words, in plain language. A term that needs more is probably two concepts. A nearby term
  that means something else gets a short closing sentence: "Not: Inactive."
- **Dutch:** the agreed Dutch term, as used in the app and on the website.
- **JSON:** the key or value a maintainer types into a JSON file, where there is one.
- **Swift:** the name in the code, where there is one. A parent row names the type (`OrganizationStatus`), and its
  parts give only the case (`.active`). Both columns are filled in on every row, so a mismatch between the two names
  is visible side by side.

### Adding terms

The list below is a starting point, not a complete list. Add a term when a document, a release note or a
conversation needs it explained. Only concepts belong here, not plumbing: a reader should meet the term in the app,
on the website, in a JSON file or in a maintainer guide.

New terms go into the "Still to define" list of their topic. Once a term has a definition, it moves out of that list
and into the topic's table, in the topic's logical order.

## Terms

### Organization

| Term | Meaning | Dutch | JSON | Swift |
|---|---|---|---|---|
| <a id="organization-status"></a>Organization status | Maintainers' verdict on a club or museum: active, inactive, possibly inactive or out of scope. Not: Member status. | status | `"status"` of a `"logbook"` entry; the last one decides | `OrganizationStatus` |
| <a id="active"></a>Active *(status)* | A club or museum that is running, or has no log entry saying otherwise. A paused club stays active. | actief | `"active"`, or none | `.active` |
| <a id="inactive"></a>Inactive *(status)* | A club or museum that we are convinced has stopped, usually confirmed by a source. Not: Possibly inactive, or Inactive (trait). | niet meer actief | `"inactive"` | `.inactive` |
| <a id="possibly-inactive"></a>Possibly inactive *(status)* | A club or museum with clear signs that it may have stopped, but no confirmation. Not: Inactive. | mogelijk niet meer actief | `"possiblyInactive"` | `.possiblyInactive` |
| <a id="out-of-scope"></a>Out of scope *(status)* | A club or museum the maintainers decided to exclude, such as an art circle. Not: Inactive. | buiten scope | `"rejected"` | `.rejected` |
| <a id="in-scope"></a>In scope *(status)* | Any status but out of scope: accepted by the maintainers, whether running or not. Not: Active. | – (never shown to users) | – | `Organization.inScopePredicate` |
| <a id="organization-trait"></a>Organization trait | One of four groups a Settings switch shows: standard, inactive, template, out of scope. A club or museum shows if any of its traits is on. | – (never shown to users) | – (derived from status and `"isTemplate"`) | `OrganizationTrait` |
| <a id="standard"></a>Standard *(trait)* | An active club or museum that is not a template: shown by default. Not: Active. | standaard | – (derived) | `.standard` |
| <a id="inactive-trait"></a>Inactive *(trait)* | A club or museum that is inactive or possibly inactive. Not: Inactive (status). | inactief | – (derived) | `.inactive` |
| <a id="template"></a>Template *(trait)* | An imaginary club or museum: an example for people who edit the data files. | template | `"isTemplate": true`, only in files named `Template…` | `.template` |

#### Still to define

- Organization
- Club
- Museum (includes photo galleries)
- Town
- Full name
- Nickname
- Pin (map location)
- Remark
- Website
- Bad website
- Log entry (logbook)

### Member and photographer

| Term | Meaning | Dutch | JSON | Swift |
|---|---|---|---|---|
| <a id="photographer"></a>Photographer | A person in the data, listed once, however many clubs they belong to. | fotograaf | `name` of a member entry | `Photographer` |
| <a id="member"></a>Member | One photographer's membership of one club, with its own portfolio, roles and status. Not: Photographer. | lid | an entry in `"members"` | `MemberPortfolio` |

#### Still to define

- Membership
- Member portfolio
- Former member
- Deceased
- Prospective member
- Honorary member
- Mentor (coach)
- Chairman
- Vice-chairman
- Secretary
- Treasurer
- Admin
- Other role
- Featured image
- Photographer image

### Expertise

- Expertise
- Expertise tag
- Supported expertise
- Unsupported expertise

### Data file and loading

- Level 0
- Level 1
- Level 2
- Level 3
- Include
- Root file (`root_`)
- Live copy and bundled copy (fallback)
- Data reset
- Pull-to-refresh
- Obsolete (record no longer in the data)

### Fotobond and person involved

- Fotobond
- Afdeling
- Fotobond number
- List maintainer
- Afdeling contact
- Club contact

### App and website

| Term | Meaning | Dutch | JSON | Swift |
|---|---|---|---|---|
| <a id="people-tab"></a>People tab | The tab listing photographers; "people" is not a separate concept. | Personen | – | – |

#### Still to define

- Photo Club Hub (Fotoclub Hub)
- Photo Club Hub HTML
- Tab and screen
- Maps tab
- Clubs tab
- Settings tab
- Expertise page
- Club page
- Review page
