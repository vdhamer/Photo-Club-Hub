//
//  FilteredPhotographerView1718.swift
//  Photo Club Hub
//
//  Created by Peter van den Hamer on 30/12/2021.
//

import CoreData // for NSManagedObjectContext, FetchRequest
import SwiftUI // for View
import WebKit // for WKWebView
import Photo_Club_Hub_Data // for types like MemberPortfolio

// Implements list of photographer cards including
//      * defining fetchRequest to get list of photographers sorted on last name
//      * filtering the photographer list based on search bar string
//      * per photographer card, it displays
//          - an icon (with a special icon if the photographer is deceased)
//          - photographer's name (last name first)
//          - optionally a link icon that leads to the phototographer's own website
//          - some textual information
//          - a horizontally scrolling list of thumbnails representing portfolios

@available(iOS, obsoleted: 19.0, message: "Please use 'FilteredOrganizationView2627' for versions above iOS 18.x")
struct FilteredPhotographerView1718: View {

    @Environment(\.managedObjectContext) private var viewContext // may not be correct
    @FetchRequest var fetchedPhotographers: FetchedResults<Photographer>

    /// Unfiltered query that answers just one question: does the store hold *at least one* photographer?
    /// That separates "nothing has been loaded" from "your Search text hides everything" (#821).
    /// Only `isEmpty` is ever read — never a relationship — so it stays clear of the deleted-row
    /// accessors that `isUsable` guards against (#802).
    @FetchRequest(fetchRequest: {
        let request = Photographer.fetchRequest()
        request.sortDescriptors = [] // required: @FetchRequest traps on a request with nil sortDescriptors
        request.fetchLimit = 1       // one row is enough to answer "any?"
        return request
    }()) private var anyPhotographerProbe: FetchedResults<Photographer>

    /// The language the portfolio captions show the club's town in: the app's own resolved uiLanguage
    /// (see `Language.interfaceLanguageRequest`), as on the Clubs tab (#890).
    /// Empty only if `Language.initConstants` has not run.
    @FetchRequest(fetchRequest: Language.interfaceLanguageRequest)
    private var uiLanguages: FetchedResults<Language> // fetchRequests returns array, although this hold only 1

    private let isDeletePhotographersPermitted = true // enable/disable .onDelete() functionality for this screen
    let searchText: Binding<String>
    // organization switches apply here, except "Show inactive" (#915)
    @ObservedObject private var settingsModel = SettingsViewModel.shared
    let wkWebView: WKWebView
    /// Set by tapping a caption or chevron; the screen-level view owns the navigationDestination(item:).
    /// Navigation destinations may not be declared inside lazy containers (List rows, LazyVStack).
    let selectedPortfolio: Binding<MemberPortfolio?>

    // regenerate Section using current FetchRequest with current filters and sorting
    init(predicate: NSPredicate, searchText: Binding<String>, wkWebView: WKWebView,
         selectedPortfolio: Binding<MemberPortfolio?>) {
        _fetchedPhotographers = FetchRequest<Photographer>(sortDescriptors: [ // replaces previous fetchedPhotographers
                                                        SortDescriptor(\.familyName_, order: .forward),
                                                        SortDescriptor(\.givenName_, order: .forward)],
                                                   predicate: predicate,
                                                   animation: .default)
        self.searchText = searchText
        self.wkWebView = wkWebView
        self.selectedPortfolio = selectedPortfolio
    }

