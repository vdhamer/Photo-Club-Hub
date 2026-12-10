//
//  View+SearchToolbarMinimize.swift
//  Photo Club Hub
//
//  Created by Claude Code (guided by Peter van den Hamer) on 10/12/2026.
//

import SwiftUI // for View

extension View {

    /// Applies `searchToolbarBehavior(.minimize)` on iOS 26+, and leaves the view unchanged on older versions.
    /// The `#available` check lives here, so that callers need one view tree instead of two near-identical branches.
    @ViewBuilder
    func searchToolbarMinimizeIfAvailable() -> some View {
        if #available(iOS 26, *) {
            self.searchToolbarBehavior(.minimize)
        } else {
            self
        }
    }

}
