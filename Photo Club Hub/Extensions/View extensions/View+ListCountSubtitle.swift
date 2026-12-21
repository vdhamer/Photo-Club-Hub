//
//  View+ListCountSubtitle.swift
//  Photo Club Hub
//
//  Created by Claude Code (guided by Peter van den Hamer) on 21/12/2026.
//

import SwiftUI // for View, PreferenceKey

// On iOS 26 and later, the Maps, Clubs and People tabs show their count line as the navigation subtitle,
// under the title (#929).
//
// The count line is not a row of the list, because on Maps and People such a row would sit in the `LazyVStack`
// that has `.scrollTargetLayout()`, and so unintentionally become a scroll target like the cards.
// A scroll that ends near the top could then stop ("snap to") with the short count line at the top edge:
// a halfway state that shows neither the very top of the list nor a whole first card.
//
// What the count line displays:
// Each tab counts how many records or "cards" its list shows. So whatever changes the list, changes the count:
// - Maps: the organizations shown, named after the kinds shown: "764 organizations", "720 clubs" or "44 museums".
//   It follows the organization Settings toggles for clubs versus museums,
//   but also those for standard, inactive, template and out-of-scope organizations (`organizationPredicate`).
// - Clubs: the members shown and how many clubs they belong to: "172 members in 11 clubs with a member list".
//   It follows the membership Settings toggles for club members (current, former and a few more)
//   and the organization toggles (`memberPredicate`).
//   A member of two clubs counts twice, as the list shows them twice (2 records or "cards").
//   Once the title has collapsed, a short form "172 members in 11 clubs" is shown to leave room for toolbar buttons.
// - People: the photographers shown: "210 photographers".
//   It follows the organization Settings toggles for standard, template and out-of-scope organizations
//   (`Photographer.isShownOnPeopleTab`), although users rarely change these.
// During a Search, each tab counts only the matches and adds the count without Search filtering: "12 clubs (of 720)".
// The text itself comes from `ItemFilterStatsView` (`text`, `shortText`), with the plurals in the string catalog.
//
// Complication: the count is computed inside the list, but the subtitle belongs to the parent screen.
// The listed rows hand the count up to the screen with a SwiftUI preference (`ListLengthKey`, below).
// A preference is to a parent screen what an init argument is to a child view: a way to pass a value, here upward.
// Counterintuitively, every row sets the same value, because a lazy list builds only the rows near the screen:
// a value set by the first row alone would be gone once the list is scrolled far down.
// Setting it once, on the stack or list around the rows, would mean moving that container and its tips into the list
// view, and letting the screen do the fetch itself would mean updating its predicate on every settings change.
//
// The screen decides whether the subtitle shows, and in which form:
// Maps removes its title and subtitle once the list is scrolled down, so that a whole card fits the screen (#921).
// The other tabs keep a small title there, with the short form of the count line.
//
// During a search the count line is a row as well:
// an open search field takes the place of the navigation bar, subtitle included.
// iOS 17 and 18 have no navigation subtitle on iPhone and iPad, so there it is always a row.

/// The count line of the list, in full under the large title and short for when the title has collapsed.
private struct ListLengthText: Equatable { // same message in a long and a short variant
    var full: String
    var shortened: String
}

/// The preference that carries the count line from the rows of the list up to the screen:
/// set with `listLength(_:shortened:)`, read by `listLengthSubtitle(isSubTitleShown:)`.
private struct ListLengthKey: PreferenceKey {
    static let defaultValue = ListLengthText(full: "", shortened: "") // no rows, no count: an empty subtitle

    /// Combines the values of all rows into one. SwiftUI calls it for each row that sets the preference.
    /// Every row sets the same text, so the first non-empty value is kept.
    static func reduce(value: inout ListLengthText, nextValue: () -> ListLengthText) {
        if value.full.isEmpty { value = nextValue() } // all rows set the same text; any one will do
    }
}

extension View {

    /// Called on each row of the list: hands the count line up to `listLengthSubtitle(isSubTitleShown:)`.
    ///
    /// - Parameters:
    ///   - text: the count line, such as "210 photographers", shown under the large title.
    ///   - shortened: a shorter line for once the title has collapsed, next to the toolbar buttons.
    ///     The Clubs tab leaves out "with a member list" there, which is cut off in Dutch on an iPhone.
    ///     Defaults to `text`.
    func listLength(_ text: String, shortened: String? = nil) -> some View {
        preference(key: ListLengthKey.self, value: ListLengthText(full: text,
                                                                  shortened: shortened ?? text))
    }

    /// Called on the screen's `ScrollView`: shows the count line from the rows as the navigation subtitle, on
    /// iOS 26 and later. Does nothing on older iOS versions, where the count line is a row of the list instead.
    ///
    /// - Parameter isSubTitleShown: false shows no subtitle.
    ///   Maps removes its title once the list is scrolled down,
    ///   to keep the navigation bar hidden on some screens (#921).
    ///   A subtitle left showing would bring the bar back.
    func listLengthSubtitle(isSubTitleShown: Bool = true) -> some View {
        modifier(ListLengthSubtitle(isSubTitleShown: isSubTitleShown))
    }

}

/// The modifier behind `listLengthSubtitle(isSubTitleShown:)`.
private struct ListLengthSubtitle: ViewModifier {
    let isSubTitleShown: Bool
    @State private var countText = ListLengthKey.defaultValue // the latest count line from the rows

    /// On iOS 26 and later: keeps `countText` up to date from the rows, and shows it as the subtitle.
    /// On iOS 17 or 18: returns the screen unchanged.
    func body(content: Content) -> some View {
        if #available(iOS 26.0, *) {
            content
                .onPreferenceChange(ListLengthKey.self) { newText in
                    countText = newText
                }
                // Toolbar items rather than `navigationSubtitle`, which ignores fonts: the system's subtitle
                // is a step smaller than this, too small for some readers.
                // `.largeSubtitle` sits under the large title, `.subtitle` under the title once the bar collapses.
                .toolbar {
                    if isSubTitleShown && countText.full.isEmpty == false {
                        ToolbarItem(placement: .largeSubtitle) { // left-aligned under the title, not centered
                            subtitleView(countText.full).frame(maxWidth: .infinity, alignment: .leading)
                        }
                        ToolbarItem(placement: .subtitle) { subtitleView(countText.shortened) }
                    }
                }
        } else {
            content
        }
    }

    /// The subtitle's text, in the style of both forms: a step larger than the system's subtitle, and gray.
    private func subtitleView(_ text: String) -> some View {
        Text(verbatim: text)
            .font(.subheadline)
            .foregroundStyle(.secondary)
    }
}
