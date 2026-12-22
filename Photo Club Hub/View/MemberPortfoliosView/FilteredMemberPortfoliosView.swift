//
//  FilteredMemberPortfoliosView.swift
//  Photo Club Hub
//
//  Created by Peter van den Hamer on 29/12/2021.
//

import CoreData // for NSManagedObjectContext, FetchRequest
import SwiftUI
import Photo_Club_Hub_Data // for types like MemberPortfolio

/// Renders `MemberPortfolioRow` views grouped by Club, driven by a Core Data sectioned fetch request.
/// Sections are labeled by Club name+town and include member-count footers.
/// Accepts an `NSPredicate` and a search-text binding for two-level runtime filtering.
struct FilteredMemberPortfoliosView: View {

    /// Would return nothing — safe initial state before the real predicate is injected via `init`.
    private static let predicateNone = NSPredicate(format: "FALSEPREDICATE")

    @Environment(\.managedObjectContext) private var viewContext

    /// Sectioned fetch results keyed per Club by `fullNameTown`.
    /// Replaced within `init` with actuall request predicate and sort order.
    @SectionedFetchRequest<String, MemberPortfolio>(
        sectionIdentifier: \.organizationSectionID, // not \.organization_!... : that traps on a deleted row (#802)
        sortDescriptors: [],
        predicate: predicateNone
    ) private var sectionedMemberPortfolios: SectionedFetchResults<String, MemberPortfolio>

    /// Unfiltered query just to answer the question: does the data store hold *any* member at all?
    /// That separates "nothing has been loaded" from "your filters hide everything", which the sectioned
    /// request above cannot distinguish because its own predicate is one of the suspects (#821).
    /// Only `isEmpty` is ever read — never a relationship — so it stays clear of the deleted-row
    /// accessors that `isUsable` guards against (#802).
    @FetchRequest(fetchRequest: {
        let request = MemberPortfolio.fetchRequest()
        request.sortDescriptors = [] // required: @FetchRequest traps on a request with nil sortDescriptors
        request.fetchLimit = 1       // one row is enough to answer "any?"
        return request
    }()) private var anyMemberProbe: FetchedResults<MemberPortfolio>

    /// The language the section headers and the member rows show the town in: the app's own resolved interface
    /// language (see `Language.interfaceLanguageRequest`). Empty only if `Language.initConstants` has not run.
    @FetchRequest(fetchRequest: Language.interfaceLanguageRequest)
    private var uiLanguages: FetchedResults<Language> // fetchRequests returns array, although this hold only 1

    /// Never directly read: it exists only so that a town geocoded after this view appeared redraws the headers.
    /// A new or changed `LocalizedAddress` does not change any `MemberPortfolio`, so the sectioned request above
    /// does not report it (#862).
    @FetchRequest(sortDescriptors: [])
    private var localizedAddresses: FetchedResults<LocalizedAddress>

    /// Bound to the parent's search field; changes here trigger re-filtering without a new fetch.
    private let searchText: Binding<String>
    /// Parent-owned selection: a row sets it to trigger navigation via the parent's `navigationDestination(item:)`,
    /// which must be registered outside this lazy `List` content.
    private let selectedPortfolio: Binding<MemberPortfolio?>

    /// Whether any member category is on (`SettingsStruct.couldShowMembers`): if not, the empty list says why.
    private let couldShowMembers: Bool
    /// Whether any organization trait is on (`SettingsStruct.couldShowOrganizationTraits`): if not, the empty list
    /// says why (#900).
    private let couldShowOrganizationTraits: Bool

    /// Replaces `predicateNone` with `memberPredicate` and applies the standard sort order.
    init(memberPredicate: NSPredicate,
         couldShowMembers: Bool,
         couldShowOrganizationTraits: Bool,
         searchText: Binding<String>,
         selectedPortfolio: Binding<MemberPortfolio?>) {
    // https://developer.apple.com/documentation/SwiftUI/SectionedFetchRequest
    // When you need to dynamically change the section identifier, predicate, or sort descriptors,
    // access the request's SectionedFetchRequest.Configuration structure, either directly or with a binding.
        let sortDescriptors = [ // XCode had problems parsing this array
            SortDescriptor(\MemberPortfolio.organization_!.pinned, order: .reverse),
            SortDescriptor(\MemberPortfolio.organization_!.fullName_, order: .forward),
            SortDescriptor(\MemberPortfolio.organization_!.town_, order: .forward),
            SortDescriptor(\MemberPortfolio.photographer_!.givenName_, order: .forward),
            SortDescriptor(\MemberPortfolio.photographer_!.familyName_, order: .forward)
        ]
        _sectionedMemberPortfolios = SectionedFetchRequest(
            sectionIdentifier: \.organizationSectionID, // see the property wrapper above for why not \.organization_!
            sortDescriptors: sortDescriptors,
            predicate: memberPredicate,
            animation: .default)
        self.couldShowMembers = couldShowMembers
        self.couldShowOrganizationTraits = couldShowOrganizationTraits
        self.searchText = searchText
        self.selectedPortfolio = selectedPortfolio
    }

