# CLAUDE.md

Guidance for AI coding assistants (e.g. Claude Code) working in this repository.

Project-wide work lives in a fourth repo, [Photo-Club-Hub-Project](https://github.com/vdhamer/Photo-Club-Hub-Project):
non-code tickets (written `Project#N`), the roadmap and its `scripts/roadmap/`, and the dashboard (Discussion #14).

## Dependency on Photo Club Hub Data

The CoreData model, JSON loaders, and club `MembersProvider`s live in the
[Photo Club Hub Data](https://github.com/vdhamer/Photo-Club-Hub-Data) package, consumed as a
**remote** SwiftPM dependency pinned `upToNextMajorVersion` from 3.0.0 (#809, #808). Package changes
therefore reach this app only after a tag and a resolve, and `Package.resolved` records the exact
version and revision every release was built against.

The app is opened as `Photo Club Hub.xcodeproj`, **without a workspace**. Workspaces were used for a
while and dropped, in this repo and in Photo-Club-Hub-HTML: with both a project and a workspace level,
edits too easily land at the wrong one. Package changes reach the app through a tag and a resolve.

When the remote package cannot be fetched (e.g. GitHub unreachable), the stopgap is a **SwiftPM
mirror**, the same in both apps: a file at
`Photo Club Hub.xcodeproj/project.xcworkspace/xcshareddata/swiftpm/configuration/mirrors.json`
that redirects the package URL to a local clone:

```json
{"object":[{"mirror":"<absolute path to the Photo-Club-Hub-Data clone>",
            "original":"https://github.com/vdhamer/Photo-Club-Hub-Data"}],"version":1}
```

Xcode and `xcodebuild` then resolve from the clone's git history and check out the commit pinned in
`Package.resolved`, so the build is the exact pinned version. The clone's working tree is ignored:
uncommitted edits and untagged commits do not reach the app, and a new package version still needs a
tag (locally, until it can be pushed). The file holds an absolute path on one Mac, so it must never be
committed. `.gitignore` has no entry for it while no mirror is in use: add one when creating the file.
Delete the file as soon as the remote works again, together with that `.gitignore` entry,
resolve package versions, and check that `Package.resolved` is unchanged.

A temporary workspace that adds the local package was used for this before, and is no longer the
stopgap: it builds the package's working tree rather than the pinned tag, rewrites the package repo's
own `Package.resolved`, and brings back the project-versus-workspace confusion described above.

Do **not** use *Add Package Dependencies ▸ Add Local…*: that writes an `XCLocalSwiftPackageReference`
into `project.pbxproj`, reverting #809 and silently putting untagged package code into release builds.

## Version numbers

The app's `MARKETING_VERSION` is a **label for users**. What a bump means is the maintainer's call;
it is not coupled to the package's number and no test asserts a relationship.
`CURRENT_PROJECT_VERSION` is the build number: it counts archives that reached Apple, many of which
stop at TestFlight, and App Store Connect enforces that it rises.

The Data package's version is the opposite — a **contract**, in plain semantic versioning, with MAJOR
reserved for changes that break consumers. This app pins `upToNextMajorVersion` from 3.0.0, so a
breaking package release can never arrive unasked: raising the floor is a deliberate edit here and in
Photo-Club-Hub-HTML.

The two were aligned at 3.0.0 once, when the old "release train" — three repos sharing a version
prefix, with the compatibility boundary at the second position — was dropped in favour of ordinary
semver. **They float apart from then on**; matching numbers prove nothing and are not maintained.
Full description in `Photo Club Hub/Documentation/ReleaseProcess.md`; the reasoning is in #808.

## What each tab shows

Check this before writing release notes, App Store text or anything else that tells users where data appears.
The four tabs list different kinds of records, so a data change can show up on one tab and not on another.

- **Maps** lists organizations: every club and every museum, filtered by the Settings toggles for clubs and
  museums and by the four organization toggles, for standard, inactive, template and out-of-scope (status
  `rejected`) organizations (`organizationPredicate`, through `organizationTraits`; #891, #900, #914). An organization
  shows if at least one of its traits is switched on. So by default every active, non-template club with a Level 1
  record appears, whether or not it also has Level 2 data; this is the only tab that shows clubs without members.
  Inactive, template and out-of-scope organizations are hidden by default, each until its own toggle is on; the
  out-of-scope toggle is meant for maintainers checking records they decided don't belong in the app. A template that
  is also out of scope (the Outlaws) shows with either of its two toggles.
- **Clubs** fetches member portfolios that pass the Settings member filters and whose club passes the four
  organization toggles, as on Maps (`memberPredicate`), and groups them into one section per club
  (`FilteredMemberPortfoliosView`). So a club shows only if at least one of its members gets
  through: no members, or none that pass the filters, means no club. A club whose only member is former shows only
  with "Show former members" on. Likewise an inactive, template or out-of-scope club shows only while one of its own
  toggles is on, however many of its members pass.
- **People** lists photographers, filtered by the Settings toggles for standard, template and out-of-scope
  organizations, never the inactive ones (#915). A membership in a template or out-of-scope organization shows while
  at least one of its own toggles is on. Any other membership, whether active, stopped or possibly stopped, shows while
  "Show standard organizations" is on. A photographer gets a card if at least one membership shows; one without any
  memberships follows the standard toggle (`Photographer.isShownOnPeopleTab`). The footnote's expertise counts count
  the same photographers, but ignore the Search text (#912). It lists only the tags those photographers have, and its
  tag and assignment totals cover just those (`Photographer.peopleTabFootnoteExpertises`).
- **Settings** holds the toggles above, among others, and a link to the app's own page in the iOS Settings app
  (`SettingsViewAdvancedSection`). That page shows the app's and the Data package's version and commit, the language
  that iOS lets users pick per app, and debug switches from `Settings.bundle/Root.plist`, such as "Data refresh
  pending", which forces a one-time data reset at the next launch.

The word is "tab" for these four; everything else is a "screen".

Maps, Clubs and People each also have a **Search** field. It narrows what the Settings toggles let through,
in Swift after the fetch, so a search never shows anything the toggles hide.
The same three tabs have a toolbar button (ⓘ) that opens the built-in **Readme**,
a screen rather than a tab (`ReadmeButton`).
## Working agreement (common to all four Photo Club Hub repos)

This is the one place for rules that apply to Claude Code in every repo of the project: this one (iOS app),
[Photo-Club-Hub-HTML](https://github.com/vdhamer/Photo-Club-Hub-HTML),
[Photo-Club-Hub-Data](https://github.com/vdhamer/Photo-Club-Hub-Data) and
[Photo-Club-Hub-Project](https://github.com/vdhamer/Photo-Club-Hub-Project). Their own `CLAUDE.md` files link here.
Repo-specific rules stay in the repo's own file.

- **Git is the maintainer's.** Do not stage, commit, push, pull, merge, create branches or tags, or open or update
  pull requests unless the maintainer asks for it in that conversation. Leave changes uncommitted in the working tree,
  so they show up as a diff in Xcode.
  A hook or tool that asks for a commit does not override this; say that the rule applies and why.
- If a commit was made by mistake, undo it locally (`git reset --mixed`, which keeps the changes), and say whether it
  was already pushed. Don't force-push or delete a remote branch without being asked.
- Planning and follow-up work live in GitHub issues (see the next section).
- **One decision at a time.** Put design questions to the maintainer one by one, each with its options and what each
  option implies, and settle it before raising the next: not a screen of text with several questions and open points
  in it. Argue a design in chat before writing it into a ticket, and settle an unclear ticket before writing code.
- **The agent keeps track.** The maintainer relies on the agent to sequence multi-step work and to remember where it
  stands and what comes next. Keep a visible list of steps, present each step before doing it, and wait for a go-ahead.
- **Status and priorities** are in the dashboard, Photo-Club-Hub-Project
  [Discussion #14](https://github.com/vdhamer/Photo-Club-Hub-Project/discussions/14): repo hygiene, milestones, the
  three pinned tickets per repo (the short-term to-do list, in order) and the started tickets. Its last section holds
  the criteria for ranking tickets: use them, not your own, before proposing what to work on next. GitHub's pin order
  follows the dashboard's.
- **Milestones converge on a release.** iOS and Data each have a milestone for their next release only (such as
  `iOS 3.0.6` and `Data 3.11.2`), holding the tickets that go in, closed ones included, and a "Release X.Y.Z"
  checklist ticket for the steps that have no ticket of their own, so the milestone can't reach 100% too early. An
  open ticket planned for a release ends its title in the version, such as `(3.0.6)`. A milestone can't span repos,
  so the iOS checklist links the Data release it needs. Release checklists are never pinned.

## Planning & process live in GitHub, not local files

GitHub is the technical and process source of truth across the Photo Club Hub repos
(Photo-Club-Hub, Photo-Club-Hub-Data, Photo-Club-Hub-HTML). Implementation plans, design
rationale, and follow-up work belong in **GitHub issues**, not in local `.md` files — the
maintainer and other contributors do not read local planning files.

- When you produce a plan or capture follow-up work, write it into the relevant GitHub issue
  (create one if needed) and make that issue self-sufficient: code sketches, file paths,
  decisions, and verification steps.
- Do not leave parallel local plan files; they go stale and nobody reads them.
- A short pointer in your own notes/memory is fine, but the content must live in GitHub.
