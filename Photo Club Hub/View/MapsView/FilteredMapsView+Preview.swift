//
//  FilteredMapsView+Preview.swift
//  Photo Club Hub
//
//  Created by Peter van den Hamer on 30/12/2021.
//

import SwiftUI // for View
import CoreData // for NSManagedObjectContext and NSFetchRequest
import Photo_Club_Hub_Data // for Organization, OrganizationStatus and OrganizationTrait

// Shows the fictional sample organizations of `PersistenceController.preview`, not the production data.
// The coordinates also come from `PersistenceController.preview` and are randomly scattered around the Netherlands.
#Preview {
    @Previewable @State var searchText: String = ""
    let context = previewContextWithStatuses()

    NavigationStack {
        List { // lists are "Lazy" automatically
            // Every trait, like the app with all its trait switches on, so the out-of-scope club shows too.
            FilteredMapsView(predicate: Organization.predicate(including: Set(OrganizationTrait.allCases)),
                             couldShowOrganizationTypes: true,
                             couldShowOrganizationTraits: true,
                             searchText: $searchText)
                .environment(\.managedObjectContext, context)
        }
        .navigationBarTitle(Text(String("FilteredMapsView"))) // avoid localization
        .listLengthSubtitle() // the count line, under the title as on the Maps tab (#929)
        .searchable(text: $searchText,
                    placement: .navigationBarDrawer(displayMode: .automatic), // as in the app
                    prompt: Text(verbatim: "Search names and towns (preview)"))
    }
}

/// The preview's context, with three of the four pinned sample clubs given another status.
///
/// All sample clubs start as active, and ones that are pinned are listed first. "pinned: (photographerIndex % 4 == 0)"
/// So PhotoClub4A and 4B become ghosts (inactive and possibly inactive), 8A becomes out of scope, and 8B stays active.
/// The changes are not saved, but other previews in this process share the context and may see them.
/// Running it again sets the same statuses, so it doesn't matter how often the preview is rebuilt.
@MainActor
private func previewContextWithStatuses() -> NSManagedObjectContext {
    let context = PersistenceController.preview.container.viewContext

    let statuses: [String: OrganizationStatus] = ["PhotoClub4A": .inactive,
                                                  "PhotoClub4B": .possiblyInactive,
                                                  "PhotoClub8A": .rejected]
    for (fullName, status) in statuses {
        let fetchRequest = NSFetchRequest<Organization>(entityName: "Organization")
        fetchRequest.predicate = NSPredicate(format: "fullName_ == %@", fullName)
        for organization in (try? context.fetch(fetchRequest)) ?? [] {
            organization.status_ = status.rawValue
        }
    }
    return context
}
