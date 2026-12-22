//
//  ItemFilterStatsView.swift
//  Photo Club Hub
//
//  Created by Peter van den Hamer on 30/03/2024.
//

import SwiftUI

/// The stats line of a list: a count with proper pluralization, and an "(of X)" suffix
/// when a search hides part of the list. See the Preview.
///
/// As a view, it is a small right-aligned row above the list.
/// On iOS 26 and later, that row is shown only during a search.
/// Otherwise the navigation subtitle shows the same text, left-aligned (see `statsLineSubtitle`, #929).
/// On iOS 17 and 18, the row is always shown.
///
/// Examples (English):
/// - "123 organizations"
/// - "12 organizations (of 123)"
/// - "1 photographer (of 123)"
/// - "412 members in 38 clubs with a member list" (with `inClubs`)
/// - "3 members in 2 clubs with a member list (of 412)" (with `inClubs`)
struct ItemFilterStatsView: View {

    // MARK: - Init

    private let unit: ElementTypeEnum   // What we're counting: selects the localized string
    private let filteredCount: Int      // Number of items after filtering
    private let unfilteredCount: Int    // Total number of items before filtering
    private let clubCount: Int?         // Number of clubs the (filtered) items belong to. Nil if not shown.

    /// - Parameter clubCount: if given, the number of clubs the counted items belong to, as in
    ///   "12 members in 3 clubs with a member list" on the Clubs tab. Only the items count toward "(of 123)".
    init(filteredCount: Int, unfilteredCount: Int, unit: ElementTypeEnum, inClubs clubCount: Int? = nil) {
        self.filteredCount = filteredCount
        self.unfilteredCount = unfilteredCount
        self.unit = unit
        self.clubCount = clubCount
    }

    /// Observed for consistency with every other view that reads the settings (see `SettingsViewModel.shared`).
    /// Not observing it would not cause a visible bug here: the "Show clubs" and "Show museums" settings also change
    /// `unfilteredCount`, the "(of 156)" part, so this view gets new inputs and is redrawn anyway.
    @ObservedObject private var settingsModel = SettingsViewModel.shared

    // MARK: - SwiftUI body

    var body: some View {
        Text(verbatim: fullText)
            .multilineTextAlignment(.trailing) // for text that wraps, on a narrow screen or in a large size
            .frame(maxWidth: .infinity, alignment: .trailing)
            .foregroundStyle(.secondary) // enough contrast?
            .padding(.trailing)
            .font(.callout) // small font
    }

    /// The stats line as a string, such as "12 organizations (of 123)".
    /// Used by this view and by the navigation subtitle.
    var fullText: String { statsLine(isShort: false) }

    /// A shorter stats line, for the subtitle once the navigation bar has collapsed,
    /// where the toolbar buttons leave less room: "12 members in 3 clubs", without "with a member list" (#929).
    /// The same as `fullText` when no club count was given.
    var shortText: String { statsLine(isShort: true) }

    private func statsLine(isShort: Bool) -> String {
        var basicStatsString = localizedCount(filteredCount, unit: unit)
        if let clubCount {
            let clubCountString = localizedCount(clubCount, unit: .club)
            basicStatsString = isShort
                ? String(localized: "\(basicStatsString) in \(clubCountString)",
                         table: "PhotoClubHub.SwiftUI",
                         comment: "Clubs tab stats line once its title has collapsed: \"12 members in 3 clubs\"")
                : String(localized: "\(basicStatsString) in \(clubCountString) with a member list",
                         table: "PhotoClubHub.SwiftUI",
                         comment: "Stats line of the Clubs tab: \"12 members in 3 clubs with a member list\"")
        }
        if filteredCount == unfilteredCount { // no filter active
            return basicStatsString
        } else {
            let unfilteredCountString = String(localized: "(of \(unfilteredCount))",
                                               table: "PhotoClubHub.SwiftUI",
                                               comment: "Suffix showing effect of filtering via \"(of 123)\"")
            return "\(basicStatsString) \(unfilteredCountString)"
        }
    }

