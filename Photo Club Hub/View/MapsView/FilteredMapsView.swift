//
//  FilteredMapsView.swift
//  Photo Club Hub
//
//  Created by Peter van den Hamer on 30/12/2021.
//

import SwiftUI // for View
import MapKit // for MKMapItem
import CoreData // for NSFetchRequest
import Photo_Club_Hub_Data // for types like Organization

/// The list part of the Maps tab: one `MapsViewCard` per club or museum that passes the Settings switches and the
/// search field, preceded by a count line and, when nothing is shown, a hint that says why.
///
/// `MapsView` places it inside its `LazyVStack`. `body` has no container of its own, so the count line, the hint
/// and the cards become siblings in that stack, which is what lets the stack create cards lazily while scrolling.
/// A card that appears may also start a one-time reverse geocode of its town into the app's language (#827).
@MainActor
struct FilteredMapsView: View {

    /// From `SettingsStruct`: true if clubs or museums are switched on. If false, the empty list says why.
    private let couldShowOrganizationTypes: Bool
    /// From `SettingsStruct`: true if any organization trait is switched on (#900). If false, the empty list says why.
    private let couldShowOrganizationTraits: Bool

    /// The organizations that pass the Settings switches, in display order: pinned first, then by type, name and town.
    /// Not yet searched (see `filteredOrganizations`). Each card gets this whole list, to show every marker on its map.
    @FetchRequest var fetchedOrganizations: FetchedResults<Organization>

    /// Unfiltered query that answers one question: does the data store hold *any* organization at all?
    /// That separates "nothing has been loaded" from "your filters hide everything", which the above
    /// FetchRequest cannot distinguish because its own predicate is one of the suspects (#821).
    /// Only `isEmpty` is ever read — never a relationship — so it stays clear of the deleted-row
    /// accessors that `isUsable` guards against (#802).
    @FetchRequest(fetchRequest: {
        let request = Organization.fetchRequest()
        request.sortDescriptors = [] // required: @FetchRequest traps on a request with nil sortDescriptors
        request.fetchLimit = 1       // one row is enough to answer "any?"
        return request
    }()) private var anyOrganizationProbe: FetchedResults<Organization>

    /// The language these cards are shown and searched in: the app's own resolved uiLanguage
    /// (see `Language.interfaceLanguageRequest`).
    ///
    /// A `@FetchRequest` rather than a lookup per card: SwiftUI maintains it, so the row is not
    /// re-fetched on every body evaluation. Empty only if `Language.initConstants` has not run.
    @FetchRequest(fetchRequest: Language.interfaceLanguageRequest)
    private var uiLanguages: FetchedResults<Language> // fetchRequests returns array, although this holds only 1

    /// Never directly read: it exists only so that any geocoded town or country, new or changed, redraws the cards.
    /// `fetchedOrganizations` alone misses an address rewritten in place: a fetch request reports changes to its
    /// own objects, not to the contents of their related records (#862). That happens two ways.
    /// A club that relocates does change the Organization, so the card redraws at once, but with the old town,
    /// because the re-geocode `needsGeocoding` triggers from the new coordinates lands later and touches only the
    /// `LocalizedAddress`. And a re-geocode of unchanged coordinates can still return a different name, once Apple's
    /// database records a rename or a redrawn border: there no Organization changes at all. Only a coordinate change
    /// triggers a re-geocode today, so that second case waits for a scheduled re-check.
    /// A first translation instead creates a row, which changes the Organization's to-many relationship: that case
    /// reached `fetchedOrganizations` too, but no longer depends on it.
    @FetchRequest(sortDescriptors: [])
    private var localizedAddresses: FetchedResults<LocalizedAddress>

    /// The Maps tab's search field, owned by `MapsView`. Read only: an empty string means no search.
    private let searchText: Binding<String>

