//
//  ReadmeSectionOnFeaturesAndTipsPt1.swift
//  Photo Club Hub
//
//  Created by Peter van den Hamer on 24/04/2026.
//

import SwiftUI // for View
import Photo_Club_Hub_Data // for types like Organization

/// First half of the "Features and Tips" chapter, §3.01 to §3.06. `ReadmeSectionOnFeaturesAndTips2` contains the second half
/// to avoid exceeding SwiftLint's `type_body_length`.
struct ReadmeSectionOnFeaturesAndTipsPt1: View {
    let geo: GeometryProxy
    public init(geo: GeometryProxy) { self.geo = geo }
    @Environment(\.bothSizeClassesRegular) private var bothSizeClassesRegular
    // Minor differences between the iOS 26 and 17/18 versions are handled inline rather than having two file versions
    private var iOS2627: Bool { if #available(iOS 26, *) { true } else { false } }

    var body: some View {
        Group {

            ReadmeSectionHeader(LocalizedStringResource("Features and Tips",
                                                        table: "PhotoClubHub.Readme",
                                                        comment: "Title of one section of Readme screen"),
                                geo: geo)

            ReadmeSection(LocalizedStringResource("§3.01.a",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "Title of a section of the Readme screen"),
                          geo: geo)
            ReadmeSection(LocalizedStringResource("§3.01.b",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "Paragraph in the Readme screen"),
                          geo: geo, bottomPaddingAmount: 0)

            if iOS2627 {
                ReadmeCaptionedImage("Search-bar-26",
                                     imageSize: CGSize(width: geo.size.width * 0.8, height: 350),
                                     caption: LocalizedStringResource(
                                        "The _Clubs_ tab supports searching on name and expertise.",
                                        table: "PhotoClubHub.Readme",
                                        comment: "Figure caption about Search Bar on the Readme page"
                                     ),
                                     topPadding: 6
                )
            } else {
                ReadmeCaptionedImage("Search-bar-18",
                                     imageSize: CGSize(width: geo.size.width * 0.8, height: 350),
                                     caption: LocalizedStringResource(
                                        "The _Clubs_ tab supports searching on name and expertise.",
                                        table: "PhotoClubHub.Readme",
                                        comment: "Figure caption about Search Bar on the Readme page",
                                     ),
                                     topPadding: 6
                )
            }

            ReadmeSection(LocalizedStringResource("§3.01.c",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "Paragraph in the Readme screen"),
                          geo: geo)

            ReadmeSection(LocalizedStringResource("§3.02.a",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "Title of a section of the Readme screen"),
                          geo: geo)
            ReadmeSection(LocalizedStringResource("§3.02.b",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "Paragraph in the Readme screen"),
                          geo: geo, bottomPaddingAmount: 0)
            ReadmeCaptionedImage("Expertise",
                                 imageSize: CGSize(width: geo.size.width * 0.8, height: 260),
                                 caption: LocalizedStringResource("Supported (🏵) and temporary (🪲) expertise tags",
                                                                  table: "PhotoClubHub.Readme",
                                                                  comment:
                                                                   "Figure caption about Expertise on the Readme page"),
                                 topPadding: 6)

            ReadmeSection(LocalizedStringResource("§3.02.c",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "Paragraph in the Readme screen"),
                          geo: geo)

            ReadmeSection(LocalizedStringResource("§3.03.a",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "Title of a section of the Readme screen"),
                          geo: geo)
            ReadmeSection(LocalizedStringResource("§3.03.b",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "Paragraph in the Readme screen"),
                          geo: geo)
            ReadmeCaptionedImage("Localizations",
                                 imageSize: CGSize(width: geo.size.width * 0.95,
                                                   height: bothSizeClassesRegular ? 250 : 100),
                                 caption: LocalizedStringResource("Part of the internal translation table",
                                                                  table: "PhotoClubHub.Readme",
                                                                  comment:
                                                                       "Caption of Localizations image on Readme page"))

            ReadmeSection(LocalizedStringResource("§3.04.a",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "Title of a section of the Readme screen"),
                          geo: geo)
            ReadmeSection(LocalizedStringResource("§3.04.b",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "Paragraph in the Readme screen"),
                          geo: geo)
            ReadmeCaptionedImage("3D_map",
                                 imageSize: CGSize(width: geo.size.width * 0.8,
                                                   height: bothSizeClassesRegular ? 450 : 200),
                                 caption: LocalizedStringResource("Maps can be viewed in 3D",
                                                                  table: "PhotoClubHub.Readme",
                                                                  comment: "Caption of 3D image on Readme page"))

            ReadmeSection(LocalizedStringResource("§3.05.a",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "Title of a section of the Readme screen"),
                          geo: geo)
            ReadmeSection(LocalizedStringResource("§3.05.b",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "Paragraph in the Readme screen"),
                          geo: geo)
            ReadmeCaptionedImage("photographerimage",
                                 imageSize: CGSize(width: geo.size.width * 0.95, height: 75),
                                 caption: LocalizedStringResource("You can set a preference for thumbnails",
                                                                  table: "PhotoClubHub.Readme",
                                                                  comment: "Image caption on Readme page"))
            ReadmeSection(LocalizedStringResource("§3.05.c",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "Paragraph in the Readme screen"),
                          geo: geo)

            ReadmeSection(LocalizedStringResource("§3.06.a",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "Title of a section of the Readme screen"),
                          geo: geo)
            let persistenceController = PersistenceController.shared // for Core Data
            let viewContext = persistenceController.container.viewContext

            // Counts the standard clubs - regardless of the current state of the Settings switches (#900): the sentence
            // states how many real clubs the app knows, so it shouldn't change when standard clubs are switched off.
            let orgCount = Organization.count(context: viewContext,
                                              organizationTypeE: OrganizationTypeEnum.club,
                                              including: [.standard])
            ReadmeSection(LocalizedStringResource("§3.06.b \(orgCount)", // dynamic via query
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "Paragraph in the Readme screen"),
                          geo: geo)
            ReadmeSection(LocalizedStringResource("§3.06.c",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "Paragraph in the Readme screen"),
                          geo: geo)
            ReadmeSection(LocalizedStringResource("§3.06.d",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "Paragraph in the Readme screen"),
                          geo: geo)

        }
    }
}

// believe it or not, the following Preview does work
struct ReadmeSectionOnFeaturesAndTips_Previews: PreviewProvider {
    @State static private var title = "Readme Preview"

    static var previews: some View {
        GeometryReader { geo in
            NavigationStack {
                ScrollView(.vertical, showsIndicators: true) {
                    VStack {
                        ReadmeSectionOnFeaturesAndTipsPt1(geo: geo) // split only for file length considerations
                        ReadmeSectionOnFeaturesAndTipsPt2(geo: geo)
                    }
                        .preferredColorScheme(.light)
                        .navigationTitle(title)
                        .previewInterfaceOrientation(.portrait)
                }
            }
        }
    }
}