    // MARK: - Utilities

    /// Returns a localized, properly pluralized count string for the given element type.
    /// For `.organization`, the effective unit may be remapped to `.club` or `.museum`
    /// based on the Settings toggles (e.g., when museums are switched off).
    ///
    /// - Parameters:
    ///   - count: The number of elements.
    ///   - unit: The element type to describe (e.g., `.organization`, `.photographer`).
    /// - Returns: A localized string such as "12 organizations" or "1 photographer".
    private func localizedCount(_ count: Int, unit: ElementTypeEnum) -> String {
        switch unit {

        case .photographer:
            return String(localized: "\(count) photographer",
                          table: "PhotoClubHub.SwiftUI",
                          comment: "Stats line of the People tab: number of photographers")

        case .club:
            return String(localized: "\(count) club",
                          table: "PhotoClubHub.SwiftUI",
                          comment: "Stats line of the Maps and Clubs tabs: number of clubs")

        case .museum:
            return String(localized: "\(count) museum",
                          table: "PhotoClubHub.SwiftUI",
                          comment: "Stats line of the Maps tab: number of museums")

        case .member: // for the Clubs tab
            return String(localized: "\(count) member",
                          table: "PhotoClubHub.SwiftUI",
                          comment: "Stats line of the Clubs tab: number of club members")

        case .organization: // becomes .club or .museum if the other one is switched off in Settings
            let settings = settingsModel.settings
            if settings.showClubs && !settings.showMuseums {
                return localizedCount(count, unit: .club)
            } else if !settings.showClubs && settings.showMuseums {
                return localizedCount(count, unit: .museum)
            } else {
                return String(localized: "\(count) organization",
                              table: "PhotoClubHub.SwiftUI",
                              comment: "Stats line of the Maps tab: number of organizations (clubs and museums)")
            }

        }
    }
}

// MARK: - Previews

// Believe it or not, this preview actually works.
#Preview {
    NavigationStack {
        List {
            Section {
                ItemFilterStatsView(filteredCount: 100, unfilteredCount: 100, unit: .organization)
                ItemFilterStatsView(filteredCount: 1, unfilteredCount: 1, unit: .organization)
                ItemFilterStatsView(filteredCount: 12, unfilteredCount: 100, unit: .organization)
                ItemFilterStatsView(filteredCount: 1, unfilteredCount: 100, unit: .organization)
                ItemFilterStatsView(filteredCount: 100, unfilteredCount: 100, unit: .photographer)
                ItemFilterStatsView(filteredCount: 1, unfilteredCount: 1, unit: .photographer)
                ItemFilterStatsView(filteredCount: 12, unfilteredCount: 100, unit: .photographer)
                ItemFilterStatsView(filteredCount: 1, unfilteredCount: 100, unit: .photographer)
                ItemFilterStatsView(filteredCount: 720, unfilteredCount: 720, unit: .club)
                ItemFilterStatsView(filteredCount: 1, unfilteredCount: 720, unit: .club)
                ItemFilterStatsView(filteredCount: 44, unfilteredCount: 44, unit: .museum)
                ItemFilterStatsView(filteredCount: 1, unfilteredCount: 44, unit: .museum)
                ItemFilterStatsView(filteredCount: 172, unfilteredCount: 172, unit: .member, inClubs: 11)
                ItemFilterStatsView(filteredCount: 54, unfilteredCount: 172, unit: .member, inClubs: 9)
            } header: {
                Text(verbatim: "Row above the list")
            }
            Section {
                let clubsStats = ItemFilterStatsView(filteredCount: 172, unfilteredCount: 172,
                                                     unit: .member, inClubs: 11)
                Group {
                    Text(verbatim: clubsStats.fullText)  // under the large title
                    Text(verbatim: clubsStats.shortText) // once the title has collapsed
                }
                .foregroundStyle(.secondary)
                .font(.subheadline)
            } header: {
                Text(verbatim: "Navigation subtitle")
            }
        }
        .navigationTitle(Text(verbatim: "ItemFilterStatsView"))
    }
}