    /// Builds the fetch request from the caller's predicate. SwiftUI runs this again each time `MapsView`'s `body`
    /// runs, for example after a Settings switch changes, and the fetch request then picks up the new predicate.
    ///
    /// - Parameters:
    ///   - predicate: selects organizations by type and trait, as the Settings switches are set.
    ///   - couldShowOrganizationTypes, couldShowOrganizationTraits: only choose the hint for an empty list;
    ///     the predicate already applies these switches.
    ///   - searchText: the search field's text, applied in Swift after the fetch.
    init(predicate: NSPredicate,
         couldShowOrganizationTypes: Bool,
         couldShowOrganizationTraits: Bool,
         searchText: Binding<String>) {
        let sortDescriptors: [SortDescriptor] = [
            SortDescriptor(\Organization.pinned, order: .reverse), // pinned clubs first
            SortDescriptor(\Organization.organizationType_?.organizationTypeName_, order: .forward),
            SortDescriptor(\Organization.fullName_, order: .forward), // photoclubID=name&town
            SortDescriptor(\Organization.town_, order: .forward)
        ]

        _fetchedOrganizations = FetchRequest<Organization>(
            sortDescriptors: sortDescriptors, // replaces previous fetchRequest
            predicate: predicate,
            // No animation during a load: with an unlocked map, which draws all markers, animated updates kept the
            // main thread busy for minutes (#906). Read during `MapsView`'s `body`, so that reruns when a load ends.
            animation: ClubLoadCoordinator.shared.isLoadingOrPending ? nil : .easeIn
        )
        self.couldShowOrganizationTypes = couldShowOrganizationTypes
        self.couldShowOrganizationTraits = couldShowOrganizationTraits
        self.searchText = searchText
    }

    /// The count line, the hint for an empty list (if any), and one card per organization, without a container:
    /// they become rows of the caller's `LazyVStack`.
    var body: some View {
        // Filtered once per `body` and handed to the three uses below. With search text the filter is slow
        // (it tokenizes organization names), and during a reload every save redraws this view (#901).
        let filtOrganizations = filteredOrganizations
        ItemFilterStatsView(filteredCount: filtOrganizations.count,
                            unfilteredCount: fetchedOrganizations.count,
                            unit: .organization)
        // Like a `guard`: deal with the reasons the screen could be empty, then get on with the happy flow below.
        // Every reason but `.listHasRows` implies the ForEach is empty, so the two never both show.
        EmptyListHint(reason: emptyListReason(for: filtOrganizations),
                      tint: .mapsColor,
                      wording: { hintText(for: $0) }) // not `hintText`: previews fail to compile it
            .padding(.horizontal) // the organization cards bring their own padding; a callout doesn't.
        ForEach(organizationRows(for: filtOrganizations)) { row in // for each club or museum...
            let filteredOrganization = row.organization

            /// `flipImageFlag` is flipped by tapping on image. It reverses the image to an alternative image.
            @State var flipImageFlag: Bool = false

            MapsViewCard(organization: filteredOrganization,
                         uiLanguage: uiLanguages.first,
                         fetchedOrganizations: fetchedOrganizations) // to show all markers within map scope
            .id(row.id)
            .onAppear {
                // on main queue (avoid accessing NSManagedObjects on background thread!)
                let clubName = filteredOrganization.fullName
                let town = filteredOrganization.town // unlocalized
                let coordinates = filteredOrganization.coordinates

                // Apple's geocoder is rate limited, so don't spend a request re-deriving a name already
                // stored. A card re-appears every time it is added to the hierarchy again (#827).
                guard let uiLanguage = uiLanguages.first else { return } // Language table not seeded yet
                guard Self.needsGeocoding(filteredOrganization, for: uiLanguage) else { return }
                let isoCode = uiLanguage.isoCode

                // Deliberately outlives the card. `.onAppear` does not await this, and nothing cancels it
                // when the card scrolls away: but, by then, the rate-limited request has already been spent,
                // so abandoning it would discard an answer worth keeping for every later appearance and every
                // later launch — this fills the cache, not just this card. The guard above means it runs at
                // most once per organization per language. At least, until the entire database content is wiped
                // but that is increasingly unnecessary/discouraged in the app's roadmap.
                // Both awaited methods are `@MainActor`-isolated, because `FilteredMapsView` is,
                // so detaching keeps `.onAppear` from waiting but does not move the work off the main thread.
                Task.detached {
                    var localizedTown: String
                    var localizedCountry: String?
                    do {
                        let (locality, nation) = // can be (nil, nil) for Chinese location or Chinese user location
                            try await reverseGeocode(coordinates: coordinates, isoCode: isoCode)
                        localizedTown = locality ?? town // unlocalized as fallback for localized → String
                        localizedCountry = nation // optional String
                        // Nothing consumes the result, and nothing needs to: the background save merges
                        // into the container's `viewContext` (`automaticallyMergesChangesFromParent`, set in
                        // `PersistenceController`) and the `localizedAddresses` watch re-renders the card. The
                        // await only keeps this task alive until the save has landed.
                        await updateTownCountry(
                            clubName: clubName, town: town, languageIsoCode: isoCode,
                            addressFields: LocalizedAddressFields(
                                localizedTown: localizedTown,
                                localizedCountry: localizedCountry ?? LocalizedAddress.unknownCountry),
                            coordinates: coordinates)
                    } catch {
                        print("ERROR: could not reverseGeocode (\(coordinates.latitude), \(coordinates.longitude))")
                    }
                }
            }
            .accentColor(.mapsColor)
            .listRowSeparator(.hidden)
            .padding()
            .border(Color(.darkGray), width: 0.5)
            .background(Color(.secondarySystemBackground)) // compatible with light and dark mode
        } // ForEach (filteredOrganization)
    } // body

