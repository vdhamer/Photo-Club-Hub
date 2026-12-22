//
//  PhotographersListView2627.swift
//  Photo Club Hub
//
//  Created by Peter van den Hamer on 07/01/2022.
//

import SwiftUI
import CoreData
import WebKit // for wkWebView
import Photo_Club_Hub_Data // for types like

// Implements entire Photographers screen including
//     * providing the navigation title,
//     * searchbar to filter on photographer's name,
//     * vertical (smart) scrolling photographer cards,
//     * help text at bottom. One of these footnotes shows the Expertise stats.
// See Preview below.

@available(iOS 26.0, *)
struct PhotographersListView2627: View {
    @Environment(\.managedObjectContext) private var viewContext
    @Environment(\.horizontalSizeClass) private var horSizeClass
    @State private var showingPhotoClubs = false
    @State private var showingMembers = false
    /// The member whose portfolio is shown; setting it (from a thumbnail) triggers navigation via
    /// `navigationDestination(item:)`. Registered here because destinations may not live inside a lazy LazyVStack.
    /// Not `private`: also set by the PortfolioViaPeople preset in PhotographersListView2627+Screenshot.swift.
    @State var selectedPortfolio: MemberPortfolio? // target for automatic screenshot capture
    var searchText: Binding<String>
    @State private var isSearchPresented = false
    /// Single instance shared by all thumbnails and the portfolio destination to avoid repeated WKWebView allocation.
    /// Stored in @State so it survives re-initialization of this view struct.
    @State private var wkWebView = WKWebView()

    @ObservedObject var model = SettingsViewModel.shared

    // Screenshot pipeline (#776) — the logic lives in PhotographersListView2627+Screenshot.swift.
    // These stored properties must stay here (property wrappers can't be declared in extensions)
    // and are not `private` so that the extension file can access them. `scrollPositionID`
    // matches the card identity used by `ForEach(filteredPhotographers, id: \.id)` in
    // FilteredPhotographerView2627 (NSObject's Identifiable = ObjectIdentifier).
    @FetchRequest(sortDescriptors: [], animation: .default)
    var photographers: FetchedResults<Photographer> // also counted in the footnote (#912)
    // Watched so that applyScrollPresetIfReady() is re-triggered when level-2 JSON populates
    // MemberPortfolio records (and their featuredImage URLs) after the Photographer record
    // itself has already arrived. photographers.count alone is not enough (#776).
    @FetchRequest(sortDescriptors: [], animation: .default)
    var memberPortfolios: FetchedResults<MemberPortfolio>
    @State var didApplyPreset = false
    @State var scrollPositionID: ObjectIdentifier? // the photographer at the top; also read by a search (#926)
    private static let listTopID = "listTop"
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
                FilteredPhotographerView2627(predicate: model.settings.photographerPredicate, // Here's the action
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
                let expertiseCountsDict = peopleTabExpertiseCounts // once per body, not once per row
                // Only tags that a shown photographer has, so the rows and the totals below follow the switches (#912)
                let shownExpertises = Photographer
                    .peopleTabFootnoteExpertises(Expertise.getAll(context: viewContext), counts: expertiseCountsDict)
                    .sorted(by: sortExpertisesLocalized)
                ForEach(shownExpertises, id: \.self) { expertise in
                    HStack {
                        Text(verbatim: """
                                       \(getIconString(isSupported: expertise.isSupported)) \
                                       \(expertise.selectedLocalizedExpertise().name)
                                       """)
                        Text((expertiseCountsDict[expertise.id] ?? 0).description+"x")
                        Text("\(expertise.isSupported ? "" : temporary)")
                    }
                }
                let totalCount: Int = shownExpertises.count
                let temporaryCount: Int = shownExpertises.filter { !$0.isSupported }.count
                let assignmentCount: Int = shownExpertises.reduce(0) { $0 + expertiseCountsDict[$1.id, default: 0] }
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
        .onAppear { applyScrollPresetIfReady() }
        .onChange(of: photographers.count) { _, _ in applyScrollPresetIfReady() }
        .onChange(of: memberPortfolios.count) { _, _ in applyScrollPresetIfReady() }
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
            SinglePortfolioView(url: member.level3URL, webView: wkWebView,
                                presetImageFileName: portfolioPresetActive ?
                                    ScreenshotReadiness.portfolioPreset?.imageFileName : nil)
                .navigationTitle(member.photographer.fullNameFirstLast + " @ " +
                                 (horSizeClass == .compact ? member.organization.nickName :
                                                             member.organization.fullName))
                .navigationBarTitleDisplayMode(.inline)
        }
        .refreshable { // for pull-to-refresh
            await ClubLoadCoordinator.shared.refresh(viewContext: viewContext)
        }
        .keyboardType(.namePhonePad)
        .autocapitalization(.sentences)
        .submitLabel(.done) // currently only works with text fields?
        .navigationTitle(navigationTitle)
        .statsLineSubtitle() // the stats line, under the title (#929)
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

// Believe it or not, the following Previews actually works.
@available(iOS 26.0, *)
#Preview {
    @Previewable @State var searchText = "D' Eau1"
    NavigationStack {
        PhotographersListView2627(searchText: $searchText)
            .environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
    }
}
