//
//  MapMarkerAppearance.swift
//  Photo Club Hub
//
//  Created by Peter van den Hamer on 06/02/2026.
//

import SwiftUI // for Color
import SemanticColorPicker // for SemanticColor
import Photo_Club_Hub_Data // for types such as Organization

// We strongly recommend viewing the Preview for this file:
// it shows a table of all possible cases and resulting markers.

/// Central rules for deciding a marker's tint, applied in this order of priority.
/// `markerTint` is only meant to be used by `MapMarkerBalloon` (and by the Preview of this file).
/// It is not private only so that tests can check that the Settings tab's highlighting icon matches it
/// (`HighlightIconColorTest`).
/// Note that the marker uses a different symbol for Clubs than for Museums.
///
/// - Parameters:
///   - organizationType: The organization's type.
///   - isOwn: Whether the organization is the one the map is about.
///   - isInFotobond: Whether the organization is a club that is a member of the Dutch Fotobond.
///   - status: The organization's status, for inactive and out-of-scope organizations
///     (`OrganizationStatus.hasInactiveTrait`, `OrganizationStatus.isOutOfScope`).
///   - settings: The app's settings, for cases when highlighting feature in Settings is used (for now a Fotobond thing)
/// - Returns: The `Color` in which to tint the marker.
func markerTint(organizationType: OrganizationTypeEnum,
                isOwn: Bool,
                isInFotobond: Bool,
                status: OrganizationStatus,
                settings: SettingsStruct
               ) -> Color {
    let errorColor: Color = .red

    // The map's own organization gets a special color, even if it has a .unknown type (would be a bug)
    if isOwn { return .mapsColor }

    // A ghost is grey whatever its type, and Fotobond highlighting doesn't apply: a club that may have stopped
    // shouldn't draw attention to itself (#892).
    if status.hasInactiveTrait { return .mutedMarkerColor }

    // Out of scope: the same grey, but a solid balloon with a cross (✘). It only reaches a map while
    // "Show out-of-scope organizations" is on, for maintainers, and Fotobond highlighting doesn't apply (#914).
    if status.isOutOfScope { return .mutedMarkerColor }

    switch organizationType {
    case .unknown:
        return errorColor
    case .museum:
        return .plainMarkerColor // any museum except the map's "own" organization
    case .club:
        guard !(settings.highlightNonFotobondNL == true && settings.highlightFotobondNL == true) else {
            ifDebugFatalError("Fotobond and non-Fotobond toggle are both enabled. That is an invalid state.")
            return errorColor
        }

        let highlightColor: Color = settings.highlightColor.color // convert from SemanticColor
        let neutralColor: Color = .gray

        if settings.highlightFotobondNL == false && settings.highlightNonFotobondNL == false {
            return .plainMarkerColor // nothing to highlight, this is a mainstream case
        }

        if settings.highlightFotobondNL {
            return isInFotobond ? highlightColor : neutralColor // highlight Fotobond clubs, else use neutralColor
        } else {
            return isInFotobond ? neutralColor : highlightColor // highlight NonFotobond clubs, else use neutralColor
        }
    }
}

/// The marker for an organization on a map: a tinted pointer with the organization type's symbol and appropriate color.
/// Used on live maps (as the content of an `Annotation`) and on static images of locked maps (#867), so that locking or
/// unlocking a map doesn't change its markers.
///
/// Replaces MapKit's own `Marker`, whose look can't be changed beyond its color and symbol. Its point is short and,
/// in dark mode, has the map's dark outline color, so it is hard to see, and the eye takes the circle's center for
/// the spot. Here the tint runs into a longer point, whose tip points to the organization's location on the map.
///
/// An organization that is inactive or possibly inactive gets a "ghost" instead: the same balloon, pale, with a dotted
/// outline and its symbol in the tint (#892). Such organizations only reach a map while the setting
/// "Show inactive organizations" is on. An out-of-scope organization gets a cross instead of its type's symbol
/// (#914), and only reaches a map while "Show out-of-scope organizations" is on.
///
/// This view decides the color; `MapMarkerBalloonDrawing` draws the balloon.
struct MapMarkerBalloon: View {

    // What `markerTint` needs besides the settings.
    private let organizationType: OrganizationTypeEnum
    private let isOwn: Bool
    private let isInFotobond: Bool
    private let status: OrganizationStatus

    /// Observed, so the marker can immediately change color as soon as any highlight setting changes (#885).
    /// Merely reading the settings when the marker is created is not enough: SwiftUI keeps the map cards, and with
    /// them their markers, as long as the organizations don't change. So the old color would stay until a relaunch.
    @ObservedObject private var settingsModel = SettingsViewModel.shared

    /// For the marker of `organization` on the map centered on `mapOrganization`. Used by the maps.
    /// Looks up what `markerTint` needs from the two organizations.
    init(organization: Organization, mapOrganization: Organization) {
        self.organizationType = organization.organizationType.organizationTypeEnum
        self.isOwn = MapsViewMap.isMapOrganization(organization, mapOrganization: mapOrganization)
        self.isInFotobond = organization.fotobondClubNumber?.id != nil // is club member of Dutch photo club federation
        self.status = organization.status
    }