    // MARK: - explaining an empty FilteredMapsView screen to the user

    /// Picks the single reason the screen is empty. The priority order itself lives in
    /// `EmptyListReason.resolve`, shared with Clubs and People; only the inputs below are specific to
    /// this screen.
    ///
    /// `MapsView` used to make this call from a single `organizations.isEmpty` test on the *unfiltered*
    /// fetch, which could only ever answer `databaseEmpty` — so it stayed silent on both filter cases and
    /// flashed "pull down to reload" during the pull-to-refresh that had just emptied the store (#821).
    ///
    /// - Parameter organizations: the filtered list that `body` computed, so the search isn't run again here.
    private func emptyListReason(for organizations: [Organization]) -> EmptyListReason {
        EmptyListReason.resolve(hasVisibleRows: !organizations.isEmpty,
                                allCategoriesOff: !(couldShowOrganizationTypes && couldShowOrganizationTraits),
                                storeIsEmpty: anyOrganizationProbe.isEmpty,
                                searchIsEmpty: searchText.wrappedValue.isEmpty)
    }

    /// The wording for each reason that has any. `nil` covers the two cases where the screen should stay
    /// silent: organizations are on display, or a pull-to-refresh is in progress and its spinner said it.
    private func hintText(for reason: EmptyListReason) -> Text? {
        switch reason {

        case .listHasRows, .refreshing, .buildingDatabase:
            return nil

        // Clubs and museums come first: while both are off, the Settings tab hides the other four toggles.
        case .noCategoriesEnabled where couldShowOrganizationTypes == false:
            return Text("""
                        Warning: \
                        all organization categories (Clubs and Museums) are disabled in the Settings tab. \
                        To see maps, please enable at least one of them.
                        """,
                        tableName: "PhotoClubHub.SwiftUI",
                        comment: "Hint to the user if all of the Organization toggles are disabled.")

        case .noCategoriesEnabled:
            return Text("""
                        Warning: \
                        standard, inactive, template and out-of-scope organizations \
                        are all switched off in the Settings tab. \
                        To see maps, please switch on at least one of them.
                        """,
                        tableName: "PhotoClubHub.SwiftUI",
                        comment: """
                                 Hint to the user if the Show standard, inactive, template and out-of-scope toggles \
                                 are all off.
                                 """)

        case .databaseEmpty: // wording unchanged from the NoClubsText this replaced, translations included
            return Text("""
                        No photo clubs or museums appear to be currently loaded.
                        Try dragging down the Organizations screen to reload the default clubs.
                        """,
                        tableName: "PhotoClubHub.SwiftUI",
                        comment: "Hint to the user if the database returns zero Organizations.")

        case .searchFilterTooStrict:
            return Text("""
                        To see clubs or museums here, please adapt the Search filter \
                        or enable additional categories in the Settings tab.
                        """,
                        tableName: "PhotoClubHub.SwiftUI",
                        comment: "Hint to the user if zero Organizations remain visible with Search filter in use.")

        case .categoriesTooStrict:
            return Text("""
                        To see clubs and museums here, please enable additional categories \
                        in the Settings tab.
                        """,
                        tableName: "PhotoClubHub.SwiftUI",
                        comment: "Hint to the user if the database returns zero Organizations, empty Search filter.")
        }
    }

