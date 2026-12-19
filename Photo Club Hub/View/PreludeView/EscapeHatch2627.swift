//
//  EscapeHatch2627.swift
//  Photo Club Hub
//
//  Created by Peter van den Hamer on 05/03/2022.
//

import SwiftUI

/// The debug panel, shown bottom-left, and keyboard shortcuts for a hardware keyboard.
/// Space and Esc move on to the main tabs, "d" toggles the debug panel, and "c" toggles the crosshairs.
/// Return isn't handled here: it is the Next button's `.keyboardShortcut(.defaultAction)` in
/// `PreludeView2627`'s toolbar, so the visible button reacts to Return just as it does to a tap.
///
/// Each shortcut has its own invisible Button, because a Button takes only one `keyboardShortcut`.
@available(iOS 26.0, *)
struct EscapeHatch2627: View {
    let onDoneWithPreludeScreen: @MainActor () -> Void
    let size: CGSize
    let offset: OffsetVectorInCells2627
    let location: CGPoint
    @Binding var debugPanelVisible: Bool
    @Binding var crosshairsVisible: Bool

    var body: some View {
        VStack {
            Spacer()
            HStack(alignment: .bottom) {
                DebugPanel2627(size: size, offset: offset, location: location, hidden: !debugPanelVisible)
                Spacer()

                Button(action: onDoneWithPreludeScreen) { EmptyView() }
                    .keyboardShortcut(" ", modifiers: []) // space bar
                Button(action: onDoneWithPreludeScreen) { EmptyView() }
                    .keyboardShortcut(.cancelAction) // Esc key

                Button {
                    debugPanelVisible.toggle()
                } label: { EmptyView() }
                .keyboardShortcut("d", modifiers: []) // d-key

                Button {
                    crosshairsVisible.toggle()
                } label: { EmptyView() }
                .keyboardShortcut("c", modifiers: []) // c-key
            }
            .font(.title)
        }

    }
}
