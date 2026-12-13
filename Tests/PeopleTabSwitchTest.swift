//
//  PeopleTabSwitchTest.swift
//  Photo Club HubTests
//
//  Created by Claude Code (guided by Peter van den Hamer) on 11/12/2026.
//

import Testing              // for macros like @Test
import CoreData             // for NSFetchRequest
import Photo_Club_Hub_Data  // for Photographer, Organization, Expertise, etc.
@testable import Photo_Club_Hub

// The People tab follows the standard, template and out-of-scope switches, not the inactive one (#915), and so do
// its footnote counts (#912). Part of the suite in OrganizationStatusPredicateTest.swift, whose test data it uses.
extension OrganizationStatusPredicateTests {

    // The People tab follows the standard, template and out-of-scope switches, but never the inactive one (#915):
    // a stopped club that is neither template nor out of scope counts as standard there.
    @Test("People tab: stopped clubs follow the standard switch, out-of-scope clubs their own", arguments: [
        (showingStandard: true, showingOutOfScope: false, expected: ["active", "inactive", "possiblyInactive"]),
        (showingStandard: true, showingOutOfScope: true,
         expected: ["active", "inactive", "possiblyInactive", "rejected"]),
        (showingStandard: false, showingOutOfScope: false, expected: []),
        (showingStandard: false, showingOutOfScope: true, expected: ["rejected"])
    ])
    func peopleTabFollowsStandardAndOutOfScopeSwitches(showingStandard: Bool, showingOutOfScope: Bool,
                                                       expected: [String]) throws {
        try createClubPerStatus()
        let photographers = try context.fetch(NSFetchRequest<Photographer>(entityName: "Photographer"))
        let shown = photographers.filter {
            $0.isShownOnPeopleTab(showingStandard: showingStandard,
                                  showingTemplates: false,
                                  showingOutOfScope: showingOutOfScope)
        }
        #expect(Set(shown.map { $0.familyName }) == Set(expected))
    }

    // A template club's members follow the template switch, whatever the club's status: "inactiveTemplate" is hidden
    // while it is off, even with the standard switch on. "rejectedTemplate" stands in for the Outlaws, a template that
    // is also out of scope: shown while either switch is on, as on the other tabs.
    @Test("People tab: members of template and out-of-scope clubs follow both switches", arguments: [
        (showingStandard: true, showingTemplates: false, showingOutOfScope: false,
         expected: ["active", "inactive", "possiblyInactive"]),
        (showingStandard: true, showingTemplates: true, showingOutOfScope: false,
         expected: ["active", "inactive", "possiblyInactive", "template", "inactiveTemplate", "rejectedTemplate"]),
        (showingStandard: true, showingTemplates: false, showingOutOfScope: true,
         expected: ["active", "inactive", "possiblyInactive", "rejected", "rejectedTemplate"]),
        (showingStandard: true, showingTemplates: true, showingOutOfScope: true,
         expected: ["active", "inactive", "possiblyInactive", "rejected",
                    "template", "inactiveTemplate", "rejectedTemplate"]),
        (showingStandard: false, showingTemplates: true, showingOutOfScope: false,
         expected: ["template", "inactiveTemplate", "rejectedTemplate"])
    ])
    func peopleTabFollowsTemplateAndOutOfScopeSwitches(showingStandard: Bool, showingTemplates: Bool,
                                                       showingOutOfScope: Bool, expected: [String]) throws {
        try createClubPerStatus()
        try createTemplateClubs()

        let photographers = try context.fetch(NSFetchRequest<Photographer>(entityName: "Photographer"))
        let shown = photographers.filter {
            $0.isShownOnPeopleTab(showingStandard: showingStandard,
                                  showingTemplates: showingTemplates,
                                  showingOutOfScope: showingOutOfScope)
        }
        #expect(Set(shown.map { $0.familyName }) == Set(expected))
    }

    // The inactive switch has no say on the People tab: with it off, members of stopped clubs still show,
    // as long as the standard switch is on. `couldShowPeople` ignores it too.
    @Test("People tab: the inactive switch doesn't apply", arguments: [true, false])
    func peopleTabIgnoresInactiveSwitch(showInactive: Bool) throws {
        try createClubPerStatus()
        let settings = baselineSettings(showInactive: showInactive, clubsAndMuseumsBothOn: false)

        let photographers = try context.fetch(NSFetchRequest<Photographer>(entityName: "Photographer"))
        let shown = photographers.filter {
            $0.isShownOnPeopleTab(showingStandard: settings.showStandardOrganizations,
                                  showingTemplates: settings.showTemplateOrganizations,
                                  showingOutOfScope: settings.showOutOfScopeOrganizations)
        }
        #expect(Set(shown.map { $0.familyName }) == ["active", "inactive", "possiblyInactive"])
        #expect(settings.couldShowPeople)
    }