    /// Stores one geocoded address: creates or updates the `LocalizedAddress` row for this organization
    /// in this language, on a private background context.
    ///
    /// Everything arrives as values rather than as objects because `NSManagedObject` is not `Sendable` and
    /// is bound to the context that fetched it. So the organization and the language are re-found here, in
    /// the background context, from keys the caller captured on the main queue before detaching.
    ///
    /// - Parameters:
    ///   - clubName: the organization's `fullName`. Together with `town` it is the store's unique
    ///     identifier of an `Organization`, so the pair re-finds exactly one row.
    ///   - town: the *unlocalized* town from the JSON — the second half of that key, not the geocoded name.
    ///   - languageIsoCode: the language the address was derived in, used to re-find the `Language` row.
    ///     A string rather than a `Language`, for the sendability reason above.
    ///   - addressFields: the geocoded town and country. Bundled into one value because the five
    ///     parameters here are SwiftLint's limit, which is what that type exists for.
    ///   - coordinates: the coordinates the address was derived from. Stored as `prevCoordinates`, so a
    ///     club that later moves is geocoded again rather than keeping a name for where it used to be.
    private func updateTownCountry(clubName: String, town: String, languageIsoCode: String,
                                   addressFields: LocalizedAddressFields,
                                   coordinates: CLLocationCoordinate2D) async {

        let bgContext = PersistenceController.shared.container.newBackgroundContext() // background thread
        bgContext.name = "save reverseGeocode \(clubName)"
        bgContext.mergePolicy = NSMergePolicy.mergeByPropertyObjectTrump

        bgContext.performAndWait { // block must be synchronous and CoreData operations must occur on bgContext thread
            let fetchRequest: NSFetchRequest<Organization>
            fetchRequest = Organization.fetchRequest()

            // Create the component predicates
            let clubPredicate = NSPredicate(format: "fullName_ = %@", clubName)
            let townPredicate = NSPredicate(format: "town_ = %@", town)

            fetchRequest.predicate = NSCompoundPredicate(
                andPredicateWithSubpredicates: [clubPredicate, townPredicate]
            )

            let photoClub = try? bgContext.fetch(fetchRequest).first
            guard let photoClub else {
                print("ERROR: couldn't find photo club in CoreData query")
                return
            }

            print("""
                  Photo Club: \(photoClub.fullName), \(photoClub.town) -> \
                  \(addressFields.localizedTown), \(addressFields.localizedCountry) [\(languageIsoCode)]
                  """)

            guard let language = Language.find(context: bgContext, isoCode: languageIsoCode) else {
                print("ERROR: no Language row for \(languageIsoCode); cannot store a localized address")
                return
            }

            // `findCreateUpdate` compares before assigning and records `prevCoordinates`, so an unchanged
            // re-geocode leaves the row clean and a club that moved is detected next time (#827).
            LocalizedAddress.findCreateUpdate(
                bgContext: bgContext,
                organization: photoClub,
                language: language,
                newLocalizedAddressFields: addressFields,
                newCoordinates: coordinates)

            guard bgContext.hasChanges else { return }
            do {
                try bgContext.save() // persist the localized address for this (organization × language)
            } catch {
                print("""
                      ERROR: could not save \(addressFields.localizedTown) for \(clubName) to CoreData
                      """)
            }
        }
    }

