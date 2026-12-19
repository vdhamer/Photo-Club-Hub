//
//  View+ScrollToSearchResults.swift
//  Photo Club Hub
//
//  Created by Claude Code (guided by Peter van den Hamer) on 19/12/2026.
//

import SwiftUI // for ScrollView, List, ScrollViewReader

@MainActor // an extension of View would be on MainActor by default; one of ScrollView isn't
extension ScrollView {

    /// For a searchable `ScrollView` of cards (each containing a Map or Person):
    /// each change of the search text scrolls to the first result, and clearing the search scrolls back to the card
    /// that was at the top of the screen when the search started (#926).
    ///
    /// Without this, a search that filters out cards at the top of the list leaves the scroll view at its old offset
    /// (in points), clamped to the shorter content. That is the end of the list, so the screen shows the captions below
    /// the cards and few or no results. `.viewAligned` doesn't help: it only snaps at the end of a scroll gesture.
    ///
    /// - Parameters:
    ///   - searchText: the search field's text.
    ///   - listTopID: the `.id` of a view at the very top of the scroll view's content.
    ///   - topCardID: the card at the top of the list, kept up to date by the scroll view's
    ///     `.scrollPosition(id:anchor: .top)`. Its value at the first keystroke of a search is where clearing
    ///     the search scrolls back to.
    ///
    /// An extension of `ScrollView`, not `View`, so the compiler keeps it off a `List`, which needs the other version.
    /// Hence it must be the first modifier after the `ScrollView { }`: any other modifier returns `some View`.
    func scrollsToSearchResults(searchText: String,
                                listTopID: some Hashable,
                                topCardID: (some Hashable)?) -> some View {
        modifier(ScrollToSearchResults(searchText: searchText,
                                       listTopID: listTopID,
                                       topCardID: topCardID,
                                       restoresOnClear: true))
    }

}

@MainActor // an extension of View would be on MainActor by default; one of List isn't
extension List {

    /// For a searchable `List` (Clubs): each change of the search text scrolls to the first result, and clearing the
    /// search leaves the list where it is, showing the result you were looking at among the rows around it (#926).
    ///
    /// A `List` doesn't jump to its end as a `ScrollView` does: it keeps the rows that stay on screen in place. But
    /// that leaves the matches above them out of sight. It can't go back to where it was on clear, because
    /// `.scrollPosition(id:)` doesn't report a `List`'s top row.
    ///
    /// - Parameters:
    ///   - searchText: the search field's text.
    ///   - listTopID: the `.id` of a view at the very top of the list.
    ///
    /// An extension of `List`, not `View`, so the compiler keeps it off a `ScrollView`, which needs the other version.
    /// Hence it must be the first modifier after the `List { }`: any other modifier returns `some View`.
    func scrollsToSearchResults(searchText: String,
                                listTopID: some Hashable) -> some View {
        // `_`: Swift infers it from `listTopID`. `Never`: a List has no card id to remember, so `topCardID` is nil.
        modifier(ScrollToSearchResults<_, Never>(searchText: searchText,
                                                 listTopID: listTopID,
                                                 topCardID: nil,
                                                 restoresOnClear: false))
    }

}

/// The modifier behind both `scrollsToSearchResults` functions, which differ only in `topCardID` and
/// `restoresOnClear`.
///
/// Example: the list holds A1…A9 and B1…B9, and you have scrolled down so that A7 is at the top.
/// 1. You type "B": `searchText` changes from "" to "B". The old text was empty, so this is a new search, and
///    `topCardIDBeforeSearch` becomes A7. The list shrinks to B1…B9 and scrolls to `listTopID`: B1 shows first.
/// 2. You type "5": "B" becomes "B5". The old text wasn't empty, so A7 stays remembered. The list shrinks to B5
///    and scrolls to `listTopID` again.
/// 3. You clear the field: "B5" becomes "". A `ScrollView` scrolls back to A7 and forgets it. A `List` doesn't
///    scroll: B5 stays in view, now between B4 and B6.
private struct ScrollToSearchResults<ListTopID: Hashable, CardID: Hashable>: ViewModifier {
    /// The search field's text. Each change scrolls to `listTopID`, except clearing it (see `restoresOnClear`).
    let searchText: String

    /// The `.id` of a view at the very top of the list, above the results, so scrolling to it shows the first result.
    let listTopID: ListTopID

    /// The card at the top of the list, kept up to date by `.scrollPosition(id:anchor: .top)` as the list scrolls.
    /// Only its value at the first keystroke of a search is used: it is where clearing the search scrolls back to.
    /// Always nil for a `List`, which doesn't report it; the `List` version of `scrollsToSearchResults` sets
    /// `CardID` to `Never`.
    let topCardID: CardID?

    /// The card at the top when the search started; nil while not searching, or if the list was at its very top.
    @State private var topCardIDBeforeSearch: CardID?

    /// Whether clearing the search scrolls back to the card remembered from `topCardID` (`ScrollView`), or leaves the
    /// list where it is (`List`).
    let restoresOnClear: Bool

    func body(content: Content) -> some View {
        ScrollViewReader { proxy in // must enclose the ScrollView or List, which is why this is a modifier
            content
                .onChange(of: searchText) { oldText, newText in
                    if newText.isEmpty, restoresOnClear == false {
                        return // the List stays where the search left it
                    }
                    if oldText.isEmpty {
                        topCardIDBeforeSearch = topCardID
                    }
                    if newText.isEmpty, let topCardIDBeforeSearch {
                        // Twice, because the first scroll alone doesn't land reliably. A lazy stack only estimates
                        // where a card far down the list is, and closing the search shrinks the bar above the list
                        // while it scrolls; on the open iPhone Duo either could leave the card off by up to a
                        // screen. The first scroll brings the card into the laid-out part of the list; the second,
                        // once the bar has settled, lines it up.
                        proxy.scrollTo(topCardIDBeforeSearch, anchor: .top)
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                            proxy.scrollTo(topCardIDBeforeSearch, anchor: .top)
                        }
                        self.topCardIDBeforeSearch = nil
                    } else {
                        proxy.scrollTo(listTopID, anchor: .top)
                    }
                }
        }
    }
}
