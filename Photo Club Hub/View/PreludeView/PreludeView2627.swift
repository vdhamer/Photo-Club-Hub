//
//  PreludeView2627.swift
//  Photo Club Hub
//
//  Created by Peter van den Hamer on 05/03/2022.
//

import SwiftUI // for View
import Photo_Club_Hub_Data // for inDebugMode

/// The splash screen shown at launch, until the user moves on to the main tabs (`onDoneWithPreludeScreen`).
///
/// A rounded square shows a photo overlaid with a grid of `Const.maxCellRepeat` × `Const.maxCellRepeat` cells.
/// Each of these cells holds the four colored squares of the app's logo. It starts fully zoomed in on one white cell
/// (`PreludeImage2627.whiteCoordinates`), so the screen opens on what looks like the app icon.
/// A tap zooms out to the whole photo, a second tap zooms back in on the cell that was tapped.
/// Zooming out fades out the central text, normally the app's name, and zooming back in fades it in again.
/// Minor detail: a horizontal swipe on the square shows the previous or next photo.
@available(iOS 26.0, *)
struct PreludeView2627: View {

    // MARK: - Constants
    enum Const {
        static let maxCellRepeat: Double = 32 // max number of cells horizontally and vertically
        static let log2CellRepeat: Double = log2(Const.maxCellRepeat) // typically log2(32) = 5
        static let squareSize = 5.5 / 18 // size of single colored square compared to pitch (0.3055555)
        static let animationIntervalSeconds: TimeInterval = 8.5 // duration of animation in seconds
        static let crossHairsWidth: CGFloat = 2
        static let crossHairsColor: Color = Color(UIColor(white: 0.5, alpha: 0.5))
        static let margin: CGFloat = 16 // space between the safe area and the square, and around the debug panel
    }

    // filled during init(); @MainActor because callers pass MainActor-isolated methods
    let onDoneWithPreludeScreen: @MainActor () -> Void

    private let preludeImageStore = PreludeImageStore2627()
    @State private var preludeImage: PreludeImage2627? // set by .task; initial nil shows white until task runs

    // MARK: - State variables
    @State private var offsetInCells = OffsetVectorInCells2627(x: 0, y: 0) // # of cell units left/above imagecenter
    @State private var logScale = Const.log2CellRepeat // value driving the animation
    private var isZoomedOut: Bool { abs(logScale) < 0.0001 }
    @State private var crosshairsVisible = true // displays Crosshairs view, can be toggled via "c" on keyboard
    @State private var debugPanelVisible = false // displays DebugPanel view, can be toggled via "d" on keyboard
    @State private var debugLocation = CGPoint(x: 0, y: 0)
    @Environment(\.colorScheme) var colorScheme: ColorScheme // to distinguish .light and .dark modes
    @Environment(\.bothSizeClassesRegular) private var bothSizeClassesRegular

    /// Handles a tap on the square or on the text over it, and animates the result over duration
    /// `Const.animationIntervalSeconds`.
    ///
    /// When fully zoomed out, the tap zooms in on the tapped cell, which pans to the center.
    /// In every other state, zoomed in or still animating, the tap zooms out to the whole photo.
    /// - Parameters:
    ///   - tapLocation: where the user tapped, measured from the top-left corner of the tapped view.
    ///   - side: the width and height of the square, in points.
    private func zoomInOutAnimated(_ tapLocation: CGPoint, side: CGFloat) {
        debugLocation = tapLocation // used by DebugPanel
        withAnimation(.easeInOut(duration: Const.animationIntervalSeconds)) {
            if isZoomedOut { // if we are completely zoomed out at the time of the tap
                // logScale changes first: intOffset() returns zero while isZoomedOut is still true.
                logScale = log2(Const.maxCellRepeat) // zoom in
                offsetInCells = intOffset(rect: CGSize(width: side, height: side), tapLocation: tapLocation)
            } else {
                offsetInCells = OffsetVectorInCells2627(x: 0, y: 0)
                logScale = 0.0 // zoom out
            }
        }
    }

