//
//  SettingsViewOrganizationsSection.swift
//  Photo Club Hub
//
//  Created by Peter van den Hamer on 16/04/2026.
//

import SwiftUI
import SemanticColorPicker // for SemanticColor and SemanticColorPicker
import Photo_Club_Hub_Data // for OrganizationTypeEnum

struct SettingsViewOrganizationsSection: View {
    @Binding var settings: SettingsStruct

    var body: some View {
        Section(header: Text("Organizations",
                             tableName: "PhotoClubHub.SwiftUI",
                             comment: "In Settings, section title above map-related toggles"),
                footer: emptyMapsFooter,
                content: {

            HStack(spacing: SettingsView.iconSpacing) { // Show clubs
                markerIcon(organizationType: .club, color: .plainMarkerColor, // as a club on the maps
                           isShown: settings.showClubs)
                Toggle(String(localized: "Show clubs",
                              table: "PhotoClubHub.SwiftUI",
                              comment: "Label of toggle in Settings"),
                       isOn: $settings.showClubs.animation())
            }

            // The highlighting rows sit right below "Show clubs", which reveals them.
            // A highlighting row that can't apply is hidden rather than disabled: with clubs hidden on the maps there
            // is nothing to highlight, and only one of the two highlighting toggles can be on at a time.
            if settings.showClubs && !settings.highlightNonFotobondNL {
                HStack(spacing: SettingsView.iconSpacing) { // Highlight Fotobond clubs
                    highlightIcon
                    Toggle(String(localized: "Highlight Fotobond clubs",
                                  table: "PhotoClubHub.SwiftUI",
                                  comment: "Label of toggle in Settings"),
                           isOn: $settings.highlightFotobondNL.animation())
                }
            }

            if settings.showClubs && !settings.highlightFotobondNL {
                HStack(spacing: SettingsView.iconSpacing) { // Highlight non-Fotobond clubs
                    highlightIcon
                    Toggle(String(localized: "Highlight non-Fotobond clubs",
                                  table: "PhotoClubHub.SwiftUI",
                                  comment: "Label of toggle in Settings"),
                           isOn: $settings.highlightNonFotobondNL.animation())
                }
            }

            // Shown whenever clubs are, also while no highlighting is on, so the color can be chosen beforehand.
            // Then both highlighting toggles animate alike: the other toggle's row goes, and this row slides up.
            if settings.showClubs {
                HStack(spacing: SettingsView.iconSpacing) {
                    markerIcon(organizationType: .club, color: settings.highlightColor.color) // the chosen color
                    SemanticColorPicker(
                        String(localized: "Highlighting color",
                               table: "PhotoClubHub.SwiftUI",
                               comment: "Label of color picker in Settings"),
                        data: SemanticColor.palette,
                        selection: $settings.highlightColor)
                }
            }

            HStack(spacing: SettingsView.iconSpacing) { // Show museums
                markerIcon(organizationType: .museum, color: .plainMarkerColor, // as a museum on the maps
                           isShown: settings.showMuseums)
                Toggle(String(localized: "Show museums",
                              table: "PhotoClubHub.SwiftUI",
                              comment: "Label of toggle in Settings"),
                       isOn: $settings.showMuseums.animation())
            }

            // The four toggles below determine which organizations are shown on the Maps and Clubs tabs. The People
            // tab follows three of them, all but the inactive toggle (#915). The section is named after the concept,
            // "Organizations", not after a tab, so their labels don't name the tabs they apply to.
            // The toggles are hidden if clubs and museums are both off. Their values then still apply to the Clubs
            // and People tabs, which ignore those two toggles, but can't be changed until one is back on.
            // They stay visible while all four are off, so that they can be switched back on (#900, #914).

            // Topmost organization status toggle. Is similar to "Show current members" member toggles.
            // When switched off, it hides all organization from maps except those defined by the remaining
            // organization toggles (inactive, template, out-of-scope). So each toggle is about hiding/unhiding
            // a set of organizations. The standard set overlaps with none of the others by design, but the others can
            // overlap: "Template Club That Stopped" is both inactive and template, and shows while either toggle is on.
            // Likewise the Outlaws, both template and out of scope. On the People tab, stopped organizations count as
            // standard ones, so this toggle also hides their members there (#915).
            if settings.couldShowOrganizationTypes {
                HStack(spacing: SettingsView.iconSpacing) { // Show standard organizations
                    markerIcon(organizationType: settings.showClubs ? .club : .museum, // as a standard one on the maps
                               color: .plainMarkerColor, isShown: settings.showStandardOrganizations)
                    Toggle(isOn: $settings.showStandardOrganizations.animation()) {
                        // "clubs", "museums" or "organizations", as in the Maps tab's title
                        Text("Show standard \(settings.organizationLabel().lowercased())",
                             tableName: "PhotoClubHub.SwiftUI",
                             comment: "Label of toggle in Settings: show standard clubs and/or museums")
                    }
                }
            }

            // Organizations that stopped, or may have stopped (#891, #892). The only one of the four toggles that
            // doesn't apply to the People tab: a photographer's row already lists former memberships, so a club that
            // stopped belongs there too (#915).
            if settings.couldShowOrganizationTypes {
                HStack(spacing: SettingsView.iconSpacing) { // Show inactive organizations
                    markerIcon(organizationType: settings.showClubs ? .club : .museum, // the ghost it brings back
                               color: .mutedMarkerColor, isGhost: true, isShown: settings.showInactiveOrganizations)
                    Toggle(isOn: $settings.showInactiveOrganizations.animation()) {
                        // "clubs", "museums" or "organizations", as in the Maps tab's title
                        Text("Show inactive \(settings.organizationLabel().lowercased())",
                             tableName: "PhotoClubHub.SwiftUI",
                             comment: "Label of toggle in Settings: also show clubs and/or museums that stopped")
                    }
                }
            }

            // Separate from the inactive toggle: a different reason to hide something, so each toggle says exactly
            // what it shows (#900). Unlike that toggle, it also applies to the People tab, so no imaginary
            // photographer shows there either. Its second line says what a template is for.
            if settings.couldShowOrganizationTypes {
                HStack(spacing: SettingsView.iconSpacing) { // Show template organizations
                    markerIcon(organizationType: settings.showClubs ? .club : .museum, // as a template on the maps
                               color: .plainMarkerColor, isShown: settings.showTemplateOrganizations)
                    Toggle(isOn: $settings.showTemplateOrganizations.animation()) {
                        VStack(alignment: .leading) {
                            // "clubs", "museums" or "organizations", as in the Maps tab's title
                            Text("Show template \(settings.organizationLabel().lowercased())",
                                 tableName: "PhotoClubHub.SwiftUI",
                                 comment: "Label of toggle in Settings: also show example clubs and/or museums")
                            Text("Examples for people who edit the data files.",
                                 tableName: "PhotoClubHub.SwiftUI",
                                 comment: "Second line of the Show template organizations toggle in Settings")
                                .font(.footnote)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
            }

            // Organizations that maintainers examined and left out, such as an art circle (status rejected, #914).
            // Like the template toggle, it is meant for maintainers, applies to the People tab too, and its second
            // line says who it is for. "Out of scope" is the user-facing name; Data#125 plans the same name in code.
            if settings.couldShowOrganizationTypes {
                HStack(spacing: SettingsView.iconSpacing) { // Show out-of-scope organizations
                    markerIcon(organizationType: settings.showClubs ? .club : .museum, // the cross it brings
                               color: .mutedMarkerColor, isOutOfScope: true,
                               isShown: settings.showOutOfScopeOrganizations)
                    Toggle(isOn: $settings.showOutOfScopeOrganizations.animation()) {
                        VStack(alignment: .leading) {
                            // "clubs", "museums" or "organizations", as in the Maps tab's title
                            Text("Show out-of-scope \(settings.organizationLabel().lowercased())",
                                 tableName: "PhotoClubHub.SwiftUI",
                                 comment: "Label of toggle in Settings: also show clubs and/or museums left out")
                            Text("Checked and left out, for people who edit the data files.",
                                 tableName: "PhotoClubHub.SwiftUI",
                                 comment: "Second line of the Show out-of-scope organizations toggle in Settings")
                                .font(.footnote)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
            }
        }) // end of section
    } // end of body

    /// A note below the section while clubs and museums are both off, or the four organization trait toggles
    /// are all off, so an empty Maps or Clubs tab doesn't come as a surprise. The tabs say so too, but only once
    /// opened. `couldShowOrganizations` also decides `organizationPredicate`, so the two can't disagree.
    /// Clubs and museums come first, because while both are off the other four toggles are hidden.
    @ViewBuilder
    private var emptyMapsFooter: some View {
        if settings.couldShowOrganizationTypes == false {
            Text("Warning: Maps will show no markers when clubs and museums are both off.",
                 tableName: "PhotoClubHub.SwiftUI",
                 comment: "In Settings, footer of the Organizations section while Show clubs and Show museums are off")
        } else if settings.couldShowOrganizationTraits == false {
            Text("""
                 Warning: Maps and Clubs will show nothing when standard, inactive, template and out-of-scope \
                 organizations are all off.
                 """,
                 tableName: "PhotoClubHub.SwiftUI",
                 comment: "In Settings, footer of the Organizations section while its last four toggles are off")
        }
    }

    /// The icon of the highlighting rows: a club marker in the color a highlighted club gets on the maps, or in plain
    /// blue while highlighting is off. While it is on, the icon follows the color picker at once, because this view
    /// redraws whenever `settings` changes.
    private var highlightIcon: some View {
        markerIcon(organizationType: .club, color: Self.highlightIconColor(for: settings))
    }

    /// The color of `highlightIcon`: the chosen highlighting color while either highlighting toggle is on, else
    /// `plainMarkerColor`, as the maps then draw every club. Only one highlighting row is shown while one is on, so
    /// that row is the one that is on. A test checks that it matches the color highlighted clubs get on the maps.
    static func highlightIconColor(for settings: SettingsStruct) -> Color {
        let highlightIsUsed = settings.highlightFotobondNL || settings.highlightNonFotobondNL
        return highlightIsUsed ? settings.highlightColor.color : .plainMarkerColor
    }

    /// A map marker as a row's icon, so the rows together show what the maps show with the current settings: an
    /// organization type that is off has no marker. The color is chosen here, per row, to match `markerTint`.
    ///
    /// The marker is drawn over an invisible `mappin.square`, which gives it the size of an SF Symbol icon at
    /// `.title2`, so the labels line up with those of other Settings sections, also while the marker is not shown.
    /// The marker is shrunk to about that size.
    private func markerIcon(organizationType: OrganizationTypeEnum, color: Color, isGhost: Bool = false,
                            isOutOfScope: Bool = false, isShown: Bool = true) -> some View {
        Image(systemName: "mappin.square")
            .font(.title2)
            .hidden()
            .overlay {
                MapMarkerBalloonDrawing(organizationType: organizationType, color: color, isGhost: isGhost,
                                        isOutOfScope: isOutOfScope)
                    .scaleEffect(0.75)
                    .opacity(isShown ? 1 : 0) // keeps the space, so the label doesn't move
            }
            .accessibilityHidden(true) // decoration: the label and the toggle say it all to VoiceOver
    }
}

// MARK: - Previews

// Believe it or not, the following Preview actually works.
private struct SettingsOrganizationsPreviewHost: View {
    @StateObject var model = SettingsViewModel()

    var body: some View {
        NavigationStack {
            List {
                SettingsViewOrganizationsSection(settings: $model.settings)
            }
        }
    }
}

#Preview {
    SettingsOrganizationsPreviewHost()
}