    var body: some View {
        let uiLanguage = uiLanguages.first // read here, on the main thread, not inside the ForEach
        ItemFilterStatsView(filteredCount: filteredPhotographers.count,
                            unfilteredCount: shownPhotographers.count,
                            unit: .photographer)
        // Like a `guard`: deal with the reasons the screen could be empty, then get on with the happy flow
        // below. Every reason but `.listHasRows` implies the ForEach is empty, so the two never both show.
        EmptyListHint(reason: emptyListReason(),
                      tint: .peopleColor,
                      wording: { hintText(for: $0) }) // not `hintText`: previews fail to compile it
        ForEach(filteredPhotographers, id: \.id) { photographer in // each photographer's "card"
            VStack(alignment: .leading) { // there are horizontal layers within each photographer's "card"
                HStack(alignment: .top) { // first row within each photographer's "card" with textual info

                    PhotographerIconView1718(isDeceased: photographer.isDeceased)
                        .foregroundStyle(.peopleColor, .gray, .red) // red tertiary color should not show up
                        .font(.title3)
                        .frame(width: 35)
                        .padding(.top, 3)

                    PhotographersTextInfo(photographer: photographer, wkWebView: wkWebView)

                    Spacer() // push PhotographersTextInfo to the left

                    if let url: URL = photographer.photographerWebsite {
                        Link(destination: url, label: {
                            Image(systemName: "link")
                                .foregroundColor(.linkColor)
                        })
                        .buttonStyle(.plain) // to avoid entire List element being clickable
                    }

                } // HStack

                PhotographersThumbnails(photographer: photographer,
                                        uiLanguage: uiLanguage,
                                        selectedPortfolio: selectedPortfolio)

            } // VStack
            .accentColor(.peopleColor)
            .foregroundColor(chooseColor(accentColor: .accentColor,
                                         isDeceased: photographer.isDeceased))
        } // ForEach filteredPhotographer
        .onDelete { indexSet in
            deletePhotographers(indexSet: indexSet) // can be disabled using isDeletedPhotographerEnabled flag
        }
    } // body

    // MARK: - explaining an empty screen

    /// Picks the single reason the screen is empty. The priority order itself lives in
    /// `EmptyListReason.resolve`, shared with Clubs and Maps; only the inputs below are specific to
    /// this screen.
    ///
    /// `allCategoriesOff` means the standard, template and out-of-scope switches are all off (#915). The switches
    /// are applied in this view, by `isShownOnPeopleTab`, not by the fetch's predicate.
    private func emptyListReason() -> EmptyListReason {
        EmptyListReason.resolve(hasVisibleRows: !filteredPhotographers.isEmpty,
                                allCategoriesOff: settingsModel.settings.couldShowPeople == false,
                                storeIsEmpty: anyPhotographerProbe.isEmpty,
                                searchIsEmpty: searchText.wrappedValue.isEmpty)
    }

    /// The wording for each reason that has any. `nil` covers the two cases where the screen should stay
    /// silent: photographers are on display, or a pull-to-refresh is in progress and its spinner said it.
    private func hintText(for reason: EmptyListReason) -> Text? {
        switch reason {

        case .listHasRows, .refreshing, .buildingDatabase:
            return nil

        case .noCategoriesEnabled:
            return Text("""
                        Warning: \
                        standard, template and out-of-scope organizations \
                        are all switched off in the Settings tab. \
                        Please switch on one or more of them.
                        """,
                        tableName: "PhotoClubHub.SwiftUI",
                        comment: """
                                 Hint on the People tab if the Show standard, template and out-of-scope toggles \
                                 are all off.
                                 """)

        case .databaseEmpty:
            return Text("""
                        To see photographers here, pull the list down to load the data.
                        """,
                        tableName: "PhotoClubHub.SwiftUI",
                        comment: """
                                 Hint to the user when the database holds no photographers at all, \
                                 e.g. after the Load data manually setting emptied it.
                                 """)

        case .searchFilterTooStrict:
            return Text("""
                        To see photographers here, please change the Search (filter) text \
                        or enable more organizations in the Settings tab.
                        """,
                        tableName: "PhotoClubHub.SwiftUI",
                        comment: "Hint to the user if zero Photographers remain visible with Search filter in use.")

        // Stored photographers, but the organization switches leave none of them (#915).
        case .categoriesTooStrict:
            return Text("""
                        To see photographers here, please enable more organizations in the Settings tab.
                        """,
                        tableName: "PhotoClubHub.SwiftUI",
                        comment: """
                                 Hint on the People tab if photographers are stored, \
                                 but the organization toggles hide all of them.
                                 """)
        }
    }