    /// Toolbar items need a NavigationStack to be drawn; the Prelude isn't inside one, so it gets its own.
    /// Its top navigation bar stays hidden; only the bottom bar is used.
    /// It does not disturb the centering in `layers`: the GeometryReader there still reports the safe-area insets.
    var body: some View {
        NavigationStack {
            layers
                .toolbar(.hidden, for: .navigationBar)
                .toolbar {
                    // A bottom bar, because the system places and sizes it: on an iPhone Duo it moves into the
                    // vertical bar along the side, sized like the main tabs' bar items. Elsewhere it floats along
                    // the bottom, over the gradient. The other placements disappear with the hidden navigation bar.
                    ToolbarSpacer(.flexible, placement: .bottomBar) // pushes Next to the trailing end
                    ToolbarItem(placement: .bottomBar) {
                        Button(action: onDoneWithPreludeScreen) {
                            Label {
                                Text(String(localized: "Next",
                                            table: "PhotoClubHub.SwiftUI",
                                            comment: "Button text"))
                            } icon: { Image(systemName: "arrowshape.turn.up.forward.circle") }
                        }
                        .accessibilityHint(Text(String(localized: "Go to Clubs screen",
                                                       table: "PhotoClubHub.SwiftUI",
                                                       comment: "Button hint")))
                        .buttonStyle(.glassProminent)
                        .tint(.blue)
                        .keyboardShortcut(.defaultAction) // Return key
                    }
                    if bothSizeClassesRegular { // centers Next on an iPad, away from the window's resize handle (#928)
                        ToolbarSpacer(.flexible, placement: .bottomBar)
                    }
                }
        }
    }