    /// For the purple marker of the organization a map is about, shown next to its name by `MapsViewInfo`:
    /// a purple ghost if the organization is inactive, a purple cross if it is out of scope.
    /// The map's own organization is always purple, so Fotobond membership and the settings don't matter.
    init(mapOrganizationType: OrganizationTypeEnum, status: OrganizationStatus) {
        self.organizationType = mapOrganizationType
        self.isOwn = true
        self.isInFotobond = false
        self.status = status
    }

    static let width: CGFloat = 30 // matches MapKit's own marker (iPhone simulator, Oct 2026)
    static let height: CGFloat = 36

    var body: some View {
        MapMarkerBalloonDrawing(organizationType: organizationType,
                                color: markerTint(organizationType: organizationType,
                                                  isOwn: isOwn,
                                                  isInFotobond: isInFotobond,
                                                  status: status,
                                                  settings: settingsModel.settings),
                                isGhost: status.hasInactiveTrait,
                                isOutOfScope: status.isOutOfScope)
    }
}

extension OrganizationStatus {
    /// Whether an organization with this status has the inactive trait: the in-memory counterpart of the predicate of
    /// `OrganizationTrait.inactive`. Such an organization gets a ghost marker, and the line "No longer active" or
    /// "May no longer be active" (`displayNameForAppUI`) on its Maps card and Clubs tab header (#892).
    var hasInactiveTrait: Bool {
        switch self {
        case .inactive, .possiblyInactive: true
        case .active, .rejected: false
        }
    }

    /// Whether an organization with this status gets the out-of-scope marker, a cross (#914).
    /// Data#125 plans to rename `.rejected` to `.outOfScope`; this app already says "out of scope" to users.
    var isOutOfScope: Bool {
        self == .rejected
    }
}

/// The balloon of a `MapMarkerBalloon`, in a given color.
/// Kept separate so that the Preview below can show every combination of settings side by side,
/// while the app itself only ever uses the one set of settings it has.
/// Also used directly where a marker is an icon with a color of its own: the Settings tab's Maps section
/// (`SettingsViewOrganizationsSection.markerIcon`).
struct MapMarkerBalloonDrawing: View {

    let organizationType: OrganizationTypeEnum
    let color: Color // from `markerTint`
    let isGhost: Bool
    var isOutOfScope: Bool = false // only out-of-scope markers (and their Settings icon) pass true

    private static let outlineWidth: CGFloat = 1.5

    /// A ghost's outline: round dots, because a zero-length dash with a round cap is drawn as a dot.
    private static let ghostOutline = StrokeStyle(lineWidth: 2, lineCap: .round, dash: [0, 4])

    /// The SF Symbol for the organization's type, drawn in the round part unless the organization is out of scope.
    private var systemImage: String {
        switch organizationType {
        case .club: "camera.fill"
        case .museum: "building.columns.fill"
        case .unknown: "questionmark"
        }
    }

    /// What the round part shows: for an out-of-scope organization the character ✘ (U+2718, heavy ballot X), which
    /// looks as if someone crossed it out by hand, else the type's symbol. SF Symbols has no hand-drawn cross.
    /// So an out-of-scope club and museum look the same, which is fine for a marker meant for maintainers.
    @ViewBuilder private var symbol: some View {
        if isOutOfScope {
            Text(verbatim: "✘") // not an emoji, so it takes the tint, unlike ❌ or ✖️
                .font(.system(size: 16, weight: .semibold)) // overrides the 14 pt in `body`: ✘ looks small at 14
        } else {
            Image(systemName: systemImage)
        }
    }

    var body: some View {
        balloon
            .overlay(alignment: .top) {
                symbol
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(isGhost ? color : .white)
                    .frame(width: MapMarkerBalloon.width, height: MapMarkerBalloon.width) // centered in the round part
            }
            .shadow(color: .black.opacity(isGhost ? 0.2 : 0.4), radius: 3, x: 3, y: 3)
            .frame(width: MapMarkerBalloon.width, height: MapMarkerBalloon.height)
    }

    /// The balloon without its symbol. A normal one is filled with `color` and has a thin solid outline.
    /// A ghost is a pale tint of `color` over a mostly opaque white, so the map barely shows through, in light and in
    /// dark mode alike, with a dotted outline in `color`.
    @ViewBuilder
    private var balloon: some View {
        if isGhost {
            MapMarkerBalloonShape()
                .fill(color.opacity(0.2))
                .background(MapMarkerBalloonShape().fill(.white.opacity(0.8)))
                .overlay(MapMarkerBalloonShape().stroke(color, style: Self.ghostOutline))
        } else {
            MapMarkerBalloonShape()
                .fill(color)
                .stroke(.secondary, lineWidth: Self.outlineWidth)
        }
    }
}

