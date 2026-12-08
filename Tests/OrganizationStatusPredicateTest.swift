//
//  OrganizationStatusPredicateTest.swift
//  Photo Club HubTests
//
//  Created by Claude Code (guided by Peter van den Hamer) on 23/11/2026.
//

import Testing              // for macros like @Test
import CoreData             // for NSFetchRequest
import Photo_Club_Hub_Data  // for PersistenceController, Organization, OrganizationStatus, etc.
@testable import Photo_Club_Hub

// Organizations that stopped, or may have stopped, are hidden unless "showInactiveOrganizations" is on (#891, #892).
// Rejected organizations are never shown. The Maps tab (organizationPredicate) and the Clubs tab (memberPredicate)
// must agree, so each test of the settings checks both.
@Suite("Settings hide inactive and rejected organizations")
@MainActor
struct OrganizationStatusPredicateTests {

    private let context = PersistenceController(inMemory: true).container.viewContext

    /// Creates one club per `OrganizationStatus`, with that status as its name,
    /// and gives each club one current member, with that status as the member's family name.
    private func createClubPerStatus() throws {
        for status in OrganizationStatus.allCases { // .active, .inactive, .possiblyInactive, .rejected
            let organization = Organization.findCreateUpdate( // one organization per status
                context: context,
                organizationTypeEnum: OrganizationTypeEnum.club,
                idPlus: OrganizationIdPlus(fullName: status.rawValue, // e.g. "active"
                                           town: "Testtown",
                                           nickname: status.rawValue) // e.g. "active"
            )
            organization.status_ = status.rawValue // the public init of OrganizationOptionalFields has no status
            let photographer = Photographer.findCreateUpdate( // one photographer per status
                context: context,
                personName: PersonName(givenName: "Jan", infixName: "", familyName: status.rawValue)
            )
            _ = MemberPortfolio.findCreateUpdate( // put photographer "active" in club "active", etc.
                bgContext: context,
                organization: organization,
                photographer: photographer // different photographer for every clubs in the for-loop
            )
        }
        try context.save()
    }

    /// Names of the clubs (that pass the filters) shown on the Maps tab, and family names of the members on the Clubs tab.
    /// A club and its member share a name, so the two sets of Strings can be compared directly
    /// (a status name from `createClubPerStatus`, or a template club's name from `createTemplateClubs`).
    private func shownClubsAndMembers(_ settings: SettingsStruct) throws -> (clubs: Set<String>, members: Set<String>) {
        let organizationRequest = NSFetchRequest<Organization>(entityName: "Organization")
        organizationRequest.predicate = settings.organizationPredicate // fancily computed property

        let memberRequest = NSFetchRequest<MemberPortfolio>(entityName: "MemberPortfolio")
        memberRequest.predicate = settings.memberPredicate  // fancily computed property

        return (clubs: Set(try context.fetch(organizationRequest).map { $0.fullName }),
                members: Set(try context.fetch(memberRequest).map { $0.photographer.familyName }))
    }

    /// Adds two template clubs (#900), each with one current member whose family name is the club's name:
    /// "template" (active) and "inactiveTemplate" (stopped, so it has two traits).
    private func createTemplateClubs() throws {
        for (orgName, status) in [("template", OrganizationStatus.active),
                                  ("inactiveTemplate", .inactive)] {
            let organization = Organization.findCreateUpdate(
                context: context,
                organizationTypeEnum: OrganizationTypeEnum.club,
                idPlus: OrganizationIdPlus(fullName: orgName, town: "Testtown", nickname: orgName)
            )
            organization.status_ = status.rawValue
            organization.isTemplate = true // all these clubs are template clubs
            let photographer = Photographer.findCreateUpdate(
                context: context,
                personName: PersonName(givenName: "Jan", infixName: "", familyName: orgName)
            )
            _ = MemberPortfolio.findCreateUpdate(bgContext: context, organization: organization,
                                                 photographer: photographer)
        }
        try context.save()
    }

    /// The default settings, with every setting these tests depend on explicitly given a value inside this function
    /// so that a change to `SettingsStruct.defaultValue` can't change the test specifications.
    ///
    /// `clubsAndMuseumsBothOn` turns museums on as well as clubs, so that `organizationPredicate` uses a shortcut
    /// for "all types". Off, it builds a "clubs only" clause instead. The test data holds only clubs, so both return the
    /// same result, and the trait clause gets tested on both paths.
    private func baselineSettings(showInactive: Bool, clubsAndMuseumsBothOn: Bool) -> SettingsStruct {
        var settings = SettingsStruct.defaultValue // following lines overrule the defaultValues we care about here

        settings.showClubs = true           // the test data holds only clubs
        settings.showCurrentMembers = true  // the test data holds only current members
        settings.showStandardOrganizations = true
        settings.showInactiveOrganizations = showInactive
        settings.showTemplateOrganizations = false
        settings.showMuseums = clubsAndMuseumsBothOn
        return settings
    }

