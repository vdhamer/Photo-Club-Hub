//
//  ReadmeSectionOnFeaturesAndTipsPt2.swift
//  Photo Club Hub
//
//  Created by Peter van den Hamer on 24/04/2026.
//

import SwiftUI // for View

/// Second half of the "Features and Tips" chapter, §3.07 to §3.13, shown right after `ReadmeSectionOnFeaturesAndTips`.
/// It has no chapter header of its own: on screen the two halves read as one chapter.
struct ReadmeSectionOnFeaturesAndTipsPt2: View {
    let geo: GeometryProxy
    public init(geo: GeometryProxy) { self.geo = geo }
    @Environment(\.bothSizeClassesRegular) private var bothSizeClassesRegular

    var body: some View {
        Group {

            ReadmeSection(LocalizedStringResource("§3.07.a",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "Title of a section of the Readme screen"),
                          geo: geo)
            ReadmeSection(LocalizedStringResource("§3.07.b",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "Paragraph in the Readme screen"),
                          geo: geo)
            ReadmeSection(LocalizedStringResource("§3.07.c",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "Paragraph in the Readme screen"),
                          geo: geo)
            ReadmeCaptionedImage("Maps",
                                 imageSize: CGSize(width: geo.size.width * 0.95,
                                                   height: bothSizeClassesRegular ? 400 : 200),
                                 caption: LocalizedStringResource("Amsterdam has two photography museums.",
                                                                  table: "PhotoClubHub.Readme",
                                                                  comment: "Example of a link to a club web site"))

            ReadmeSection(LocalizedStringResource("§3.08.a",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "Title of a section of the Readme screen"),
                          geo: geo)
            ReadmeSection(LocalizedStringResource("§3.08.b",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "Paragraph in the Readme screen"),
                          geo: geo)

            ReadmeSection(LocalizedStringResource("§3.09.a",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "Title of a section of the Readme screen"),
                          geo: geo)
            ReadmeSection(LocalizedStringResource("§3.09.b",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "Paragraph in the Readme screen"),
                          geo: geo)
            ReadmeCaptionedImage("Website",
                                 imageSize: CGSize(width: geo.size.width * 0.7,
                                                   height: bothSizeClassesRegular ? 300 : 250),
                                 caption: LocalizedStringResource("Example of a link to a club web site",
                                                                  table: "PhotoClubHub.Readme",
                                                                  comment: "Example of a link to a club web site"))

            ReadmeSection(LocalizedStringResource("§3.10.a",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "Title of a section of the Readme screen"),
                          geo: geo)
            ReadmeSection(LocalizedStringResource("§3.10.b",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "Paragraph in the Readme screen"),
                          geo: geo)
            ReadmeSection(LocalizedStringResource("§3.10.c",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "Paragraph in the Readme screen"),
                          geo: geo)
            ReadmeSection(LocalizedStringResource("§3.10.d",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "Paragraph in the Readme screen"),
                          geo: geo)
            ReadmeSection(LocalizedStringResource("§3.10.e",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "Paragraph in the Readme screen"),
                          geo: geo)
            ReadmeCaptionedImage("2021_FotogroepWaalre_058",
                                 imageSize: CGSize(width: 250, height: 375),
                                 caption: LocalizedStringResource("© Greetje van Son",
                                                                  table: "PhotoClubHub.Readme",
                                                                  comment: "Caption of an image on the Readme page"))

            ReadmeSection(LocalizedStringResource("§3.11.a",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "Title of a section of the Readme screen"),
                          geo: geo)
            ReadmeSection(LocalizedStringResource("§3.11.b",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "Paragraph in the Readme screen"),
                          geo: geo)
            ReadmeSection(LocalizedStringResource("§3.11.c",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "Paragraph in the Readme screen"),
                          geo: geo)
            ReadmeCaptionedImage("Settings",
                                 imageSize: CGSize(width: geo.size.width * 0.8, height: 400),
                                 caption: LocalizedStringResource("The Settings tab.",
                                                                  table: "PhotoClubHub.Readme",
                                                                  comment: "Caption of an image on the Readme page"))
            Text(verbatim: "")

            ReadmeSection(LocalizedStringResource("§3.12.a",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "Title of a section of the Readme screen"),
                          geo: geo)
            ReadmeSection(LocalizedStringResource("§3.12.b",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "Paragraph in the Readme screen"),
                          geo: geo)
            ReadmeSection(LocalizedStringResource("§3.12.c",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "Paragraph in the Readme screen"),
                          geo: geo)

            ReadmeCaptionedImage("Play-button",
                                 imageSize: CGSize(width: geo.size.width * 0.8, height: 200),
                                 caption: LocalizedStringResource("Buttons for the automatic slide show",
                                                                  table: "PhotoClubHub.Readme",
                                                                  comment:
                                                                        "Caption about Play button on the Readme page"))
            Text(verbatim: "")

            ReadmeSection(LocalizedStringResource("§3.13.a",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "Title of a section of the Readme screen"),
                          geo: geo)
            ReadmeSection(LocalizedStringResource("§3.13.b",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "Paragraph in the Readme screen"),
                          geo: geo)
            ReadmeCaptionedImage("FotobondNL",
                                 imageSize: CGSize(width: geo.size.width * 0.8,
                                                   height: bothSizeClassesRegular ? 500 : 400),
                                 caption: LocalizedStringResource("Highlighted clubs are part of the Fotobond",
                                                                  table: "PhotoClubHub.Readme",
                                                                  comment:
                                                                        "Caption about Fotobond clubs on Readme page"))
            ReadmeSection(LocalizedStringResource("§3.13.c",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "Paragraph in the Readme screen"),
                          geo: geo)

            Text(verbatim: "")

        }
    }
}