    /// Layers, back to front: the gradient background (a tap moves on to the main tabs), the square with the photo
    /// and logo grid, the crosshairs, the debug panel (seldom seen), and the text over the square.
    private var layers: some View {
        ZStack {
            AngularGradient(gradient: Gradient(colors: [.white, .pchGreen,
                                                        .white, .pchBlue,
                                                        .white, .pchGreen,
                                                        .white, .pchRed,
                                                        .white]
            ), center: .center)
            .saturation(0.5)
            .brightness(colorScheme == .light ? 0.05 : -0.15)
            .ignoresSafeArea()
            .onTapGesture { // if user taps background, exit to main tabs
                onDoneWithPreludeScreen()
            }

            GeometryReader { geo in
                // The square, crosshairs and text are sized to fit the safe area, but are centered on the display,
                // like the gradient behind them. On an iPhone Duo the safe area loses a strip along one side
                // (camera, clock, networks), which would otherwise push them off-center.
                // On the open Duo held in landscape mode, the vertical crosshair then lies on the fold.
                // The GeometryReader stays inside the safe area: one that ignores it reports zero insets.
                let insets: EdgeInsets = geo.safeAreaInsets // geo.size already excludes these
                let contentWidth = max(0, geo.size.width - 2 * Const.margin) // ≥ 0: a layout pass can be at zero size
                let contentHeight = max(0, geo.size.height - 2 * Const.margin)
                let side = min(contentWidth, contentHeight)
                let toDisplayCenter = CGSize(width: (insets.trailing - insets.leading) / 2,
                                             height: (insets.bottom - insets.top) / 2)
                let cornerRadius = side * (bothSizeClassesRegular ? 0.035 : 0.15)
                // Concentric with the display's corners, as Apple recommends. The square sits too far from them for
                // that to round it at all, so `minimum` gives every device its look (#922).
                let shape = ConcentricRectangle(corners: .concentric(minimum: .fixed(cornerRadius)), isUniform: true)

                ZStack(alignment: .center) {
                    ZStack {

                        if let img = preludeImage {
                            Image(img.assetName)
                                .resizable()
                                .scaledToFit()
                                .brightness(isZoomedOut ? 0.1 : 0.2)
                        } else {
                            Color.white // shown for the one frame before the .task sets the real image
                        }

                        Group {
                            LogoPath(logCellRepeat: Const.log2CellRepeat, // upper left part of logo
                                     relPixelSize: Const.squareSize,
                                     offsetPoint: .zero)
                            .fill(.pchGreen)
                            LogoPath(logCellRepeat: Const.log2CellRepeat, // upper right part of logo
                                     relPixelSize: Const.squareSize,
                                     offsetPoint: .top)
                            .fill(.pchBlue)
                            LogoPath(logCellRepeat: Const.log2CellRepeat, // lower left part of logo
                                     relPixelSize: Const.squareSize,
                                     offsetPoint: .leading)
                            .fill(.pchRed)
                            LogoPath(logCellRepeat: Const.log2CellRepeat, // lower righ part of logo
                                     relPixelSize: Const.squareSize,
                                     offsetPoint: .center)
                            .fill(.pchGreen)
                        }
                        .blendMode(.multiply)
                        .opacity(isZoomedOut ? 0 : 25) // hack to influence animation: 0 : 1 would alter timing

                        if let img = preludeImage { // hide copyright until real image is known
                            VStack { // copyright message for image
                                if img.copyrightAlignment.isBottom { Spacer() } // push to bottom
                                HStack {
                                    if img.copyrightAlignment.isTrailing { Spacer() } // push to trailing
                                    Button {
                                        // not a real button because it does nothing
                                    } label: {
                                        Text(img.copyright)
                                            .font(.caption)
                                    }
                                    .buttonStyle(.glass)
                                    .opacity(isZoomedOut ? 1 : -5) // hack to influence animation timing
                                    .padding(bothSizeClassesRegular ? cornerRadius*0.25 : cornerRadius*0.08)
                                    if img.copyrightAlignment.isLeading { Spacer() } // push to leading
                                }
                                if img.copyrightAlignment.isTop { Spacer() } // push to top
                            }
                        }
                    }
                    .scaleEffect(CGSize(width: pow(2, logScale), height: pow(2, logScale))) // does the zooming
                    .offset(panningOffset(frame: CGSize(width: side, height: side))) // handles the panning
                    .frame(width: side, height: side)
                    .overlay(shape.stroke(.secondary, lineWidth: 2)) // border of rounded square
                    .clipShape(shape)
                    .contentShape(Rectangle())
                    .highPriorityGesture( // swipe right moves to left (prev) image
                        DragGesture(minimumDistance: 30, coordinateSpace: .local)
                            .onEnded { value in
                                // Rightward swipe: previous image
                                if abs(value.translation.width) > 40 && abs(value.translation.height) < 60 {
                                    Task {
                                        let increment = (value.translation.width) > 0 ? -1 : 1
                                        let img = await preludeImageStore.selectNextImage(increment: increment,
                                                                                          sticky: false)
                                        preludeImage = img
                                        offsetInCells = img.whiteCoordinates
                                    }
                                }
                            }
                    )
                    .gesture(SpatialTapGesture().onEnded { value in
                        zoomInOutAnimated(value.location, side: side)
                    })
                    .frame(width: geo.size.width, height: geo.size.height)
                    .offset(toDisplayCenter)
                    .task {
                        let img = await preludeImageStore.selectNextImage(increment: +1, sticky: true)
                        preludeImage = img
                        offsetInCells = img.whiteCoordinates
                        signalReadyIfInScreenshotMode() // screenshot pipeline (#776)
                    }
                }

                CrossHairs2627(hidden: !crosshairsVisible)
                    .stroke(Const.crossHairsColor, lineWidth: Const.crossHairsWidth)
                    .blendMode(.normal)
                    .opacity(isZoomedOut ? 0 : 25) // hack to influence animation: 0 : 1 would alter timing
                    .accessibilityHidden(true)
                    .padding(Const.margin) // circle radius scales with the remaining width
                    .offset(toDisplayCenter)

                EscapeHatch2627(onDoneWithPreludeScreen: onDoneWithPreludeScreen,
                                size: CGSize(width: contentWidth, height: contentHeight),
                                offset: offsetInCells,
                                location: debugLocation,
                                debugPanelVisible: $debugPanelVisible,
                                crosshairsVisible: $crosshairsVisible)
                    .padding(Const.margin)

                Text(preludeText)
                    .foregroundColor(.black)
                    .font(Font.custom("Gill Sans", size: 105*(side/800))) // was 105
                    .opacity(isZoomedOut ? 0 : 1)
                    .frame(width: contentWidth, height: contentHeight)
                    .gesture(SpatialTapGesture().onEnded { value in
                        zoomInOutAnimated(value.location, side: side)
                    })
                    .frame(width: geo.size.width, height: geo.size.height)
                    .offset(toDisplayCenter)
                    .dynamicTypeSize(DynamicTypeSize.large ...
                                     DynamicTypeSize.large) // don't let DynamicType change WAALRE size

            } // GeometryReader
            .compositingGroup() // This triggers use of Metal framework
            // .drawingGroup() would also trigger use of Metal framework but gives fopen() warnings on first run

        }

    }

