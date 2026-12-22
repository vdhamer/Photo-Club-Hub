//
//  MapsView.swift
//  Photo Club Hub
//
//  Created by Peter van den Hamer on 07/01/2022.
//

import CoreData // for NSManagedObjectContext, FetchRequest
import SwiftUI  // for View
import TipKit   // for TipView
import Photo_Club_Hub_Data // for types like Organization

/// A scroll-based view that displays photo clubs and museums with maps and markers showing their locations.
///
/// - Presents a `FilteredOrganizationView` inside a SwiftUI `ScrollView` with a `LazyVStack`.
/// - Leaves explaining an empty screen to `FilteredMapsView`, which is the only place that knows both
///   the filtered and the unfiltered count, and whether a load pass is under way (#821).
/// - Supports pull-to-refresh to delete and then reimport Core Data entities.
/// - Requests location authorization (once) and starts location updates while the view is visible.
///
struct MapsView: View {
    @Environment(\.managedObjectContext) private var viewContext

    /// A wrapper that mainly holds a Preferences struct
    @ObservedObject var modelToHoldSettings = SettingsViewModel.shared
    @State private var searchText: String = ""
    @State private var isSearchPresented = false
    /// Tracks user location to enable the user-location annotation on the map.
    @State private var locationManager = LocationManager()

    /// Organizations fetched only so the screenshot preset can wait for them to arrive; sorting is
    /// irrelevant for counting. Not `private`: read by the preset in MapsView+Screenshot.swift.
    @FetchRequest(
        sortDescriptors: [], // organizations is only used for counting, so sorting doesn't matter
        animation: .default)
    var organizations: FetchedResults<Organization>

    // Screenshot pipeline (#776) — the logic lives in MapsView+Screenshot.swift. These stored
    // properties must stay here (property wrappers can't be declared in extensions) and are
    // not `private` so that the extension file can access them.
    @State var didApplyPreset = false
    @State var scrollPositionID: OrganizationID? // the club at the top; set in MapsView+Screenshot, read by a search
    private static let listTopID = "listTop"
    @State private var listFullHeight: CGFloat = 0 // for the height of each card's map (#921)
    @State private var isAtListTop = true // the title shows only at the top of the list (#921) for viewAligned reasons
    private let mapsTitle = String(localized: "Maps",
                                   table: "PhotoClubHub.SwiftUI",
                                   comment: "Tab bar label for the maps showing organizations")

