//
//  FilteredMemberPortfoliosView+Preview.swift
//  Photo Club Hub
//
//  Created by Peter van den Hamer on 29/12/2021.
//

import SwiftUI // for View
import Photo_Club_Hub_Data // for MemberPortfolio and PersistenceController

// Show the fictional sample members of `PersistenceController.preview`, not the production data:
// 10 photographers called Jan D'Eau1 to Jan D'Eau10, each a member of 2 clubs.

#Preview("No search") { // all clubs, with the stats line as the subtitle (iOS 26 and later)
    ClubsListPreview(searchText: "")
}

#Preview("Search") { // only Jan D'Eau8, with the stats line as a row
    ClubsListPreview(searchText: "8")
}

#Preview("No matches") { // the hint for an empty list, with the stats line as a row
    ClubsListPreview(searchText: "xyz")
}

/// The list of members per club, inside a simplified version of the Clubs tab.
///
/// Tapping a row does not navigate: the matching `navigationDestination(item:)` is in the real parent view,
/// `MemberPortfolioView`, which is not part of these previews.
private struct ClubsListPreview: View {
    @State private var searchText: String
    @State private var isSearchPresented: Bool
    @State private var selectedPortfolio: MemberPortfolio?
    private let memberPredicate = NSPredicate(format: "photographer_.givenName_ = %@", argumentArray: ["Jan"])

    /// - Parameter searchText: the text to start with. If not empty, the search field is open from the start,
    ///   because an open search field hides the title and subtitle, as it does in the app.
    init(searchText: String) {
        _searchText = State(initialValue: searchText)
        _isSearchPresented = State(initialValue: !searchText.isEmpty)
    }

    var body: some View {
        NavigationStack {
            List { // lists are "Lazy" automatically
                FilteredMemberPortfoliosView(memberPredicate: memberPredicate,
                                             couldShowMembers: true,
                                             couldShowOrganizationTraits: true,
                                             searchText: $searchText,
                                             selectedPortfolio: $selectedPortfolio)
            }
            .navigationTitle(Text(verbatim: "FilteredMemberPortfoliosView")) // no localization (only used for preview)
            .statsLineSubtitle() // the stats line, under the title as on the Clubs tab (#929)
            .searchable(text: $searchText,
                        isPresented: $isSearchPresented,
                        placement: .navigationBarDrawer(displayMode: .automatic), // as in the app
                        prompt: Text(verbatim: "Search names (preview)"))
        }
        .environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
    }
}