    /// One run of `organizationSwitches`: the three switches, and the club names expected on both tabs
    /// (see `createClubPerStatus` and `createTemplateClubs`).
    struct OrganizationSwitchCombination: Sendable {
        let standard: Bool
        let inactive: Bool
        let template: Bool
        let expectedNames: Set<String> // order insensitive
    }

    // An organization is shown if it has at least one trait who's switch is enabled (Data#111), so the template club
    // that stopped is shown with either the inactive or the template switch on. The rejected club never shows.
    // Every combination runs on both paths of `organizationPredicate` (see `baselineSettings`),
    // except all three switches off, which `organizationTraitsOff` tests.
    @Test("Organizations and their members follow the standard, inactive and template switches", arguments: [
        OrganizationSwitchCombination(standard: true,
                                      inactive: false,
                                      template: false,
                                      expectedNames: ["active"]),
        OrganizationSwitchCombination(standard: true,
                                      inactive: false,
                                      template: true,
                                      expectedNames: ["active", "template", "inactiveTemplate"]),
        OrganizationSwitchCombination(standard: true,
                                      inactive: true,
                                      template: false,
                                      expectedNames: ["active", "inactive", "possiblyInactive", "inactiveTemplate"]),
        OrganizationSwitchCombination(standard: true,
                                      inactive: true,
                                      template: true,
                                      expectedNames: ["active", "inactive", "possiblyInactive",
                                                      "template", "inactiveTemplate"]),
        // (false,false,false) is redundant with test "Clubs and museums off...", but added for clarity
        OrganizationSwitchCombination(standard: false,
                                      inactive: false,
                                      template: false,
                                      expectedNames: []),
        OrganizationSwitchCombination(standard: false,
                                      inactive: false,
                                      template: true,
                                      expectedNames: ["template", "inactiveTemplate"]),
        OrganizationSwitchCombination(standard: false,
                                      inactive: true,
                                      template: false,
                                      expectedNames: ["inactive", "possiblyInactive", "inactiveTemplate"]),
        OrganizationSwitchCombination(standard: false,
                                      inactive: true,
                                      template: true,
                                      expectedNames: ["inactive", "possiblyInactive", "template", "inactiveTemplate"])
    ], [true, false]) // clubsAndMuseumsBothOn
    func organizationSwitches(switches: OrganizationSwitchCombination, clubsAndMuseumsBothOn: Bool) throws {
        try createClubPerStatus()
        try createTemplateClubs()
        // apply the four parameterized settings Toggles
        var settings: SettingsStruct = baselineSettings(showInactive: switches.inactive, // 1
                                                        clubsAndMuseumsBothOn: clubsAndMuseumsBothOn) // 2
        settings.showStandardOrganizations = switches.standard // 3
        settings.showTemplateOrganizations = switches.template // 4
        let shownClubsAndMembers = try shownClubsAndMembers(settings)
        #expect(shownClubsAndMembers.clubs == switches.expectedNames)
        #expect(shownClubsAndMembers.members == switches.expectedNames)
    }

    // With clubs and museums off the maps show nothing, and `couldShowOrganizations` tells the Maps tab to explain why.
    // The Clubs tab ignores these two toggles, so its members stay.
    @Test("Clubs and museums off: no organizations, members still shown", arguments: [true, false])
    func organizationTypesOff(showInactive: Bool) {
        var settings = baselineSettings(showInactive: showInactive,
                                        clubsAndMuseumsBothOn: false) // current members on
        settings.showClubs = false
        settings.showMuseums = false
        #expect(settings.organizationPredicate == NSPredicate(format: "FALSEPREDICATE"))
        #expect(settings.couldShowOrganizations == false)
        #expect(settings.memberPredicate != NSPredicate(format: "FALSEPREDICATE"))
        #expect(settings.couldShowMembers == true)
    }

    // With every member category off the Clubs tab shows nothing, and `couldShowMembers` tells it to explain why.
    // The Maps tab doesn't depend on member categories, so its clubs stay.
    @Test("All member categories off: no members, organizations still shown", arguments: [true, false])
    func memberCategoriesOff(showInactive: Bool) {
        var settings = baselineSettings(showInactive: showInactive,
                                        clubsAndMuseumsBothOn: false) // clubs on
        settings.showCurrentMembers = false
        settings.showOfficers = false // set after showCurrentMembers, whose didSet also sets it
        settings.showAspiringMembers = false
        settings.showHonoraryMembers = false
        settings.showFormerMembers = false
        settings.showDeceasedMembers = false // set after showFormerMembers, whose didSet also sets it
        settings.showExternalCoaches = false
        #expect(settings.memberPredicate == NSPredicate(format: "FALSEPREDICATE"))
        #expect(settings.couldShowMembers == false)
        #expect(settings.organizationPredicate != NSPredicate(format: "FALSEPREDICATE"))
        #expect(settings.couldShowOrganizations == true)
    }

