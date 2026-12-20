//
//  RootView+Hinge.swift
//  Photo Club Hub
//
//  Created by Claude Code (guided by Peter van den Hamer) on 20/12/2026.
//

import SwiftUI // for ViewModifier and onHingeChange

extension RootView {

    // On an iPhone Duo, opening the device moves on from the Prelude, just like opening a book hides its cover,
    // and shutting/folding it brings the Prelude back (#920).
    //
    // Any opening counts, half open included; a move between half open and fully open does nothing.
    //
    // Devices without a hinge report a nil `hinge`, so iPhones and iPads never trigger this.
    // A size-class change (iPad split view, Stage Manager) deliberately plays no part.
    // Off in screenshot mode (`-initialTab`): capture-screenshots.sh sets the Duo's posture before each launch,
    // and a late posture change must not swap the screen being captured.
    // RootView owns the Prelude's visibility: `onOpen` hides the Prelude, `onFold` shows it again.
    struct PreludeFollowsHinge: ViewModifier {
        let onOpen: @MainActor () -> Void // passed in from caller
        let onFold: @MainActor () -> Void

        func body(content: Content) -> some View {
            if #available(iOS 27.1, *) {
                content.onHingeChange(isEnabled: isInScreenshotMode == false) { oldContext, newContext in
                    // Both readings must come from a hinge; a nil one is no reason to show or hide anything.
                    guard let oldStatus = oldContext.hinge?.status,
                          let newStatus = newContext.hinge?.status,
                          (oldStatus == .closed) != (newStatus == .closed) else { return }
                    if newStatus == .closed {
                        onFold()
                    } else {
                        onOpen()
                    }
                }
            } else {
                content
            }
        }

        private var isInScreenshotMode: Bool {
            UserDefaults.standard.string(forKey: "initialTab") != nil // launch argument, not persisted
        }
    }

}
