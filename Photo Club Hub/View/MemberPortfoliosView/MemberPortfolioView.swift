//
//  MemberPortfolioView.swift
//  Photo Club Hub
//
//  Created by Peter van den Hamer on 20/06/2021.
//

import CoreData // for NSManagedObjectContext, FetchRequest
import SwiftUI  // for View
import WebKit   // for WKWebView
import TipKit   // for TipView
import Photo_Club_Hub_Data // for types like MemberPortfolio

/// A list-based view that displays member portfolios with Readme and Search toolbar buttons.
///
/// - Presents a `FilteredMemberPortfoliosView` inside a SwiftUI `List`.
/// - Supports pull-to-refresh to delete and then reimport Core Data entities.
/// - Provides a toolbar button to open Readme documentation in a sheet.
///
/// Uses iOS 26 Liquid Glass APIs where available, falling back to standard styling on iOS 17/18.
struct MemberPortfolioView: View {
    @Environment(\.managedObjectContext) private var viewContext

    /// The member whose portfolio is shown; setting it (from a row) triggers navigation via
    /// `navigationDestination(item:)`. Registered here because destinations may not live inside a lazy `List` row.
    /// Not `private`: also set by the PortfolioViaClubs preset in MemberPortfolioView+Screenshot.swift.
    @State var selectedPortfolio: MemberPortfolio? // filled in MerberPortfolioView+Screenshot if in screenshot mode

    /// Single instance shared by all rows and the portfolio destination to avoid repeated WKWebView allocation.
    /// Stored in @State so it survives re-initialization of this view struct.
    @State private var wkWebView = WKWebView()

    /// Used to choose between full club name (regular/iPad) and nickname (compact/iPhone) in the navigation title.
    @Environment(\.horizontalSizeClass) private var horSizeClass

    @ObservedObject private var settingsModel = SettingsViewModel.shared
    /// The text bound to the search field used to filter the (section) list of members
    @State private var searchText: String = ""
    @State private var isSearchPresented = false
    private static let listTopID = "listTop"

    // Screenshot pipeline logic lives in MemberPortfolioView+Screenshot.swift.
    // These stored properties must stay here (property wrappers can't be declared in extensions)
    // and are not `private` so that the extension file can access them.
    //
    // `scrollPresetMembers`: member portfolios of the club targeted by the Clubs/Portfolio presets.
    // The Clubs scroll target is a `Section` keyed by `organization.fullNameTown`, and that
    // section only exists once the club's members (Level 2) are imported — the `Organization`
    // itself (Level 1) loads earlier and is therefore not a sufficient readiness signal.
    // `showingReadmeSheet`: set to true by the Readme preset to present the ReadmeView sheet (#777).
    @FetchRequest(sortDescriptors: [],
                  predicate: NSPredicate(format: "organization_.fullName_ = %@ AND organization_.town_ = %@",
                                         ScreenshotReadiness.clubsTabPresetClub.fullName,
                                         ScreenshotReadiness.clubsTabPresetClub.town),
                  animation: .default)
    var scrollPresetMembers: FetchedResults<MemberPortfolio>
    @State var didApplyPreset = false
    @State var showingReadmeSheet = false

    var body: some View {
        ScrollViewReader { proxy in // proxy variant supports programmatic scrolling
            List { // lists are automatically "Lazy"
                // Section prevents the List from adopting the tip as an implicit section header (all-caps styling).
                Section {
                    // shown only while the club data asks for a newer app (#899); renders nothing otherwise
                    TipView(AppUpdateTip())
                        .tint(.clubsColor) // orange buttons: set before `calloutTipStyle`, so it beats its `.primary`
                        .primaryTipImage() // but a black icon, like the other tips, despite that tint
                        .calloutTipStyle(tint: .clubsColor)

                    // one-shot tip (toolbar → tabs migration); renders nothing once dismissed
                    TipView(TabNavigationTip())
                        .calloutTipStyle(tint: .clubsColor)

                    TipView(ReadmeTip())
                        .calloutTipStyle(tint: .clubsColor)
                }
                .id(Self.listTopID) // where a search scrolls to (#926)
                FilteredMemberPortfoliosView(memberPredicate: settingsModel.settings.memberPredicate,
                                             couldShowMembers: settingsModel.settings.couldShowMembers,
                                             couldShowOrganizationTraits:
                                                 settingsModel.settings.couldShowOrganizationTraits,
                                             searchText: $searchText,
                                             selectedPortfolio: $selectedPortfolio)
            }
            .scrollsToSearchResults(searchText: searchText, listTopID: Self.listTopID) // first: extends List
            .listStyle(.plain)
            .animation(.default, value: searchText) // sections fade in/out as the Search text changes
            .searchable(text: $searchText,
                        isPresented: $isSearchPresented,
                        placement: .navigationBarDrawer(displayMode: .automatic),
                        prompt: String(localized: "Search prompt clubs",
                                       table: "PhotoClubHub.SwiftUI",
                                       bundle: Bundle.main,
                                       comment: """
                                            Field at top of Clubs page that allows the user to filter \
                                            the members based on a person's FullName or Expertise.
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
            .textInputAutocapitalization(.sentences)
            .submitLabel(.done) // currently only works with text fields?
            .autocorrectionDisabled()
            .onAppear { applyScrollPresetIfReady(proxy: proxy) }
            .onChange(of: scrollPresetMembers.count) { _, _ in applyScrollPresetIfReady(proxy: proxy) }
            .task { // hmmmm. Pretty obscure parts of Swift language added here by Claude Code
                let tip = TabNavigationTip()
                // Handle the case where TabNavigationTip was already invalidated before this task runs.
                if case .invalidated = tip.status {
                    TabNavigationTip.isInvalidated = true
                }
                for await status in tip.statusUpdates {
                    if case .invalidated = status {
                        TabNavigationTip.isInvalidated = true
                    }
                }
            }
            .navigationTitle(String(localized: "Clubs",
                                    table: "PhotoClubHub.SwiftUI",
                                    comment: "Title of page showing member portfolios"))
            .statsLineSubtitle() // "412 members in 38 clubs with a member list", under the title (#929)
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
            .sheet(isPresented: $showingReadmeSheet, content: readmeSheetContent) // screenshot pipeline (#777)
        } // ScrollViewReader
    }

}

// MARK: - Previews

// Believe it or not, this preview works.

#Preview {
    NavigationStack {
        MemberPortfolioView()
            .environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
    }
}