    // MARK: - body

    var body: some View {
        let sectionedPortfoliosResults = sectionedMemberPortfolios // copy results to avoid recomputation
        let uiLanguage = uiLanguages.first // the headers and the rows get the same Language (#890)
        let titles = sectionTitles(for: sectionedPortfoliosResults, // read Core Data here, on the main thread
                                   uiLanguage: uiLanguage)
        // Computed once here, because both the stats line and the rows need it.
        let filteredSections = filterSections(sectionedPortfoliosResults)
        let statsLine = statsLine(sections: sectionedPortfoliosResults, filteredSections: filteredSections)
        // The stats line is the navigation subtitle, set by `MemberPortfolioView` from the rows' `statsLine` (#929).
        // It is also a row during a search, because an open search field temporarily replaces the navigation bar.
        if showsStatsLineAsRow {
            statsLine
                .listRowSeparator(.hidden)
        }
        // Like a `guard`: deal with the reasons the list could be empty, then get on with the happy flow
        // below. Every reason but `.listHasRows` implies no section survives the filter, so the two never
        // both show.
        EmptyListHint(reason: emptyListReason(for: sectionedPortfoliosResults),
                      tint: .clubsColor,
                      wording: { hintText(for: $0) }) // not `hintText`: previews fail to compile it
            .listRowSeparator(.hidden) // also covers the spinner branch, which is not a CalloutBox
            .statsLine(statsLine.fullText, shortened: statsLine.shortText)
        ForEach(sectionedPortfoliosResults) { section in
            let filteredPortfolios = filteredSections[section.id] ?? []
            if !filteredPortfolios.isEmpty { // suppress section if Search filter leaves it without any members
                Section {
                    ForEach(filteredPortfolios, id: \.id) { filteredMember in
                        MemberPortfolioRow(member: filteredMember,
                                           uiLanguage: uiLanguage,
                                           selectedPortfolio: selectedPortfolio)
                            .listRowSeparator(.visible)
                            // on each row, for the navigation subtitle (#929)
                            .statsLine(statsLine.fullText, shortened: statsLine.shortText)
                    }
                    .tint(.clubsColor)
                } header: {
                    MemberListSectionHeader(name: titles[section.id]?.name ?? section.id, // values, not the club
                                            town: titles[section.id]?.town, // see sectionTitles(for:) and #802
                                            status: titles[section.id]?.status ?? .active)
                } footer: {
                    MemberListSectionFooter(filtCount: filteredPortfolios.count,
                                            unfiltCount: section.endIndex,
                                            organization: section.first?.organization
                    )
                }
                .listRowSeparator(.hidden) // prevents a separator below the footer.
                .id(section.id)
            }
        }
    }

    /// The members to show for each section (club), keyed by section id: those that match the search text, if any.
    /// A club without any matches gets an empty array.
    private func filterSections(_ sections: SectionedFetchResults<String, MemberPortfolio>)
                                -> [String: [MemberPortfolio]] {
        var filteredSections: [String: [MemberPortfolio]] = [:]
        for section in sections {
            filteredSections[section.id] = filterMemberPortfolios(unFilteredPortfolios: section)
        }
        return filteredSections
    }

    // MARK: - stats line

    /// The stats line, such as "412 members in 38 clubs with a member list", or "3 members in 2 clubs with a member
    /// list (of 412)" during a search. "With a member list" explains why there are fewer clubs here than on Maps.
    /// A member of two clubs counts twice, once per club, as the list shows them.
    /// "(of 412)" counts the members that the Settings switches let through, before the search.
    private func statsLine(sections: SectionedFetchResults<String, MemberPortfolio>,
                           filteredSections: [String: [MemberPortfolio]]) -> ItemFilterStatsView {
        let shownSections = filteredSections.values.filter { !$0.isEmpty }
        return ItemFilterStatsView(filteredCount: shownSections.reduce(0) { $0 + $1.count },
                                   unfilteredCount: sections.reduce(0) { total, section in
                                       total + section.filter { $0.isUsable }.count
                                   },
                                   unit: .member,
                                   inClubs: shownSections.count)
    }

