//
//  DualImageWithCaptionAndControls.swift
//  Photo Club Hub
//
//  Created by Peter van den Hamer on 10/05/2026.
//

import AudioToolbox // for AudioServicesPlayAlertSound
import SwiftUI // for View
import UIKit // for UINotificationFeedbackGenerator, UIDevice
import Photo_Club_Hub_Data // for many types like MemberPortfolio

/// Trailing-edge widget in a member row: an sizable thumbnail backed by a 20-wide toolbar strip.
/// The toolbar contains a portfolio link button and, when a second image is available, a flip control
/// that toggles between the Featured image and the Photographer's own image.
/// `flipImageFlag` is a binding so taps here propagate back to the parent view/row.
struct DualImageWithCaptionAndControls: View {
    /// who is this about? Observed even though both parents observe it too: a parent that re-renders passes
    /// the same object again, and SwiftUI then skips this body unless it observes the object itself.
    @ObservedObject var member: MemberPortfolio
    /// The membership's photographer, passed in by the caller rather than read from `member` in `init` (#874).
    /// Observed separately because the photographer's own image lives on the Photographer, not on the membership:
    /// during pull-to-refresh it can arrive from another club's file after this view is drawn,
    /// and observing `member` does not notice that (#862).
    @ObservedObject private var photographer: Photographer
    /// The language of the caption, including the club's town: the uiLanguage, passed down from the list
    /// (#890). `nil` (`Language` table not seeded yet, or a preview) gives the stored town.
    let uiLanguage: Language?
    let settings: SettingsStruct
    /// size of  square image
    let squareSize: CGFloat
    /// whether to show a caption below the image
    let caption: Bool
    /// current state of whether alternative image should be used
    @Binding var flipImageFlag: Bool
    /// Set by tapping the caption or chevron; the screen-level view owns the navigationDestination(item:).
    /// Navigation destinations may not be declared inside lazy containers (List rows, LazyVStack).
    @Binding var selectedPortfolio: MemberPortfolio?

    /// Reads nothing from `member`: SwiftUI can create this view for a membership that e.g. pull-to-refresh has just
    /// deleted (#874), so the caller passes in the photographer it has already checked.
    init(member: MemberPortfolio,
         photographer: Photographer,
         uiLanguage: Language?,
         settings: SettingsStruct,
         squareSize: CGFloat,
         caption: Bool,
         flipImageFlag: Binding<Bool>,
         selectedPortfolio: Binding<MemberPortfolio?>) {
        self.member = member
        self.photographer = photographer
        self.uiLanguage = uiLanguage
        self.settings = settings
        self.squareSize = squareSize
        self.caption = caption
        self._flipImageFlag = flipImageFlag
        self._selectedPortfolio = selectedPortfolio
    }

    /// This view observes `member`, so deleting it (by pull-to-refresh or any other deletion)
    /// re-runs this body directly, even when the caller's body has already skipped it.
    /// A deleted MemberPortfolio has had `photographer_` and `organization_` nullified,
    /// so skip it instead of tripping those accessors (#802, #874).
    var body: some View {
        if member.isUsable && member.photographer_ != nil {
            content
        }
    }

