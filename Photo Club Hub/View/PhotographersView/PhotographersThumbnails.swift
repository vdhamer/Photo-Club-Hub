//
//  PhotographersThumbnails.swift
//  Photo Club Hub
//
//  Created by Peter van den Hamer on 09/04/2024.
//

import SwiftUI // for View
import CoreData // for NSFetchRequest
import Photo_Club_Hub_Data // for types like Photographer

// What the People tab shows per photographer. Memberships of template and out-of-scope (rejected) organizations
// follow the "Show template" and "Show out-of-scope" switches, as on the other tabs (#900, #914), with the same
// any-trait rule: the Outlaws' members, a template that is also out of scope, show while either switch is on.
// Inactive organizations stay: by design, the People tab ignores the switch for stopped organizations (#900).
extension Photographer {

    /// The memberships that get a thumbnail: all except those in a template organization unless `showingTemplates`,
    /// and those in an out-of-scope organization unless `showingOutOfScope`. A membership with both traits needs
    /// only one of the two.
    /// `isUsable` skips a membership that pull-to-refresh has just deleted, whose `organization` would trap (#802).
    func peopleTabMemberships(showingTemplates: Bool, showingOutOfScope: Bool) -> [MemberPortfolio] {
        memberships.filter { membership in
            guard membership.isUsable else { return false } // exclude through filtering if not isUsable

            let isTemplate = membership.organization.isTemplate
            let isOutOfScope = membership.organization.status == .rejected
            guard isTemplate || isOutOfScope else { return true } // the People tab has no switch for the rest

            return (isTemplate && showingTemplates) || (isOutOfScope && showingOutOfScope)
        }
    }

    /// Whether the photographer gets a card: not if every membership is left out by `peopleTabMemberships`.
    /// A photographer without any membership does get one.
    func isShownOnPeopleTab(showingTemplates: Bool, showingOutOfScope: Bool) -> Bool {
        guard isUsable else { return false } // avoid reading relationships for a photographer during deletion (#802)

        // A card if there is a thumbnail to show, or if there were no memberships at all
        return peopleTabMemberships(showingTemplates: showingTemplates,
                                    showingOutOfScope: showingOutOfScope).isEmpty == false
            || memberships.contains { $0.isUsable } == false
    }

}

// Shows horizontally scrolling thumbnails (normally 1 or 2) for photographer portfolios, each containing:
//     * image representing the portfolio
//     * role of photographer related to that photo club
//     * buttons (coming) to switch images, and to navigate to portfolio per club

struct PhotographersThumbnails: View {
    /// Observed, not `let`: the card keeps the same Photographer object when a membership is merged in later
    /// (pull-to-refresh loads clubs concurrently), so without observing it SwiftUI sees unchanged inputs and
    /// skips redrawing this row, leaving it one thumbnail short.
    @ObservedObject var photographer: Photographer // who is this about?
    /// The uiLanguage used for the captions, passed on to each `PhotographersThumbnail` (see there).
    let uiLanguage: Language?
    /// Set by tapping a caption or chevron; the screen-level view owns the navigationDestination(item:).
    /// Navigation destinations may not be declared inside lazy containers (List rows, LazyVStack).
    @Binding var selectedPortfolio: MemberPortfolio?
    @ObservedObject var settingsModel = SettingsViewModel.shared