    /// `fetchedOrganizations` narrowed to what the cards show: the usable ones that match the search field, if any.
    ///
    /// `isUsable` keeps rows that pull-to-refresh has just deleted out of the view tree: their
    /// relationships are already nullified, so rendering them trips the accessors (issue #802).
    private var filteredOrganizations: [Organization] {
        if searchText.wrappedValue.isEmpty {
            return fetchedOrganizations.filter { organization in
                organization.isUsable
            }
        } else {
            return fetchedOrganizations.filter { organization in
                organization.isUsable && matchesSearchText(organization) }
        }
    }

    /// Applies the search field to one organization (see `matches`, in FilteredMapsView+Search.swift).
    private func matchesSearchText(_ organization: Organization) -> Bool {
        Self.matches(organization, searchText: searchText.wrappedValue, uiLanguage: uiLanguages.first)
    }

    /// The rows of the `ForEach`, each with its identity already computed to rule out race conditions.
    ///
    /// SwiftUI may lay out the `LazyVStack` on a background thread of its own, and then asks each row for its
    /// identity there. `Organization.id` reads Core Data attributes, which is only allowed on the main thread:
    /// on iPadOS 26 (proven, but possibly iOS 26 too) this tripped Core Data's thread checker during a scroll.
    /// This checker (scheme settings) only applies when the app is launched from Xcode.
    /// This function runs in `body`, on the main thread, so the background thread only reads a stored value.
    /// The identity stays name and town rather than `objectID`, so a card keeps its state (lock, delay)
    /// when pull-to-refresh recreates its organization (#802).
    ///
    /// - Parameter organizations: the filtered list that `body` computed, so the search isn't run again here.
    private func organizationRows(for organizations: [Organization]) -> [OrganizationRow] {
        organizations.map { organization in
            OrganizationRow(id: organization.id, organization: organization)
        }
    }

}

/// One row of `FilteredMapsView`: an organization with its identity, computed on the main thread.
private struct OrganizationRow: Identifiable {
    let id: OrganizationID
    let organization: Organization
}

extension FilteredMapsView { // reverse GeoCoding

    /// True when this organization has no localized address in `language`, or when it has moved since
    /// the stored one was derived.
    ///
    /// A row is per (organization × language), so unlike the deprecated single-slot columns this cannot
    /// serve a name in the wrong language: a device switched to another supported language simply finds
    /// no row and geocodes afresh. `prevCoordinates` covers the other staleness — a club whose
    /// coordinates changed in the JSON — which the columns could not express at all (#827).
    static func needsGeocoding(_ organization: Organization, for language: Language) -> Bool {
        guard let address = organization.localizedAddress(for: language) else { return true }
        return address.prevCoordinates != organization.coordinates
    }

    /// Reverse-geocodes in `isoCode` rather than in whatever the device implies, so the stored name is a
    /// decision rather than an accident. Mirrors `OrganizationGeocoder`, which sets `preferredLocale` per
    /// language as it loops over the languages the site publishes in (#827).
    private func reverseGeocode(coordinates: CLLocationCoordinate2D,
                                isoCode: String) async throws -> (city: String?, country: String?) {
        let geocoder = CLGeocoder()
        let location = CLLocation(latitude: coordinates.latitude,
                                  longitude: coordinates.longitude)

        guard let placemark = try await geocoder.reverseGeocodeLocation(
            location, preferredLocale: Locale(identifier: isoCode)).first else {
            throw CLError(.geocodeFoundNoResult)
        }

        let town: String? = placemark.locality
        let country: String? = placemark.country
        return (town, country)
    }

}