    var body: some View {
        ScrollView(.vertical, showsIndicators: true) {

            LazyVStack(alignment: .leading, spacing: 12) {
                // Shown only while the user has denied this app the location (#889).
                // Above `FilteredMapsView`, so it also shows when the list is empty. Renders nothing otherwise.
                TipView(LocationDeniedTip())
                    .calloutTipStyle(tint: .mapsColor)
                    .padding(.horizontal) // the organization cards bring their own padding; a tip doesn't

                /// This is where the List of Photographers is generated.
                /// So the most relevant stuff happens in FilteredMapsView
                FilteredMapsView(
                    predicate: modelToHoldSettings.settings.organizationPredicate,
                    couldShowOrganizationTypes: modelToHoldSettings.settings.couldShowOrganizationTypes,
                    couldShowOrganizationTraits: modelToHoldSettings.settings.couldShowOrganizationTraits,
                    searchText: $searchText)
            }
            .scrollTargetLayout()
            .id(Self.listTopID) // where a search scrolls to (#926)

            VStack(alignment: .leading) {
                Text("Organizations_Caption_1",
                     tableName: "PhotoClubHub.SwiftUI",
                     comment: "Shown in gray at the bottom of the Organizations page (1/3).")
                Divider()
                Text("Organizations_Caption_2",
                     tableName: "PhotoClubHub.SwiftUI",
                     comment: "Shown in gray at the bottom of the Organizations page (2/3).")
                Divider()
                Text("Organizations_Caption_3",
                     tableName: "PhotoClubHub.SwiftUI",
                     comment: "Shown in gray at the bottom of the Organizations page (3/3).")
            }
            .foregroundColor(Color.secondary)
            .padding(.horizontal)
        } // ScrollView
        .scrollsToSearchResults(searchText: searchText, // first modifier, as an extension of ScrollView
                                listTopID: Self.listTopID, topCardID: scrollPositionID)

        .environment(\.locationAccess, locationManager.access) // MapsViewMap hides its location button without it
        .environment(\.mapsListFullHeight, listFullHeight)
        .onGeometryChange(for: CGFloat.self) { geometryProxy in
            // Size plus safe area: the whole list, including the parts under the bars. Unlike the size alone, this
            // stays the same while the large title shrinks during a scroll.
            geometryProxy.size.height + geometryProxy.safeAreaInsets.top + geometryProxy.safeAreaInsets.bottom
        } action: { newHeight in
            listFullHeight = newHeight
        }
        .scrollTargetBehavior(.cardAligned) // a flick stops on a card edge (#921)
        .animation(.default, value: searchText) // maps fade in/out as the Search text changes
        .searchable(text: $searchText,
                    isPresented: $isSearchPresented,
                    placement: .navigationBarDrawer(displayMode: .automatic),
                    prompt: String(localized: "Search prompt maps",
                                   table: "PhotoClubHub.SwiftUI",
                                   bundle: Bundle.main,
                                   comment: """
                                            Field on the Organizations page that allows the user to filter \
                                            the members based on a fragment of the organization name or town.
                                            """))
        .refreshable { // for pull-to-refresh
            await ClubLoadCoordinator.shared.refresh(viewContext: viewContext)
        }
        .task { // runs while the Maps tab is on screen; cancelled when its ScrollView disappears
            // Asks for location access if needed (details how depends on the iOS version, see LocationManager),
            // then follows the location.
            // Nothing in this block after startCurrentLocationUpdates() runs until the task is cancelled.
            try? await locationManager.startCurrentLocationUpdates()
        }
        .scrollPosition(id: $scrollPositionID, anchor: .top) // .top: the card whose top is at the top (#926)
        .onAppear { applyScrollPresetIfReady() }
        .onChange(of: organizations.count) { _, _ in applyScrollPresetIfReady() }
        // Show title only if we are at the top of the list.
        // On some screens (the folded iPhone Duo, the open one in landscape) iOS hides
        // the navigation bar on a flick down and brings it back, title and all, on a flick up, taking room
        // from the cards: a card then no longer fits, and the flick can't stop on its edge. Where the bar holds
        // nothing but the title, an empty title (apparently) keeps it hidden (#921).
        .modifier(TracksListTop(isAtListTop: $isAtListTop))
        .navigationTitle(isAtListTop ? mapsTitle : "") // always "Maps", like the tab: the subtitle says what is counted
        .statsLineSubtitle(isSubTitleShown: isAtListTop) // provide content of the stats line, under the title (#929)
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
        .autocapitalization(.sentences)
        .disableAutocorrection(true)
    }

}

/// Sets `isAtListTop` to whether the list is scrolled to (near) its top. On iOS 17 it stays `true` (#921).
///
/// The two thresholds lie far apart on purpose. Showing or hiding the title makes the navigation bar, with the
/// Search field in it, change size, and that moves the list. With a single threshold, that move could cross it
/// again and flip the title back, over and over: the app froze near the top of the list.
private struct TracksListTop: ViewModifier {
    @Binding var isAtListTop: Bool

    private static let showBelow: CGFloat = 10 // points from the top of the list
    private static let hideAbove: CGFloat = 250 // more than the bar and the Search field can change by

    func body(content: Content) -> some View {
        if #available(iOS 18, *) {
            content.onScrollGeometryChange(for: CGFloat.self) { geometry in
                geometry.contentOffset.y + geometry.contentInsets.top // distance from the top of the list
            } action: { _, distance in
                if distance < Self.showBelow, !isAtListTop {
                    isAtListTop = true
                } else if distance > Self.hideAbove, isAtListTop {
                    isAtListTop = false
                }
            }
        } else {
            content
        }
    }
}

// MARK: - Previews

// Believe it or not, the following Preview actually works.
#Preview {
    NavigationStack {
        MapsView()
            .environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
    }
}
