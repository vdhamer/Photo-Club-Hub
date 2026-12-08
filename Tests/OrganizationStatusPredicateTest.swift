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
// Out-of-scope (rejected) organizations are hidden unless "showOutOfScopeOrganizations" is on (#914).
// The Maps tab (organizationPredicate) and the Clubs tab (memberPredicate) must agree, so each test of the settings
// checks both.
@Suite("Settings hide inactive, template and out-of-scope organizations")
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

    /// Names of the clubs (that pass the filters) shown on the Maps, and family names of the members on the Clubs tab.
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

    /// Adds three template clubs (#900), each with one current member whose family name is the club's name:
    /// "template" (active), "inactiveTemplate" (stopped, so it has two traits) and "rejectedTemplate" (out of scope,
    /// so it has two traits, like the Outlaws in the real data).
    private func createTemplateClubs() throws {
        for (orgName, status) in [("template", OrganizationStatus.active),
                                  ("inactiveTemplate", .inactive),
                                  ("rejectedTemplate", .rejected)] {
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
    /// for "all types". Off, it builds a "clubs only" clause instead. The test data holds only clubs,
    /// so both return the same result, and the trait clause gets tested on both paths.
    private func baselineSettings(showInactive: Bool, clubsAndMuseumsBothOn: Bool) -> SettingsStruct {
        var settings = SettingsStruct.defaultValue // following lines overrule the defaultValues we care about here

        settings.showClubs = true           // the test data holds only clubs
        settings.showCurrentMembers = true  // the test data holds only current members
        settings.showStandardOrganizations = true
        settings.showInactiveOrganizations = showInactive
        settings.showTemplateOrganizations = false
        settings.showOutOfScopeOrganizations = false
        settings.showMuseums = clubsAndMuseumsBothOn
        return settings
    }

    /// One run of `organizationSwitches`: the four switches, and the club names expected on both tabs
    /// (see `createClubPerStatus` and `createTemplateClubs`).
    struct OrganizationSwitchCombination: Sendable {
        let standard: Bool
        let inactive: Bool
        let template: Bool
        let outOfScope: Bool
        let expectedNames: Set<String> // order insensitive
    }

    // An organization is shown if it has at least one trait who's switch is enabled (Data#111), so the template club
    // that stopped is shown with either the inactive or the template switch on, and the out-of-scope template club
    // with either the template or the out-of-scope switch on.
    // Every combination runs on both paths of `organizationPredicate` (see `baselineSettings`),
    // except all four switches off, which `organizationTraitsOff` tests.
    @Test("Organizations and their members follow the standard, inactive, template and out-of-scope switches",
          arguments: [
        OrganizationSwitchCombination(standard: true,
                                      inactive: false,
                                      template: false,
                                      outOfScope: false,
                                      expectedNames: ["active"]),
        OrganizationSwitchCombination(standard: true,
                                      inactive: false,
                                      template: true,
                                      outOfScope: false,
                                      expectedNames: ["active", "template", "inactiveTemplate", "rejectedTemplate"]),
        OrganizationSwitchCombination(standard: true,
                                      inactive: true,
                                      template: false,
                                      outOfScope: false,
                                      expectedNames: ["active", "inactive", "possiblyInactive", "inactiveTemplate"]),
        OrganizationSwitchCombination(standard: true,
                                      inactive: true,
                                      template: true,
                                      outOfScope: false,
                                      expectedNames: ["active", "inactive", "possiblyInactive",
                                                      "template", "inactiveTemplate", "rejectedTemplate"]),
        // (false,false,false,false) is redundant with test "Clubs and museums off...", but added for clarity
        OrganizationSwitchCombination(standard: false,
                                      inactive: false,
                                      template: false,
                                      outOfScope: false,
                                      expectedNames: []),
        OrganizationSwitchCombination(standard: false,
                                      inactive: false,
                                      template: true,
                                      outOfScope: false,
                                      expectedNames: ["template", "inactiveTemplate", "rejectedTemplate"]),
        OrganizationSwitchCombination(standard: false,
                                      inactive: true,
                                      template: false,
                                      outOfScope: false,
                                      expectedNames: ["inactive", "possiblyInactive", "inactiveTemplate"]),
        OrganizationSwitchCombination(standard: false,
                                      inactive: true,
                                      template: true,
                                      outOfScope: false,
                                      expectedNames: ["inactive", "possiblyInactive",
                                                      "template", "inactiveTemplate", "rejectedTemplate"]),
        // the out-of-scope switch (#914): a selection of combinations rather than all eight
        OrganizationSwitchCombination(standard: false,
                                      inactive: false,
                                      template: false,
                                      outOfScope: true,
                                      expectedNames: ["rejected", "rejectedTemplate"]),
        OrganizationSwitchCombination(standard: true,
                                      inactive: false,
                                      template: false,
                                      outOfScope: true,
                                      expectedNames: ["active", "rejected", "rejectedTemplate"]),
        OrganizationSwitchCombination(standard: false,
                                      inactive: false,
                                      template: true,
                                      outOfScope: true,
                                      expectedNames: ["rejected", "template", "inactiveTemplate", "rejectedTemplate"]),
        OrganizationSwitchCombination(standard: true,
                                      inactive: true,
                                      template: true,
                                      outOfScope: true,
                                      expectedNames: ["active", "inactive", "possiblyInactive", "rejected",
                                                      "template", "inactiveTemplate", "rejectedTemplate"])
    ], [true, false]) // clubsAndMuseumsBothOn
    func organizationSwitches(switches: OrganizationSwitchCombination, clubsAndMuseumsBothOn: Bool) throws {
        try createClubPerStatus()
        try createTemplateClubs()
        // apply the five parameterized settings Toggles
        var settings: SettingsStruct = baselineSettings(showInactive: switches.inactive, // 1
                                                        clubsAndMuseumsBothOn: clubsAndMuseumsBothOn) // 2
        settings.showStandardOrganizations = switches.standard // 3
        settings.showTemplateOrganizations = switches.template // 4
        settings.showOutOfScopeOrganizations = switches.outOfScope // 5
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

    // With the standard, inactive, template and out-of-scope switches all off, both tabs show nothing, and
    // `couldShowOrganizationTraits` tells both to explain why (#900). Clubs and current members stay on.
    @Test("All four organization switches off: no organizations, no members", arguments: [true, false])
    func organizationTraitsOff(clubsAndMuseumsBothOn: Bool) {
        // the inactive, template and out-of-scope switches are off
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

    // The People tab follows only the template and out-of-scope switches (#900, #914): inactive clubs always stay.
    @Test("People tab: a photographer known only from an out-of-scope club follows that switch, inactive clubs stay",
          arguments: [
        (showingOutOfScope: false, expected: ["active", "inactive", "possiblyInactive"]),
        (showingOutOfScope: true, expected: ["active", "inactive", "possiblyInactive", "rejected"])
    ])
    func peopleTabFollowsOutOfScopeSwitch(showingOutOfScope: Bool, expected: [String]) throws {
        try createClubPerStatus()
        let photographers = try context.fetch(NSFetchRequest<Photographer>(entityName: "Photographer"))
        let shown = photographers.filter {
            $0.isShownOnPeopleTab(showingTemplates: false, showingOutOfScope: showingOutOfScope)
        }
        #expect(Set(shown.map { $0.familyName }) == Set(expected))
    }

    // A template club's members follow the template switch, whatever the club's status. "rejectedTemplate" stands in
    // for the Outlaws, a template that is also out of scope: shown while either switch is on, as on the other tabs.
    @Test("People tab: members of template and out-of-scope clubs follow both switches", arguments: [
        (showingTemplates: false, showingOutOfScope: false,
         expected: ["active", "inactive", "possiblyInactive"]),
        (showingTemplates: true, showingOutOfScope: false,
         expected: ["active", "inactive", "possiblyInactive", "template", "inactiveTemplate", "rejectedTemplate"]),
        (showingTemplates: false, showingOutOfScope: true,
         expected: ["active", "inactive", "possiblyInactive", "rejected", "rejectedTemplate"]),
        (showingTemplates: true, showingOutOfScope: true,
         expected: ["active", "inactive", "possiblyInactive", "rejected",
                    "template", "inactiveTemplate", "rejectedTemplate"])
    ])
    func peopleTabFollowsTemplateAndOutOfScopeSwitches(showingTemplates: Bool, showingOutOfScope: Bool,
                                                       expected: [String]) throws {
        try createClubPerStatus()
        try createTemplateClubs()

        let photographers = try context.fetch(NSFetchRequest<Photographer>(entityName: "Photographer"))
        let shown = photographers.filter {
            $0.isShownOnPeopleTab(showingTemplates: showingTemplates, showingOutOfScope: showingOutOfScope)
        }
        #expect(Set(shown.map { $0.familyName }) == Set(expected))
    }

    @Test("People tab: only the membership of the out-of-scope club follows the switch")
    func peopleTabLeavesOutOutOfScopeMembership() throws {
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

        #expect(photographer.isShownOnPeopleTab(showingTemplates: false, showingOutOfScope: false))
        let withoutOutOfScope = photographer.peopleTabMemberships(showingTemplates: false, showingOutOfScope: false)
        #expect(withoutOutOfScope.map { $0.organization.status } == [.active])
        let withOutOfScope = photographer.peopleTabMemberships(showingTemplates: false, showingOutOfScope: true)
        #expect(Set(withOutOfScope.map { $0.organization.status }) == [.active, .rejected])
    }

    @Test("People tab: a photographer without any membership is shown")
    func peopleTabShowsPhotographerWithoutMembership() throws {
        let photographer = Photographer.findCreateUpdate(
            context: context,
            personName: PersonName(givenName: "Jan", infixName: "", familyName: "none")
        )
        try context.save()
        #expect(photographer.isShownOnPeopleTab(showingTemplates: false, showingOutOfScope: false))
    }

}