    // Leaves out rows that pull-to-refresh has just deleted (their relationships are already nullified, so
    // rendering them trips the accessors, issue #802) and photographers whose every membership is left out by the
    // standard, template and out-of-scope switches (#915).
    private var shownPhotographers: [Photographer] {
        let settings = settingsModel.settings
        return fetchedPhotographers.filter {
            $0.isShownOnPeopleTab(showingStandard: settings.showStandardOrganizations,
                                  showingTemplates: settings.showTemplateOrganizations,
                                  showingOutOfScope: settings.showOutOfScopeOrganizations)
        }
    }

    private var filteredPhotographers: [Photographer] {
        if searchText.wrappedValue.isEmpty {
            return shownPhotographers
        } else {
            // Names are stored with plain apostrophes and hyphens (Data#100), so "D’Eau" typed with the
            // keyboard's curly apostrophe must be normalized the same way to find "D'Eau".
            let normalizedSearchText = searchText.wrappedValue.normalizedTypography
            return shownPhotographers.filter { photographer in
                photographer.fullNameFirstLast.localizedCaseInsensitiveContains(normalizedSearchText) }
        }
    }

    private func chooseColor(accentColor: Color, isDeceased: Bool) -> Color {
        isDeceased ? .deceasedColor : .peopleColor
    }

    @MainActor
    private func deletePhotographers(indexSet: IndexSet) {
        guard isDeletePhotographersPermitted else { return } // exit if feature is disabled

        let fullName: String = indexSet.map { filteredPhotographers[$0] }.first?.fullNameFirstLast ?? "noName"
        indexSet.map { filteredPhotographers[$0] }.forEach( viewContext.delete )

        do {
            if viewContext.hasChanges {
                try viewContext.save() // persist deletion of photographer (on main thread)
                print("Deleted photographer \(fullName) and any associated memberships")
            }
        } catch {
            let nsError = error as NSError
            ifDebugFatalError("Unresolved error deleting photographer \(fullName): \(nsError), \(nsError.userInfo)",
                              file: #fileID, line: #line) // expect deprecation of #fileID in Swift 6.0
            // in release mode, the failed deletion is only logged. App doesn't stop.
        }
    }

}

@available(iOS, obsoleted: 19.0, message: "Please use 'FilteredOrganizationView2627' for versions above iOS 18.x")
private struct PhotographerIconView1718: View {
    let isDeceased: Bool

    var body: some View {
        if isDeceased {
            Image("deceased.photographer")
        } else {
            Image(systemName: "person.text.rectangle")
        }
    }
}

// MARK: - Previews

// The following Previews actually works for FilteredPrhotographersView2627 - but they don't work here yet ;-(

@available(iOS, obsoleted: 19.0, message: "Please use 'FilteredOrganizationView2627' for versions above iOS 18.x")
#Preview("FilteredPhotographerView1718") {
    @Previewable @State var selectedPortfolio: MemberPortfolio?
    NavigationStack {
        List {
            FilteredPhotographerView1718(predicate: NSPredicate(value: true),
                                         searchText: .constant(""),
                                         wkWebView: WKWebView(),
                                         selectedPortfolio: $selectedPortfolio)
        }
    }
    .environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}

@available(iOS, obsoleted: 19.0, message: "Please use 'FilteredOrganizationView2627' for versions above iOS 18.x")
#Preview("PhotographerIconView1718") {
    NavigationStack {
        VStack(spacing: 20) {
            HStack {
                PhotographerIconView1718(isDeceased: false)
                Text(verbatim: "isDeceased: false")
            }
            HStack {
                PhotographerIconView1718(isDeceased: true)
                Text(verbatim: "isDeceased: true")
            }
        }
        .font(.title3)
        .foregroundStyle(.peopleColor, .gray, .red)
        .padding()
    }
    .environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}