/// A circle with a point at the bottom center: the outline of a `MapMarkerBalloon`.
private struct MapMarkerBalloonShape: Shape {

    /// Half the width of the point where it leaves the circle, as an angle seen from the circle's center.
    private static let pointHalfAngle: Double = .pi / 8 // 22.5°

    func path(in rect: CGRect) -> Path {
        let radius = rect.width / 2
        let center = CGPoint(x: rect.midX, y: rect.minY + radius)
        let tip = CGPoint(x: rect.midX, y: rect.maxY)

        let halfAngle = Self.pointHalfAngle // between straight down and where the point leaves the circle
        let right = CGPoint(x: center.x + radius * sin(halfAngle), y: center.y + radius * cos(halfAngle))

        var path = Path()
        path.move(to: tip)
        path.addLine(to: right)
        // From the lower right, over the top, to the lower left.
        path.addArc(center: center, radius: radius,
                    startAngle: .radians(.pi / 2 - halfAngle), endAngle: .radians(.pi / 2 + halfAngle),
                    clockwise: true)
        path.closeSubpath()
        return path
    }
}

// MARK: - Previews

// Shows the marker for each organization type and highlight setting, as markerTint colors it:
// on another organization (left column) and on the map's own organization (right column).

#Preview {
    // A Grid makes each column as wide as its widest cell. Giving both headers this width makes the marker columns
    // equally wide, so the markers are evenly spaced.
    let markerColumnWidth: CGFloat = 50

    let rows: [TintPreviewRow] = [
        TintPreviewRow("MUSEUM", .museum),
        TintPreviewRow("CLUB, no highlight", .club),
        TintPreviewRow("Fotobond CLUB, highlight Fotobond", .club,
                       isInFotobond: true, settings: .highlighting(fotobond: true)),
        TintPreviewRow("other CLUB, highlight Fotobond", .club, settings: .highlighting(fotobond: true)),
        TintPreviewRow("Fotobond CLUB, highlight others", .club,
                       isInFotobond: true, settings: .highlighting(fotobond: false)),
        TintPreviewRow("other CLUB, highlight others", .club, settings: .highlighting(fotobond: false)),
        TintPreviewRow("unknown type", .unknown),
        TintPreviewRow("inactive MUSEUM", .museum, status: .inactive),
        TintPreviewRow("inactive CLUB", .club, status: .inactive),
        TintPreviewRow("inactive Fotobond CLUB, highlight", .club,
                       isInFotobond: true, status: .inactive, settings: .highlighting(fotobond: true)),
        TintPreviewRow("out-of-scope CLUB", .club, status: .rejected),
        TintPreviewRow("out-of-scope Fotobond CLUB, highlight", .club,
                       isInFotobond: true, status: .rejected, settings: .highlighting(fotobond: true))
    ]

    Grid(horizontalSpacing: 20, verticalSpacing: 10) { // a Grid, so the cells line up in columns
        GridRow {
            Color.clear.gridCellUnsizedAxes([.horizontal, .vertical]) // empty corner cell
            Text(verbatim: "other").frame(width: markerColumnWidth)
            Text(verbatim: "own").frame(width: markerColumnWidth)
        }
        ForEach(rows.indices, id: \.self) { index in
            let row = rows[index]
            GridRow {
                Text(verbatim: row.label)
                    .lineLimit(1)
                    .gridColumnAlignment(.leading) // applies to the whole first column
                ForEach([false, true], id: \.self) { isOwn in
                    MapMarkerBalloonDrawing(organizationType: row.type,
                                            color: markerTint(organizationType: row.type,
                                                              isOwn: isOwn,
                                                              isInFotobond: row.isInFotobond,
                                                              status: row.status,
                                                              settings: row.settings),
                                            isGhost: row.status.hasInactiveTrait,
                                            isOutOfScope: row.status.isOutOfScope)
                }
            }
        }
    }
    .font(.footnote) // small enough for the longest label to fit on one line
    .padding()
    .background(Color(.systemGray4))
    Text(verbatim: "The highlight color is set in the Settings tab.")
}

/// One row of the preview: an organization type, and what else its marker's tint depends on.
private struct TintPreviewRow {
    let label: String
    let type: OrganizationTypeEnum
    let isInFotobond: Bool
    let status: OrganizationStatus
    let settings: SettingsStruct

    init(_ label: String, _ type: OrganizationTypeEnum,
         isInFotobond: Bool = false, status: OrganizationStatus = .active, settings: SettingsStruct = .defaultValue) {
        self.label = label
        self.type = type
        self.isInFotobond = isInFotobond
        self.status = status
        self.settings = settings
    }
}

private extension SettingsStruct {
    /// The default settings, but highlighting either the Fotobond clubs or the other clubs.
    static func highlighting(fotobond: Bool) -> SettingsStruct {
        var settings = SettingsStruct.defaultValue
        settings.highlightFotobondNL = fotobond
        settings.highlightNonFotobondNL = !fotobond
        return settings
    }
}