    var body: some View {
        ScrollView(.horizontal, showsIndicators: true) { // 2nd row with images in photographer's "card"
            HStack { // to support multiple portfolio previews in one row
                // Filtered before sorted(): MemberPortfolio's < operator reads photographer and
                // organization, which a membership deleted by pull-to-refresh no longer has, so an
                // unfiltered sorted() traps before the ForEach body ever runs (issue #802).
                let settings = settingsModel.settings
                ForEach(photographer.peopleTabMemberships(showingTemplates: settings.showTemplateOrganizations,
                                                          showingOutOfScope: settings.showOutOfScopeOrganizations)
                            .sorted(),
                        id: \.id) { membership in
                    PhotographersThumbnail(member: membership,
                                           uiLanguage: uiLanguage,
                                           settings: settingsModel.settings,
                                           selectedPortfolio: $selectedPortfolio)
                } // ForEach
            } // HStack to support multiple portfolio previews in one row
            .scrollTargetLayout() // unit of horizontal "smart" scrolling, iOS smart scrolling
        } // ScrollView
        .contentMargins(.horizontal, 43, for: .scrollContent) // iOS 17 smart scrolling
        .contentMargins(.horizontal, 43, for: .scrollIndicators) // iOS 17 smart scrolling
        .contentMargins(.vertical, 10, for: .scrollContent) // iOS 17 smart scrolling
        .scrollTargetBehavior(.viewAligned(limitBehavior: .always)) // iOS 17 smart scrolling
    }
}

// MARK: - Previews

// Believe it or not, these 2 previews actually work.

#Preview("Photographer with Multiple Memberships") {
    @Previewable @State var selectedPortfolio: MemberPortfolio?
    let controller = PersistenceController.preview
    let context = controller.container.viewContext

    // Get first photographer from preview data (should have memberships)
    let personName = PersonName(givenName: "Jan", infixName: "D'", familyName: "Eau1")
    let predicateFormat: String = "givenName_ = %@ AND infixName_ = %@ AND familyName_ = %@" // avoid localization
    let predicate = NSPredicate(format: predicateFormat,
                                argumentArray: [ personName.givenName, personName.infixName, personName.familyName ])
    let fetchRequest = PhotographersThumbnail.makeFetchRequest(predicate: predicate)

    let photographers: [Photographer] = (try? context.fetch(fetchRequest)) ?? [] // nil means absolute failure

    if let photographer = photographers.first {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text(verbatim: "Photographer: \(photographer.fullNameFirstLast)")
                    .font(.headline)
                Divider()

                PhotographersThumbnails(photographer: photographer,
                                        uiLanguage: nil,
                                        selectedPortfolio: $selectedPortfolio)
                    .border(Color.gray.opacity(0.7), width: 1)

                Divider()
                HStack {
                    Spacer()
                    Text(verbatim: "Preview: Horizontal scrolling thumbnails")
                        .font(.caption)
                        .italic()
                        .foregroundStyle(.secondary)
                    Spacer()
                }
            }
            .padding()
        }
        .border(Color.gray.opacity(0.7), width: 1)
    } else {
        Text(verbatim: "No photographer data available")
            .foregroundStyle(.secondary)
            .border(Color.gray.opacity(0.7), width: 1)
    }
}

#Preview("Photographer with Multiple Memberships (live data)") {
    @Previewable @State var selectedPortfolio: MemberPortfolio?
    let controller = PersistenceController.shared
    let context = controller.container.viewContext

    // Get first photographer from live data (should have memberships)
    let personName = PersonName(givenName: "Peter", infixName: "van den", familyName: "Hamer")
    let predicateFormat: String = "givenName_ = %@ AND infixName_ = %@ AND familyName_ = %@" // avoid localization
    let predicate = NSPredicate(format: predicateFormat,
                                argumentArray: [ personName.givenName, personName.infixName, personName.familyName ])
    let fetchRequest = PhotographersThumbnail.makeFetchRequest(predicate: predicate)

    let photographers: [Photographer] = (try? context.fetch(fetchRequest)) ?? [] // nil means absolute failure

    if let photographer = photographers.first {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text(verbatim: "Photographer: \(photographer.fullNameFirstLast)")
                    .font(.headline)

                PhotographersThumbnails(photographer: photographer,
                                        uiLanguage: nil,
                                        selectedPortfolio: $selectedPortfolio)
                    .border(Color.gray.opacity(0.7), width: 1)

                Text(verbatim: "Preview: Horizontal scrolling thumbnails")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .padding()
        }
    } else {
        Text(verbatim: "No photographer data available")
            .foregroundStyle(.secondary)
    }
}
