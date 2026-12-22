//
//  PhotographersListView1718.swift
//  Photo Club Hub
//
//  Created by Peter van den Hamer on 07/01/2022.
//

import SwiftUI
import CoreData
import WebKit // for WKWebView used in navigationDestination
import Photo_Club_Hub_Data // for types like MemberPortfolio

// Implements entire Photographers screen including
//     * providing the navigation title,
//     * searchbar to filter on photographer's name,
//     * vertical (smart) scrolling photographer cards,
//     * help text at bottom. One of these footnotes shows the Expertise stats.
// Preview unfortunately doesn't work.

@available(iOS, obsoleted: 19.0, message: "Please use 'OrganizationListView2627' for versions above iOS 18.x")
struct PhotographersListView1718: View {
    @Environment(\.managedObjectContext) private var viewContext
    @Environment(\.horizontalSizeClass) private var horSizeClass
    @State private var showingPhotoClubs = false
    @State private var showingMembers = false
    /// The member whose portfolio is shown; setting it (from a thumbnail) triggers navigation via
    /// `navigationDestination(item:)`. Registered here because destinations may not live inside a lazy LazyVStack.
    @State private var selectedPortfolio: MemberPortfolio?
    var searchText: Binding<String>
    @State private var isSearchPresented = false
    @State private var scrollPositionID: ObjectIdentifier? // the photographer at the top, read by a search (#926)
    private static let listTopID = "listTop"
    /// Single instance shared by all thumbnails and the portfolio destination to avoid repeated WKWebView allocation.
    /// Stored in @State so it survives re-initialization of this view struct.
    @State private var wkWebView = WKWebView()

    @ObservedObject var model = SettingsViewModel.shared
    @FetchRequest(sortDescriptors: [], animation: .default)
    private var photographers: FetchedResults<Photographer> // for the footnote's expertise counts (#912)
    private var navigationTitle = String(localized: "People",
                                         table: "PhotoClubHub.SwiftUI",
                                         comment: "Title of page with list of photographers")
    private let temporary = String(localized: "Temporary",
                                   table: "PhotoClubHub.SwiftUI",
                                   comment: "Expertise description at bottom of Photographers screen")

    init(searchText: Binding<String>, navigationTitle: String? = nil) {
        self.searchText = searchText
        if let navigationTitle {
            self.navigationTitle = navigationTitle
        }
    }

