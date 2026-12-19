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
        .scrollTargetBehavior(.viewAligned) // iOS 17 smart scrolling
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
        .navigationTitle(modelToHoldSettings.settings.organizationLabel())
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                ReadmeButton()
            }
            ToolbarItem(placement: .topBarTrailing) {
                Button { isSearchPresented = true } label: {
                    Image(systemName: "magnifyingglass")
                }
            }
        }
        .autocapitalization(.sentences)
        .disableAutocorrection(true)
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