    // With the standard, inactive and template switches all off, both tabs show nothing, and
    // `couldShowOrganizationTraits` tells both to explain why (#900). Clubs and current members stay on.
    @Test("Standard, inactive and template organizations off: no organizations, no members", arguments: [true, false])
    func organizationTraitsOff(clubsAndMuseumsBothOn: Bool) {
        // the inactive and template switches are off
        var settings = baselineSettings(showInactive: false,
                                        clubsAndMuseumsBothOn: clubsAndMuseumsBothOn)
        settings.showStandardOrganizations = false
        #expect(settings.organizationPredicate == NSPredicate(format: "FALSEPREDICATE"))
        #expect(settings.memberPredicate == NSPredicate(format: "FALSEPREDICATE"))
        #expect(settings.couldShowOrganizationTraits == false)
        #expect(settings.couldShowOrganizations == false)
        #expect(settings.couldShowOrganizationTypes == true)
        #expect(settings.couldShowMembers == true)
    }

    // The People tab hides what is never shown, rejected organizations, and follows only the template switch (#900).
    @Test("People tab: a photographer known only from a rejected club is hidden, inactive clubs stay")
    func peopleTabHidesRejected() throws {
        try createClubPerStatus()
        let photographers = try context.fetch(NSFetchRequest<Photographer>(entityName: "Photographer"))
        let shown = Set(photographers.filter { $0.isShownOnPeopleTab(showingTemplates: false) }.map { $0.familyName })
        #expect(shown == ["active", "inactive", "possiblyInactive"]) // "rejected" case not shown
    }

    // A template club's members follow the template switch, whatever the club's status: "rejectedTemplate" stands in
    // for the Outlaws, shown with the switch on like in the other tabs.
    @Test("People tab: members of template clubs follow the template switch", arguments: [
        (showingTemplates: false, expected: ["active", "inactive", "possiblyInactive"]),
        (showingTemplates: true,
         expected: ["active", "inactive", "possiblyInactive", "template", "inactiveTemplate", "rejectedTemplate"])
    ])
    func peopleTabFollowsTemplateSwitch(showingTemplates: Bool, expected: [String]) throws {
        try createClubPerStatus()
        try createTemplateClubs()
        let rejectedTemplate = Organization.findCreateUpdate(
            context: context,
            organizationTypeEnum: OrganizationTypeEnum.club,
            idPlus: OrganizationIdPlus(fullName: "rejectedTemplate", town: "Testtown", nickname: "rejectedTemplate")
        )
        rejectedTemplate.status_ = OrganizationStatus.rejected.rawValue
        rejectedTemplate.isTemplate = true
        _ = MemberPortfolio.findCreateUpdate(
            bgContext: context,
            organization: rejectedTemplate,
            photographer: Photographer.findCreateUpdate(
                context: context,
                personName: PersonName(givenName: "Jan", infixName: "", familyName: "rejectedTemplate")
            )
        )
        try context.save()

        let photographers = try context.fetch(NSFetchRequest<Photographer>(entityName: "Photographer"))
        let shown = photographers.filter { $0.isShownOnPeopleTab(showingTemplates: showingTemplates) }
        #expect(Set(shown.map { $0.familyName }) == Set(expected))
    }

    @Test("People tab: only the membership of the rejected club is left out")
    func peopleTabLeavesOutRejectedMembership() throws {
        try createClubPerStatus()
        let photographer = Photographer.findCreateUpdate(
            context: context,
            personName: PersonName(givenName: "Jan", infixName: "", familyName: "both")
        )
        let organizations = try context.fetch(NSFetchRequest<Organization>(entityName: "Organization"))
        for organization in organizations where [.active, .rejected].contains(organization.status) {
            _ = MemberPortfolio.findCreateUpdate(bgContext: context,
                                                 organization: organization,
                                                 photographer: photographer)
        }
        try context.save()

        #expect(photographer.isShownOnPeopleTab(showingTemplates: false))
        #expect(photographer.peopleTabMemberships(showingTemplates: false).map { $0.organization.status } == [.active])
    }

    @Test("People tab: a photographer without any membership is shown")
    func peopleTabShowsPhotographerWithoutMembership() throws {
        let photographer = Photographer.findCreateUpdate(
            context: context,
            personName: PersonName(givenName: "Jan", infixName: "", familyName: "none")
        )
        try context.save()
        #expect(photographer.isShownOnPeopleTab(showingTemplates: false))
    }

}
