//
//  FilteredMapsView+Preview.swift
//  Photo Club Hub
//
//  Created by Peter van den Hamer on 30/12/2021.
//

import SwiftUI // for View
import CoreData // for NSManagedObjectContext and NSFetchRequest
import Photo_Club_Hub_Data // for Organization and OrganizationStatus

// MARK: - Previews

// Shows the generated sample organizations of `PersistenceController.preview`, not the real clubs.
// The random coordinates also come from `PersistenceController.preview` and are locations in/nearby the Netherlands.
struct FilteredMapsView_Previews: PreviewProvider {
    static let predicate = Organization.inScopePredicate
    @State static var searchText: String = ""

    // All sample clubs are active, so three pinned ones, shown first, get another status: two ghosts, then an active
    // club, as the rejected one stays hidden (#892). Unsaved, yet later previews in this process may see it (shared).
    static let context: NSManagedObjectContext = {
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
    }()

    static var previews: some View {
        NavigationStack {
            if #available(iOS 26, *) {
                List { // lists are "Lazy" automatically
                    FilteredMapsView(predicate: predicate, couldShowOrganizationTypes: true,
                                     couldShowOrganizationTraits: true, searchText: $searchText)
                        .environment(\.managedObjectContext, context)
                }
                .navigationBarTitle(Text(String("FilteredMapsView"))) // prevent localization
                .searchable(text: $searchText, placement: .toolbar, prompt: Text("Search names and towns"))
                .searchToolbarBehavior(.minimize)
            } else {
                List { // lists are "Lazy" automatically
                    FilteredMapsView(predicate: predicate, couldShowOrganizationTypes: true,
                                     couldShowOrganizationTraits: true, searchText: $searchText)
                        .environment(\.managedObjectContext, context)
                }
                .navigationBarTitle(Text(String("FilteredMapsView"))) // prevent localization
                .searchable(text: $searchText, placement: .toolbar, prompt: Text("Search names and towns"))
            }
        }
    }
}