    /// Whether the stats line is also a row above the first club. From iOS 26 on, only during a search: see
    /// `View+StatsLineSubtitle.swift` (#929). Before iOS 26 there is no navigation subtitle, so always.
    private var showsStatsLineAsRow: Bool {
        if #available(iOS 26.0, *) {
            return !searchText.wrappedValue.isEmpty
        } else {
            return true
        }
    }

    // MARK: - section titles

    /// The title users see above each section, keyed by section id (`fullNameTown`): the club name, and the town
    /// in the uiLanguage unless the name already contains it (`fullNameLocalizedTown`, Data#88).
    ///
    /// The title cannot be the section id itself, which must stay the same in every language. Nor can the header
    /// look up the club itself, because reaching back to the organization traps on a row deleted mid-scroll (#802).
    /// So the titles are computed here, in `body` on the main thread, and the header and the `ForEach` content,
    /// which SwiftUI may evaluate on a background thread, read only this dictionary.
    /// Hence all sections in one go, before the `List` is built: computing a title when a header asks for it would
    /// read Core Data on that background thread.
    ///
    /// Name and town are kept apart because the header sets the town a size smaller. Splitting the composed
    /// string later would fail on parentheses inside a name ("... (AFO)") or a town ("Beuningen (Gld)").
    /// The club's status comes along, so the header can mark an inactive club (#892).
    /// A section without a usable row, or a missing `Language` row, gets no entry: its header falls back to
    /// the section id, unmarked.
    private func sectionTitles(for sections: SectionedFetchResults<String, MemberPortfolio>, uiLanguage: Language?)
                              -> [String: SectionTitle] {
        guard let uiLanguage else { return [:] } // Language table not seeded yet
        var sectionTitlesDictionary: [String: SectionTitle] = [:]
        for section in sections {
            guard let organization = section.first(where: { $0.isUsable })?.organization_ else { continue }
            sectionTitlesDictionary[section.id] = Self.sectionTitle(for: organization, uiLanguage: uiLanguage)
        }
        return sectionTitlesDictionary
    }

    /// What a section header shows of its club. Plain values, so the header never touches the club itself (#802).
    struct SectionTitle {
        let name: String
        let town: String?
        let status: OrganizationStatus
    }

    /// One section's title: the club name, its town in `uiLanguage` unless the name already contains it,
    /// and its status.
    ///
    /// `fullNameLocalizedTown` returns either the name alone or "name (town)", so the town is what follows the name
    /// and " (", minus the closing ")". Cutting by the name's length rather than searching for " (" keeps any
    /// parentheses inside the name or the town where they belong.
    static func sectionTitle(for organization: Organization, uiLanguage: Language) -> SectionTitle {
        let name = organization.fullName
        let title = organization.fullNameLocalizedTown(for: uiLanguage) // either `name` or "name (town)"
        let town: String? = title == name ? nil : String(title.dropFirst(name.count + 2).dropLast())
        return SectionTitle(name: name, town: town, status: organization.status)
    }

    // MARK: - explaining an empty list

    /// Picks the single reason the list is empty. The priority order itself lives in
    /// `EmptyListReason.resolve`, shared with Maps and People; only the inputs below are specific to
    /// this screen (#821).
    private func emptyListReason(for sections: SectionedFetchResults<String, MemberPortfolio>)
                                -> EmptyListReason {
        EmptyListReason.resolve(hasVisibleRows: !allSectionsFilterToZero(sections),
                                allCategoriesOff: !(couldShowMembers && couldShowOrganizationTraits),
                                storeIsEmpty: anyMemberProbe.isEmpty,
                                searchIsEmpty: searchText.wrappedValue.isEmpty)
    }

    /// The wording for each reason that has any. `nil` covers the two cases where the screen should stay
    /// silent: rows are on display, or a pull-to-refresh is in progress and its spinner has already said it.
    private func hintText(for reason: EmptyListReason) -> Text? {
        switch reason {

        case .listHasRows, .refreshing, .buildingDatabase:
            return nil

        case .noCategoriesEnabled where couldShowMembers == false:
            return Text("""
                        Warning: all member categories in the Settings tab are disabled. \
                        Please enable one or more of them.
                        """,
                        tableName: "PhotoClubHub.SwiftUI",
                        comment: "Hint to the user if all of the Settings toggles are disabled.")

        case .noCategoriesEnabled:
            return Text("""
                        Warning: \
                        standard, inactive, template and out-of-scope organizations \
                        are all switched off in the Settings tab. \
                        Please switch on one or more of them.
                        """,
                        tableName: "PhotoClubHub.SwiftUI",
                        comment: """
                                 Hint to the user if the Show standard, inactive, template and out-of-scope toggles \
                                 are all off.
                                 """)

        case .databaseEmpty:
            return Text("""
                        To see names here, pull the list down to load the data.
                        """,
                        tableName: "PhotoClubHub.SwiftUI",
                        comment: """
                                 Hint to the user when the database holds no members at all, \
                                 e.g. after the Load data manually setting emptied it.
                                 """)

        case .searchFilterTooStrict:
            return Text("""
                        To see names here, please adapt the Search filter \
                        or enable additional categories in the Settings tab.
                        """,
                        tableName: "PhotoClubHub.SwiftUI",
                        comment: "Hint to the user if zero Members remain visible with Search filter in use.")

        case .categoriesTooStrict:
            return Text("""
                        To see names here, please enable additional categories in the Settings tab.
                        """,
                        tableName: "PhotoClubHub.SwiftUI",
                        comment: "Hint to the user if the database returns zero Members with empty Search filter.")
        }
    }

    /// Returns the first `Photographer` that appears multiple times in `memberPortfolios` or `nil` if all are distinct.
    /// The `findFirstNonDistinct()`function is not currently used. Not sure why it was created.
    private func findFirstNonDistinct(memberPortfolios: [MemberPortfolio]) -> Photographer? {
        let members = memberPortfolios.sorted()
        var previousMemberPortfolio: MemberPortfolio?

        for member in members {
            if let previousMember = previousMemberPortfolio {
                if previousMember.photographer == member.photographer {
                    return member.photographer
                }
            }
            previousMemberPortfolio = member
        }
        return nil
    }

    /// Returns `true` if nothing remains to display: every fetched section (possibly none at all)
    /// filters down to zero members. This, rather than `sections.isEmpty`, is what "the list looks empty"
    /// means — sections whose rows are all filtered out are suppressed in `body`, and sections whose rows
    /// were all just deleted lose them to the `isUsable` test below, so either can leave the user staring
    /// at a blank list while `isEmpty` insists there is something there.
    private func allSectionsFilterToZero(_ sections: SectionedFetchResults<String, MemberPortfolio>) -> Bool {
        sections.allSatisfy { filterMemberPortfolios(unFilteredPortfolios: $0).isEmpty }
    }

    /// Filters one section's portfolios by `searchText` (name or expertise), converting the opaque
    /// `SectionedFetchResults.Element` to a plain `[MemberPortfolio]` that SwiftUI `ForEach` can consume.
    private func filterMemberPortfolios(unFilteredPortfolios: SectionedFetchResults<String,
                                        MemberPortfolio>.Element)
                                    -> [MemberPortfolio] {
        let filteredPortfolios: [MemberPortfolio]

        // isUsable keeps rows that pull-to-refresh has just deleted out of the view tree: their
        // relationships are already nullified, so both rendering them and the search test below
        // (which dereferences photographer) would trip the accessors (issue #802).
        if searchText.wrappedValue.isEmpty {
            filteredPortfolios = unFilteredPortfolios.filter { memberPortfolio in
                memberPortfolio.isUsable
            }
        } else {
            // Names are stored with plain apostrophes and hyphens (Data#100), so "D’Eau" typed with the
            // keyboard's curly apostrophe must be normalized the same way to find "D'Eau".
            let normalizedSearchText = searchText.wrappedValue.normalizedTypography
            filteredPortfolios = unFilteredPortfolios.filter { memberPortfolio in
                memberPortfolio.isUsable && (
                    memberPortfolio.photographer.fullNameFirstLast
                        .localizedCaseInsensitiveContains(normalizedSearchText) ||
                    comparePhotographerExpertisesToSearchText(
                        photographerExpertises: memberPortfolio.photographer.photographerExpertises,
                        searchText: normalizedSearchText
                    )
                )
            }
        }

        return filteredPortfolios
    }

    /// Returns `true` if any of the photographer's expertise names contain `searchText` (case-insensitive).
    private func comparePhotographerExpertisesToSearchText(photographerExpertises: Set<PhotographerExpertise>,
                                                           searchText: String) -> Bool {
        for photographerExpertise in photographerExpertises where
            photographerExpertise.expertise // check every Expertise
                                 .selectedLocalizedExpertise().name // gets its name in selected language
                                 .localizedCaseInsensitiveContains(searchText) {
            return true // doing an || here across all elements of the Set
        }
        return false
    }

}

// MARK: - Previews

// The previews are in FilteredMemberPortfoliosView+Preview.swift.