    /// The panning offset that puts cell `offsetInCells` in the middle of the square.
    ///
    /// The offset grows with the zoom factor `pow(2, logScale)`, so the pan animates together with the zoom.
    /// Fully zoomed out, the whole photo shows and there is nothing to pan.
    /// - Parameter rect: the size of the square, in points.
    private func panningOffset(frame rect: CGSize) -> CGSize {
        guard isZoomedOut == false else { return .zero }
        let shortFrameDimension: Double = min(rect.width, rect.height)
        let cellPitchInPixels: Double = shortFrameDimension/Const.maxCellRepeat
        let offset = CGSize( width: cellPitchInPixels * Double(offsetInCells.x) * pow(2, logScale),
                             height: cellPitchInPixels * Double(offsetInCells.y) * pow(2, logScale) )
        return offset
    }

    /// Converts a tap on the zoomed-out square into the cell to zoom in on. The result is a whole number of cells,
    /// counted from the tapped cell to the center: positive when the tap is left of or above the center.
    /// - Parameters:
    ///   - rect: the size of the square, in points.
    ///   - location: the tap location, measured from the square's top-left corner.
    /// - Returns: zero while `isZoomedOut` is true, which is why `zoomInOutAnimated` sets `logScale` before calling it.
    private func intOffset(rect: CGSize, tapLocation: CGPoint)
            -> OffsetVectorInCells2627 {
        guard isZoomedOut == false else { return OffsetVectorInCells2627(x: 0, y: 0) }
        let shortFrameDimension = min(rect.width, rect.height)
        let halfFrameDimension = shortFrameDimension / 2
        let cellPitchInPixels = shortFrameDimension/Const.maxCellRepeat
        return OffsetVectorInCells2627(x: Int((((halfFrameDimension - tapLocation.x) / cellPitchInPixels)).rounded()),
                                       y: Int((((halfFrameDimension - tapLocation.y) / cellPitchInPixels)).rounded()))
    }

    /// The large text over the zoomed-in square. It is normally the app's name, replaced by a warning when data
    /// loading is manual, or in a Debug build (except while taking App Store screenshots of the Debug build).
    private var preludeText: String {
        if Settings.manualDataLoading {
            String(localized: "Manual loading",
                   table: "PhotoClubHub.SwiftUI",
                   comment: "Shown instead of app name in PreludeView when app is started")
        } else if inDebugMode && isInScreenshotMode == false { // screenshot pipeline uses Debug builds (#776)
            String(localized: "In debug mode",
                   table: "PhotoClubHub.SwiftUI",
                   comment: "Shown instead of app name in PreludeView when app is started")
        } else {
            String(localized: "Photo Club Hub",
                   table: "PhotoClubHub.SwiftUI",
                   comment: "Name of the app shown in PreludeView when app is started")
        }
    }

}

@available(iOS 26.0, *)
struct OffsetVectorInCells2627 {
    // swiftlint:disable:next identifier_name
    var x, y: Int
}

// MARK: - Previews

@available(iOS 26.0, *)
#Preview("Prelude – Portrait", traits: .portrait) {
    PreludeView2627(onDoneWithPreludeScreen: {})
}

@available(iOS 26.0, *)
#Preview("Prelude – Landscape", traits: .landscapeLeft) {
    PreludeView2627(onDoneWithPreludeScreen: {})
}

@available(iOS 26.0, *)
#Preview("Prelude – Dark Mode") {
    PreludeView2627(onDoneWithPreludeScreen: {})
        .preferredColorScheme(.dark)
}
