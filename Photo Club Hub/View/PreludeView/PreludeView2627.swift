//
//  PreludeView2627.swift
//  Photo Club Hub
//
//  Created by Peter van den Hamer on 05/03/2022.
//

import SwiftUI // for View
import Photo_Club_Hub_Data // for inDebugMode

/// The splash screen shown at launch, until the user moves on to the main tabs (`onFinished`).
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
        static let margin: CGFloat = 16 // space between the safe area and the square, and around the Next button
    }

    // filled during init(); @MainActor because callers pass MainActor-isolated methods
    let onFinished: @MainActor () -> Void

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

    private func zoomInOutAnimated(_ location: CGPoint, geo: GeometryProxy) {
        debugLocation = location // for debugging only
        withAnimation(.easeInOut(duration: Const.animationIntervalSeconds)) {
            if isZoomedOut { // if we are completely zoomed out at the time of the tap
                logScale = log2(Const.maxCellRepeat) // zoom in
                offsetInCells = intOffset(rect: geo.size, location: location)
            } else {
                offsetInCells = OffsetVectorInCells2627(x: 0, y: 0)
                logScale = 0.0 // zoom out
            }
        }
    }

    var body: some View {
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
                onFinished()
            }

            GeometryReader { geo in
                let side = min(geo.size.width, geo.size.height)
                let cornerRadius = side * (UIDevice.isIPad ? 0.035 : 0.15)
                let shape = RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)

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
                                    .padding(UIDevice.isIPad ? cornerRadius*0.25 : cornerRadius*0.08)
                                    if img.copyrightAlignment.isLeading { Spacer() } // push to leading
                                }
                                if img.copyrightAlignment.isTop { Spacer() } // push to top
                            }
                        }
                    }
                    .scaleEffect(CGSize(width: pow(2, logScale), height: pow(2, logScale))) // does the zooming
                    .offset(offset(frame: geo.size)) // does the panning
                    .frame(width: min(geo.size.width, geo.size.height),
                           height: min(geo.size.width, geo.size.height))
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
                    .onTapGesture { location in
                        zoomInOutAnimated(location, geo: geo)
                    }                        .frame(width: geo.size.width, height: geo.size.height)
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

                EscapeHatch(onFinished: onFinished,
                            size: geo.size,
                            offset: $offsetInCells,
                            location: $debugLocation,
                            debugPanelVisible: $debugPanelVisible,
                            crosshairsVisible: $crosshairsVisible)

                Text(preludeText)
                    .foregroundColor(.black)
                    .font(Font.custom("Gill Sans", size: 105*(min(geo.size.width, geo.size.height)/800))) // was 105
                    .kerning((0/3)*(min(geo.size.width, geo.size.height)/800)) // was 140/3
                    .offset(x: (0/3)*(min(geo.size.width, geo.size.height)/800)) // was 60/3
                    .opacity(isZoomedOut ? 0 : 1)
                    .frame(width: geo.size.width, height: geo.size.height)
                    .onTapGesture { location in
                        zoomInOutAnimated(location, geo: geo)
                    }
                    .dynamicTypeSize(DynamicTypeSize.large ...
                                     DynamicTypeSize.large) // don't let DynamicType change WAALRE size

            } // GeometryReader
            .compositingGroup() // This triggers use of Metal framework
            // .drawingGroup() would also trigger use of Metal framework but gives fopen() warnings on first run
            .padding()

        }

    }

    private func offset(frame rect: CGSize) -> CGSize { // used to position large image in the middle of a cell
        guard isZoomedOut == false else { return .zero }
        let shortFrameDimension: Double = min(rect.width, rect.height)
        let cellPitchInPixels: Double = shortFrameDimension/Const.maxCellRepeat
        let offset = CGSize( width: cellPitchInPixels * Double(offsetInCells.x) * pow(2, logScale),
                             height: cellPitchInPixels * Double(offsetInCells.y) * pow(2, logScale) )
        return offset
    }

    private func intOffset(rect: CGSize, location: CGPoint)
            -> OffsetVectorInCells2627 { // to translate tap to selected cell
        guard isZoomedOut == false else { return OffsetVectorInCells2627(x: 0, y: 0) }
        let shortFrameDimension = min(rect.width, rect.height)
        let halfFrameDimension = shortFrameDimension / 2
        let cellPitchInPixels = shortFrameDimension/Const.maxCellRepeat
        return OffsetVectorInCells2627(x: Int((((halfFrameDimension - location.x) / cellPitchInPixels)).rounded()),
                                       y: Int((((halfFrameDimension - location.y) / cellPitchInPixels)).rounded()))
    }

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

    private struct EscapeHatch: View {
        let onFinished: @MainActor () -> Void
        let size: CGSize
        @Binding var offset: OffsetVectorInCells2627
        @Binding var location: CGPoint
        @Binding var debugPanelVisible: Bool
        @Binding var crosshairsVisible: Bool

        var body: some View {
            VStack {
                Spacer()
                HStack(alignment: .bottom) {
                    DebugPanel2627(size: size, offset: $offset, location: $location, hidden: !debugPanelVisible)
                    Spacer()
                    Image(systemName: "arrowshape.turn.up.forward.circle")
                        .accessibilityLabel(Text(String(localized: "Next",
                                                        table: "PhotoClubHub.SwiftUI",
                                                        comment: "Button text")))
                        .accessibilityHint(Text((String(localized: "Go to Portfolios screen",
                                                        table: "PhotoClubHub.SwiftUI",
                                                        comment: "Button hint"))))
                        .foregroundStyle(.white)
                        .font(.system(size: 36))
                        .frame(width: 65, height: 65)
                        .glassEffect(.regular.interactive().tint(.blue))
                        .onTapGesture {
                            onFinished()
                        }
                        .keyboardShortcut(.defaultAction) // return key

                    Button { // can't add multiple .keyboardShortcuts to same Button
                        onFinished()
                    } label: { EmptyView() }
                    .keyboardShortcut(" ", modifiers: []) // cannot support more than one shortcut

                    Button {
                        onFinished()
                    } label: { EmptyView() }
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

}

@available(iOS 26.0, *)
struct OffsetVectorInCells2627 {
    // swiftlint:disable:next identifier_name
    var x, y: Int
}

// MARK: - Previews

@available(iOS 26.0, *)
#Preview("Prelude – Portrait", traits: .portrait) {
    PreludeView2627(onFinished: {})
}

@available(iOS 26.0, *)
#Preview("Prelude – Landscape", traits: .landscapeLeft) {
    PreludeView2627(onFinished: {})
}

@available(iOS 26.0, *)
#Preview("Prelude – Dark Mode") {
    PreludeView2627(onFinished: {})
        .preferredColorScheme(.dark)
}
