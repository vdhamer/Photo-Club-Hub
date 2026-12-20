//
//  EnvironmentValues+BothSizeClassesRegular.swift
//  Photo Club Hub
//
//  Created by Claude Code (guided by Peter van den Hamer) on 20/12/2026.
//

import SwiftUI // for EnvironmentValues, UserInterfaceSizeClass

extension EnvironmentValues {
    /// True when the view has room in both directions: an iPad full screen, a wide iPad split view, or an unfolded
    /// iPhone Duo. Layout picks its larger sizes on this rather than on `UIDevice.isIPad`, which asks about the
    /// device and not about the space the app gets (#863).
    ///
    /// Both axes are needed: an iPhone held upright is vertically `.regular` too, and a Pro Max in landscape is
    /// horizontally `.regular`. Neither should get the iPad sizes.
    ///
    /// It follows the size classes where the view is. Inside a sheet these are the sheet's: on the open Duo the Readme
    /// sheet is not regular in both directions, so the Readme keeps its iPhone sizes there.
    var bothSizeClassesRegular: Bool {
        horizontalSizeClass == .regular && verticalSizeClass == .regular
    }
}
