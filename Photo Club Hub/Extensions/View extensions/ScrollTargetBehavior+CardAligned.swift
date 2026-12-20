//
//  ScrollTargetBehavior+CardAligned.swift
//  Photo Club Hub
//
//  Created by Claude Code (guided by Peter van den Hamer) on 19/12/2026.
//

import SwiftUI // for ScrollTargetBehavior, ViewAlignedScrollTargetBehavior

extension ScrollTargetBehavior where Self == ViewAlignedScrollTargetBehavior {

    /// For a vertical list of cards (Maps, People), used as `.scrollTargetBehavior(.cardAligned)`:
    /// a flick moves a few cards at most and stops with a card's top edge at the top of the list, on every
    /// screen size (#921).
    ///
    /// Plain `.viewAligned` uses `limitBehavior: .automatic`, which limits a flick only in compact width
    /// (iPhone, folded iPhone Duo). In regular width (iPad, open iPhone Duo) a flick runs on past many cards,
    /// and even on an iPhone a hard flick runs past several cards and stops part way down a card.
    ///
    /// `.alwaysByFew` needs iOS 18 and the app supports iOS 17.5, so iOS 17 keeps plain `.viewAligned`.
    /// The horizontal thumbnail strip (`PhotographersThumbnails`) doesn't use this: it moves one thumbnail per
    /// flick with `.always`.
    static var cardAligned: ViewAlignedScrollTargetBehavior {
        if #available(iOS 18, *) {
            .viewAligned(limitBehavior: .alwaysByFew)
        } else {
            .viewAligned
        }
    }

}
