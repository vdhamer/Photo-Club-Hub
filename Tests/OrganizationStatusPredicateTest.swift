//
//  OrganizationStatusPredicateTest.swift
//  Photo Club HubTests
//
//  Created by Claude Code (guided by Peter van den Hamer) on 23/11/2026.
//

import Testing
import CoreData // for NSFetchRequest
import Photo_Club_Hub_Data // for PersistenceController, Organization, OrganizationStatus, etc.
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
    private func createClubs() throws {
        for status in OrganizationStatus.allCases {
            let organization = Organization.findCreateUpdate(
                context: context,
                organizationTypeEnum: OrganizationTypeEnum.club,
                idPlus: OrganizationIdPlus(fullName: status.rawValue, // e.g. "active" or "possiblyInactive"
                                           town: "Testtown",
                                           nickname: status.rawValue) // e.g. "active" or "possiblyInactive"
            )
            organization.status_ = status.rawValue // the public init of OrganizationOptionalFields has no status
            let photographer = Photographer.findCreateUpdate(
                context: context,
                personName: PersonName(givenName: "Jan", infixName: "", familyName: status.rawValue)
            )
            _ = MemberPortfolio.findCreateUpdate(
                bgContext: context,
                organization: organization,
                photographer: photographer // different photographer for every clubs in the for-loop
            )
        }
        try context.save()
    }

    /// The default settings, with every setting these tests depend on set explicitly,
    /// so that a change to `SettingsStruct.defaultValue` can't change what they test.
    /// `allTypesShortcut` turns museums on as well as clubs, so that `organizationPredicate` takes its shortcut for
    /// "all types". Off, it builds a "clubs only" clause instead. The test data holds only clubs, so both give the same
    /// result, and the status clause gets tested on both paths.
    private func settings(showInactive: Bool, allTypesShortcut: Bool) -> SettingsStruct {
        var settings = SettingsStruct.defaultValue
        settings.showClubs = true // the test data holds only clubs
        settings.showCurrentMembers = true // the test data holds only current members
        settings.showStandardOrganizations = true
        settings.showInactiveOrganizations = showInactive
        settings.showTemplateOrganizations = false
        settings.showMuseums = allTypesShortcut
        return settings
    }

    /// Names of the clubs on the Maps tab, and family names of the members on the Clubs tab.
    /// Both are status names, so the two sets can be compared directly.
    private func shown(_ settings: SettingsStruct) throws -> (clubs: Set<String>, members: Set<String>) {
        let organizationRequest = NSFetchRequest<Organization>(entityName: "Organization")
        organizationRequest.predicate = settings.organizationPredicate // fancily computed property

        let memberRequest = NSFetchRequest<MemberPortfolio>(entityName: "MemberPortfolio")
        memberRequest.predicate = settings.memberPredicate  // fancily computed property

        return (clubs: Set(try context.fetch(organizationRequest).map { $0.fullName }),
                members: Set(try context.fetch(memberRequest).map { $0.photographer.familyName }))
    }

    @Test("By default only active clubs and their members are shown", arguments: [true, false])
    func activeOnly(allTypesShortcut: Bool) throws {
        try createClubs()
        let shown = try shown(settings(showInactive: false, allTypesShortcut: allTypesShortcut))
        #expect(shown.clubs == ["active"])
        #expect(shown.members == ["active"])
    }

    @Test("The setting adds inactive and possibly inactive clubs, but never rejected ones", arguments: [true, false])
    func inactiveToo(allTypesShortcut: Bool) throws {
        try createClubs()
        let shown = try shown(settings(showInactive: true, allTypesShortcut: allTypesShortcut))
        #expect(shown.clubs == ["active", "inactive", "possiblyInactive"]) // order insensitive because these are Sets
        #expect(shown.members == ["active", "inactive", "possiblyInactive"])
    }

    /// Adds two template clubs (#900), each with one current member whose family name is the club's name:
    /// "template" (active) and "inactiveTemplate" (stopped, so it has two traits).
    private func createTemplateClubs() throws {
        for (name, status) in [("template", OrganizationStatus.active),
                               ("inactiveTemplate", .inactive)] {
            let organization = Organization.findCreateUpdate(
                context: context,
                organizationTypeEnum: OrganizationTypeEnum.club,
                idPlus: OrganizationIdPlus(fullName: name, town: "Testtown", nickname: name)
            )
            organization.status_ = status.rawValue
            organization.isTemplate = true // all these clubs are template clubs
            let photographer = Photographer.findCreateUpdate(
                context: context,
                personName: PersonName(givenName: "Jan", infixName: "", familyName: name)
            )
            _ = MemberPortfolio.findCreateUpdate(bgContext: context, organization: organization,
                                                 photographer: photographer)
        }
        try context.save()
    }

    // An organization is shown if it has at least one trait that a switch shows (Data#111), so the template club that
    // stopped is shown with either switch on.
    @Test("Template clubs and their members follow their own switch", arguments: [
        (showInactive: false, showTemplates: false, expected: ["active"]),
        (showInactive: false, showTemplates: true, expected: ["active", "template", "inactiveTemplate"]),
        (showInactive: true, showTemplates: false,
            expected: ["active", "inactive", "possiblyInactive", "inactiveTemplate"]),
        (showInactive: true, showTemplates: true,
            expected: ["active", "inactive", "possiblyInactive", "template", "inactiveTemplate"])
    ])
    func templateClubs(showInactive: Bool, showTemplates: Bool, expected: [String]) throws {
        try createClubs()
        try createTemplateClubs()
        var settings = settings(showInactive: showInactive, allTypesShortcut: false)
        settings.showTemplateOrganizations = showTemplates
        let shown = try shown(settings)
        #expect(shown.clubs == Set(expected))
        #expect(shown.members == Set(expected))
    }

    // With clubs and museums off the maps show nothing, and `couldShowOrganizations` tells the Maps tab to explain why.
    // The Clubs tab ignores these two toggles, so its members stay.
    @Test("Clubs and museums off: no organizations, members still shown", arguments: [true, false])
    func organizationTypesOff(showInactive: Bool) {
        var settings = settings(showInactive: showInactive, allTypesShortcut: false) // current members on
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
        var settings = settings(showInactive: showInactive, allTypesShortcut: false) // clubs on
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
    // `couldShowOrganizationTraits` tells both to explain why (#900). Clubs, museums and members stay on.
    @Test("Standard, inactive and template organizations off: no organizations, no members", arguments: [true, false])
    func organizationTraitsOff(allTypesShortcut: Bool) {
        var settings = settings(showInactive: false, allTypesShortcut: allTypesShortcut) // template switch off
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
        try createClubs()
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
        try createClubs()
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
        try createClubs()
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