    var body: some View {
        ScrollView(.vertical, showsIndicators: true) {

            LazyVStack {
                FilteredPhotographerView1718(predicate: model.settings.photographerPredicate,
                                         searchText: searchText,
                                         wkWebView: wkWebView,
                                         selectedPortfolio: $selectedPortfolio)
            }
            .scrollTargetLayout() // unit of vertical "smart" scrolling
            .id(Self.listTopID) // where a search scrolls to (#926)

            VStack(alignment: .leading) {
                Text("Photographers_Caption_1",
                     tableName: "PhotoClubHub.SwiftUI",
                     comment: "Shown in gray at the bottom of the Photographers page (1/4).")
                Divider()
                Text("Photographers_Caption_2",
                     tableName: "PhotoClubHub.SwiftUI",
                     comment: "Shown in gray at the bottom of the Photographers page (2/4).")
                Divider()
                Text("Photographers_Caption_3",
                     tableName: "PhotoClubHub.SwiftUI",
                     comment: "Shown in gray at the bottom of the Photographers page (3/4).")
                Divider()
                Text("Photographers_Caption_4",
                     tableName: "PhotoClubHub.SwiftUI",
                     comment: "Shown in gray at the bottom of the Photographers page (3/4).")
                let expertiseCounts = peopleTabExpertiseCounts // once per body, not once per row
                // Only tags that a shown photographer has, so the rows and the totals below follow the switches (#912)
                let shownExpertises: [Expertise] = Photographer
                    .peopleTabFootnoteExpertises(Expertise.getAll(context: viewContext), counts: expertiseCounts)
                    .sorted(by: sortExpertisesLocalized)
                ForEach(shownExpertises, id: \.self) { expertise in
                    // Values are computed before the HStack: inline, the row was a single expression
                    // that the type-checker could no longer solve in reasonable time once Expertise
                    // and PhotographerExpertise moved to another module. Each Text() keeps the same
                    // overload it had before, so rendering and localization are unchanged.
                    let iconAndName: String = """
                                              \(getIconString(isSupported: expertise.isSupported)) \
                                              \(expertise.selectedLocalizedExpertise().name)
                                              """
                    let assignedCount: Int = expertiseCounts[expertise.id] ?? 0
                    let assignedLabel: String = assignedCount.description + "x"
                    let temporaryMark: String = expertise.isSupported ? "" : temporary
                    HStack {
                        Text(verbatim: iconAndName)
                        Text(verbatim: assignedLabel)
                        Text("\(temporaryMark)")
                    }
                }
                // Counts are computed as plain Ints before the Text() calls. Inline, the arithmetic and
                // the filter closure sat inside string interpolation, which the type-checker could no
                // longer solve once Expertise moved to another module. The interpolated literals are
                // unchanged, so the .strings keys and localization behavior are the same.
                let totalCount: Int = shownExpertises.count
                let temporaryCount: Int = shownExpertises.filter { !$0.isSupported }.count
                let assignmentCount: Int = shownExpertises.reduce(0) { $0 + expertiseCounts[$1.id, default: 0] }
                Text("There are \(totalCount) expertise tags.",
                     tableName: "PhotoClubHub.SwiftUI",
                     comment: "Expertise statistics in footnote #4 of Photographers screen")
                Text("""
                     \(temporaryCount) \
                     of these \(totalCount) \
                     expertise tags are temporary.
                     """,
                     tableName: "PhotoClubHub.SwiftUI",
                     comment: "Expertise statistics in footnote #4 of Photographers screen")
                Text("Expertise tags were assigned \(assignmentCount) times.",
                     tableName: "PhotoClubHub.SwiftUI",
                     comment: "Expertise statistics in footnote #4 of Photographers screen")
            }
            .foregroundColor(Color.secondary)

        } // ScrollView
        .scrollsToSearchResults(searchText: searchText.wrappedValue, // first modifier, as an extension of ScrollView
                                listTopID: Self.listTopID, topCardID: scrollPositionID)
        .scrollPosition(id: $scrollPositionID, anchor: .top)
        .padding(.horizontal)
        .scrollTargetBehavior(.cardAligned) // a flick stops on a card edge (#921)
        .contentMargins(.horizontal, -5, for: .scrollIndicators) // iOS 17 smart scrolling
        .animation(.default, value: searchText.wrappedValue) // cards fade in/out as the Search text changes
        .searchable(text: searchText,
                    isPresented: $isSearchPresented,
                    placement: .navigationBarDrawer(displayMode: .automatic),
                    prompt: String(localized: "Search prompt people",
                                   table: "PhotoClubHub.SwiftUI",
                                   bundle: Bundle.main,
                                   comment: """
                                            Field at top of Photographers page that allows the user to filter the \
                                            photographers based on either given- and family name.
                                            """))
        .navigationDestination(item: $selectedPortfolio) { member in
            // split out of the .navigationTitle() call: as one expression the type-checker timed out.
            // Keep `title` a String so the non-localizing navigationTitle overload stays selected.
            let clubName: String = horSizeClass == .compact ? member.organization.nickName :
                                                              member.organization.fullName
            let title: String = member.photographer.fullNameFirstLast + " @ " + clubName
            SinglePortfolioView(url: member.level3URL, webView: wkWebView)
                .navigationTitle(title)
                .navigationBarTitleDisplayMode(.inline)
        }
        .refreshable { // for pull-to-refresh
            await ClubLoadCoordinator.shared.refresh(viewContext: viewContext)
        }
        .keyboardType(.namePhonePad)
        .autocapitalization(.sentences)
        .submitLabel(.done) // currently only works with text fields?
        .navigationTitle(navigationTitle)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                ReadmeButton()
            }
            ToolbarItem(placement: .topBarTrailing) {
                Button(String(localized: "Search",
                              table: "PhotoClubHub.SwiftUI",
                              comment: "Toolbar button (magnifying glass) that opens the Search field"),
                       systemImage: "magnifyingglass") {
                    isSearchPresented = true
                }
            }
        }
        .disableAutocorrection(true)
    }

    /// Per `Expertise.id`, how many photographers the People tab shows with that expertise (#912).
    private var peopleTabExpertiseCounts: [String: Int] {
        let settings = model.settings
        return Photographer.peopleTabExpertiseCounts(photographers,
                                                     showingStandard: settings.showStandardOrganizations,
                                                     showingTemplates: settings.showTemplateOrganizations,
                                                     showingOutOfScope: settings.showOutOfScopeOrganizations)
    }

    private func sortExpertisesLocalized(lhs: Expertise, rhs: Expertise) -> Bool {
        return lhs.selectedLocalizedExpertise().name < rhs.selectedLocalizedExpertise().name
    }

    static let iconExamples = LocalizedExpertiseResultLists(supportedList: [], temporaryList: [])

    private func getIconString(isSupported: Bool) -> String {
        return isSupported ? Self.iconExamples.supported.icon : Self.iconExamples.temporary.icon
    }

}

// MARK: - Previews

// Believe it or not, the following Preview actually works. But Canvas needs to target iOS 17 or 18.

@available(iOS, obsoleted: 19.0, message: "Please use 'PhotographersListView2627' for versions above iOS 18.x")
private struct PhotographersListView1718Preview: View {
    @State var searchText = "D' Eau1" // carefull with the space in the name
    var body: some View {
        NavigationView {
            PhotographersListView1718(searchText: $searchText)
                .environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
                .navigationTitle("PhotographersListView1718")
        }
    }
}

#Preview {
    PhotographersListView1718Preview()
}