    @ViewBuilder private var content: some View {
        let imageChoice = ImageChoice(member: member,
                                      isImageFlipped: flipImageFlag,
                                      settingsForFeaturedImage: settings.preferenceForFeaturedImage)
        HStack(alignment: .top) {
            VStack { // combines Image and Caption
                // image
                AsyncImage(url: imageChoice.url) { phase in
                    if let image = phase.image {
                        image // Displays the loaded image
                            .resizable()
                            .scaledToFill()
                            .frame(height: squareSize)
                    } else if phase.error != nil  ||
                                member.featuredImage == nil {
                        Image("Question-mark") // Displays image indicating an error occurred
                            .resizable()
                            .scaledToFit()
                    } else {
                        ZStack {
                            Image("Tortoise") // Displays placeholder while loading
                                .resizable()
                                .scaledToFit()
                                .opacity(0.4)
                            ProgressView()
                                .scaleEffect(x: 2, y: 2, anchor: .center)
                                .blendMode(BlendMode.difference)
                        }
                    }
                }
                .frame(width: squareSize, height: squareSize)
                .clipShape(RoundedRectangle(cornerRadius: squareSize * 0.15))
                .shadow(color: .accentColor.opacity(0.5), radius: 3)
                .allowsHitTesting(false)
                .overlay {
                    // elaborate code was a (failed) attempt to prevent reacting to taps slightly outside Image
                    // Color.clear is skipped by hit-testing; a near-invisible fill keeps the shape tappable
                    // while naturally restricting the tap area to the rounded-rectangle path.
                    Rectangle()
                        .fill(Color.white.opacity(0.001))
                        .onTapGesture {
                            if isThumbnailFlippable(member: member) {
                                flipImageFlag.toggle()
                            } else if UIDevice.isIPad {
                                AudioServicesPlayAlertSound(SystemSoundID(1104)) // tock sound on iPad
                            } else {
                                UINotificationFeedbackGenerator().notificationOccurred(.warning)
                            }
                        }
                }

                // caption
                if caption {
                    // Button sets selectedPortfolio; the screen-level navigationDestination(item:) handles navigation.
                    // Navigation destinations may not live inside lazy containers (List rows, LazyVStack).
                    Button { selectedPortfolio = member } label: {
                        Text(verbatim: member.roleDescriptionOfClubTown(language: uiLanguage))
                            .frame(width: squareSize, height: 35)
                            .multilineTextAlignment(.center)
                            .font(.caption)
                            .lineLimit(2)
                            .truncationMode(.middle)
                            .dynamicTypeSize( // block xLarge (etc) dynamic type size for layout reasons
                                ...DynamicTypeSize.large)
                    }
                    .buttonStyle(.plain)
                    .tint(.primary)
                }
            }

            // vertical list of controls
            VStack {
                // Button sets selectedPortfolio; the screen-level navigationDestination(item:) handles navigation.
                // Navigation destinations may not live inside lazy containers (List rows, LazyVStack).
                Button { selectedPortfolio = member } label: {
                    Image(systemName: "chevron.right")
                        .foregroundStyle(Color.accentColor)
                }
                .buttonStyle(.plain)
                .tint(.primary)
                Spacer()
                if isThumbnailFlippable(member: member) {
                    Text(imageFlippedIndicator())
                        .onTapGesture(perform: {
                            flipImageFlag.toggle()
                        })
                        .foregroundStyle(Color.accentColor)
                }
            }
            .padding(.vertical, 5) // to align chevron with photographer name in MemberPortfolioRow
            .frame(width: 20, height: squareSize)
            .contentShape(Rectangle())
        }
    }

    private func imageFlippedIndicator() -> Image {
        if flipImageFlag {
            return Image(systemName: "arrow.trianglehead.2.clockwise.rotate.90")
        } else {
            return Image(systemName: "arrow.trianglehead.2.counterclockwise.rotate.90")
        }
    }

    private func isThumbnailFlippable(member: MemberPortfolio) -> Bool {
        return photographer.photographerImage != nil &&
        photographer.photographerImage != member.featuredImage
    }
}

// MARK: - Previews

// Believe it or not, the following Previews actually work.

struct DualImageWithCaptionAndControls_Previews: PreviewProvider {

    // Wrapper is required so @State is an instance property, which SwiftUI needs
    // to wire up the binding correctly. @State static var does not work in previews.
    struct Wrapper: View {
        var member: MemberPortfolio
        @State var flipImageFlag = false
        @State var selectedPortfolio: MemberPortfolio?
        let squareSize: CGFloat
        let caption: Bool

        var body: some View {
            NavigationStack {
                DualImageWithCaptionAndControls(member: member,
                                                photographer: member.photographer,
                                                uiLanguage: nil,
                                                settings: SettingsStruct.defaultValue,
                                                squareSize: squareSize,
                                                caption: caption,
                                                flipImageFlag: $flipImageFlag,
                                                selectedPortfolio: $selectedPortfolio)
                .padding()
            }
        }
    }

    static var previews: some View {
        let viewContext = PersistenceController.shared.container.viewContext

        let photographer = Photographer.findCreateUpdate(
            context: viewContext,
            personName: PersonName(givenName: "Jan", infixName: "de", familyName: "Korte"),
            optionalFields: PhotographerOptionalFields(
                photographerImage: URL(string: "https://thispersondoesnotexist.com")
            )
        )
        let organization = Organization.findCreateUpdate(
            context: viewContext,
            organizationTypeEnum: OrganizationTypeEnum.club,
            idPlus: OrganizationIdPlus(fullName: "TestClub", town: "SomeLocation", nickname: "IgnoreMe"),
            optionalFields: OrganizationOptionalFields()
        )
        let member = MemberPortfolio.findCreateUpdate(
            bgContext: viewContext,
            organization: organization,
            photographer: photographer,
            optionalFields: MemberOptionalFields(
                featuredImage: URL(string: "https://picsum.photos/500"),
                featuredImageThumbnail: URL(string: "https://picsum.photos/200"),
                level3URL: URL(string: "https://www.example.com")
            )
        )

        Wrapper(member: member, squareSize: 160, caption: true)
            .previewLayout(.sizeThatFits)

        Wrapper(member: member, squareSize: 80, caption: false)
            .previewLayout(.sizeThatFits)
    }
}