    // With the standard, template and out-of-scope switches all off, the People tab explains its empty list (#915),
    // whatever the inactive switch says.
    @Test("People tab: couldShowPeople is false only with standard, template and out-of-scope all off",
          arguments: [true, false])
    func couldShowPeople(showInactive: Bool) {
        var settings = baselineSettings(showInactive: showInactive, clubsAndMuseumsBothOn: false)
        settings.showStandardOrganizations = false
        #expect(settings.couldShowPeople == false)
        settings.showOutOfScopeOrganizations = true
        #expect(settings.couldShowPeople)
        settings.showOutOfScopeOrganizations = false
        settings.showTemplateOrganizations = true
        #expect(settings.couldShowPeople)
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

        #expect(photographer.isShownOnPeopleTab(showingStandard: true, showingTemplates: false,
                                                showingOutOfScope: false))
        let withoutOutOfScope = photographer.peopleTabMemberships(showingStandard: true, showingTemplates: false,
                                                                  showingOutOfScope: false)
        #expect(withoutOutOfScope.map { $0.organization.status } == [.active])
        let withOutOfScope = photographer.peopleTabMemberships(showingStandard: true, showingTemplates: false,
                                                               showingOutOfScope: true)
        #expect(Set(withOutOfScope.map { $0.organization.status }) == [.active, .rejected])
    }

    // A photographer without any membership is a real person, neither template nor out of scope (#915).
    @Test("People tab: a photographer without any membership follows the standard switch", arguments: [true, false])
    func peopleTabPhotographerWithoutMembership(showingStandard: Bool) throws {
        let photographer = Photographer.findCreateUpdate(
            context: context,
            personName: PersonName(givenName: "Jan", infixName: "", familyName: "none")
        )
        try context.save()
        #expect(photographer.isShownOnPeopleTab(showingStandard: showingStandard, showingTemplates: true,
                                                showingOutOfScope: true) == showingStandard)
    }

    // The footnote's per-expertise counts are the photographers that `isShownOnPeopleTab` lets through (#912),
    // so they follow the same three switches. "none" has no membership, so it follows the standard switch.
    @Test("People tab: footnote expertise counts follow the switches", arguments: [
        (showingStandard: true, showingTemplates: false, expected: 3), // active, inactive, none
        (showingStandard: true, showingTemplates: true, expected: 4), // + template
        (showingStandard: false, showingTemplates: true, expected: 1), // template only
        (showingStandard: false, showingTemplates: false, expected: 0)
    ])
    func peopleTabExpertiseCounts(showingStandard: Bool, showingTemplates: Bool, expected: Int) throws {
        try createClubPerStatus()
        try createTemplateClubs()
        _ = Photographer.findCreateUpdate(context: context,
                                          personName: PersonName(givenName: "Jan", infixName: "", familyName: "none"))
        let expertise = Expertise(context: context)
        expertise.id_ = "Landscape"
        let photographers = try context.fetch(NSFetchRequest<Photographer>(entityName: "Photographer"))
        for photographer in photographers
        where ["active", "inactive", "rejected", "template", "none"].contains(photographer.familyName) {
            let photographerExpertise = PhotographerExpertise(context: context)
            photographerExpertise.expertise_ = expertise
            photographerExpertise.photographer_ = photographer
        }
        try context.save()

        let counts = Photographer.peopleTabExpertiseCounts(photographers,
                                                           showingStandard: showingStandard,
                                                           showingTemplates: showingTemplates,
                                                           showingOutOfScope: false)
        #expect(counts["Landscape", default: 0] == expected)
    }

    // The footnote lists only tags that a shown photographer has, so its totals follow the switches (#912).
    // The overflow marker never appears, whatever its count.
    @Test("People tab: footnote lists only expertises of shown photographers")
    func peopleTabFootnoteExpertises() throws {
        let ids = ["Landscape", "Portrait", "Too many expertises"]
        let expertises = ids.map { id in
            let expertise = Expertise(context: context)
            expertise.id_ = id
            return expertise
        }
        let counts = ["Landscape": 2, "Portrait": 0, "Too many expertises": 1]

        let listed = Photographer.peopleTabFootnoteExpertises(expertises, counts: counts)
        #expect(listed.map { $0.id } == ["Landscape"])
        #expect(Photographer.peopleTabFootnoteExpertises(expertises, counts: [:]).isEmpty)
    }

}
