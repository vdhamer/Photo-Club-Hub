//
//  ReadmeSectionOnApp.swift
//  Photo Club Hub
//
//  Created by Peter van den Hamer on 24/04/2026.
//

import SwiftUI

public struct ReadmeSectionOnApp: View {
    let geo: GeometryProxy
    public init(geo: GeometryProxy) { self.geo = geo }
    @Environment(\.bothSizeClassesRegular) private var bothSizeClassesRegular

    public var body: some View {
        Group {

            ReadmeSectionHeader(LocalizedStringResource("The App",
                                                        table: "PhotoClubHub.Readme",
                                                        comment: "Title of one section of Readme screen"),
                                geo: geo
            )
            ReadmeSection(LocalizedStringResource("§1.1",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "The App section paragraph 1.1"),
                          geo: geo
            )
            ReadmeSection( LocalizedStringResource("§1.2",
                                                   table: "PhotoClubHub.Readme",
                                                   comment: "The App section paragraph 1.2"),
                           geo: geo
            )
            ReadmeSection( LocalizedStringResource("§1.3",
                                                   table: "PhotoClubHub.Readme",
                                                   comment: "The App section paragraph 1.3"),
                           geo: geo
            )

            ReadmeCaptionedImage("app_screenshots",
                                 // 0.61 is the image's height/width ratio, so on iPhone the image
                                 // fills the available width in both portrait and landscape
                                 imageSize: CGSize(width: geo.size.width,
                                                   height: bothSizeClassesRegular ? 500 : geo.size.width * 0.61),
                                 caption: LocalizedStringResource("Rotate phone 90° to view larger",
                                                                  table: "PhotoClubHub.Readme",
                                                                  comment: "Caption for image on Readme page"))

            ReadmeSection(LocalizedStringResource("§1.4",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "The App section paragraphs 1.4"),
                          geo: geo
            )
            ReadmeSection(LocalizedStringResource("§1.5",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "The App section paragraphs 1.5"),
                          geo: geo
            )
            ReadmeSection(LocalizedStringResource("§1.6",
                                                  table: "PhotoClubHub.Readme",
                                                  comment: "The App section paragraphs 1.6"),
                          geo: geo
            )
        }
    }
}

// MARK: - Previews

// Believe it or not, this preview actually works.
struct ReadmeSectionOnApp2627_Previews: PreviewProvider {
    @State static private var title = "Readme/App Preview"

    static var previews: some View {
        GeometryReader { geo in
            NavigationStack {
                ScrollView(.vertical, showsIndicators: true) {
                    ReadmeSectionOnApp(geo: geo)
                        .preferredColorScheme(.light)
                        .navigationTitle(title)
                        .previewInterfaceOrientation(.portrait)
                }
            }
        }
    }
}
