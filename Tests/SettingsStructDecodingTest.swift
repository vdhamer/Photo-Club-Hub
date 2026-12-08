//
//  SettingsStructDecodingTest.swift
//  Photo Club HubTests
//
//  Created by Claude Code (guided by Peter van den Hamer) on 23/11/2026.
//

import Testing
import Foundation // for JSONEncoder, JSONDecoder, JSONSerialization
@testable import Photo_Club_Hub

// The settings are stored as one JSON blob in UserDefaults.
// Each field is decoded on its own, so that a blob written by an older version (without a newly added key)
// or holding a value this version can't read keeps all its other settings (#892).
@Suite("Stored settings survive a missing or unreadable field")
struct SettingsStructDecodingTests {

    /// The JSON of `settings` as a dictionary, so a test can remove or replace a key.
    private func jsonObject(_ settings: SettingsStruct) throws -> [String: Any] {
        let data = try JSONEncoder().encode(settings)
        return try #require(try JSONSerialization.jsonObject(with: data) as? [String: Any])
    }

    private func decode(_ object: [String: Any]) throws -> SettingsStruct {
        let data = try JSONSerialization.data(withJSONObject: object)
        return try JSONDecoder().decode(SettingsStruct.self, from: data)
    }

    /// Settings that differ from `SettingsStruct.defaultValue` in every field except the four organization switches,
    /// which a blob from an older version lacks and which therefore keep their defaults here (see there),
    /// so that a field silently falling back to its default makes a test fail.
    /// The memberwise initializer doesn't run `didSet`, so the toggle couplings don't interfere
    /// (and no open/close sound plays).
    private static let nonDefault = SettingsStruct(
        showCurrentMembers: false,
        showOfficers: false,
        showAspiringMembers: false,
        showHonoraryMembers: false,
        showFormerMembers: true,
        showDeceasedMembers: true,
        showExternalCoaches: true,

        preferenceForFeaturedImage: false,

        showClubs: false,
        showMuseums: false,
        showStandardOrganizations: true, // default: missing from 3.0.4 and 3.0.5 blobs, so a decoded one reads true
        showInactiveOrganizations: false, // default: missing from a 3.0.4 blob, so a decoded one reads false
        showTemplateOrganizations: false, // default: missing from 3.0.4 and 3.0.5 blobs, so a decoded one reads false
        showOutOfScopeOrganizations: false, // default: missing from 3.0.4 and 3.0.5 blobs, so decoded reads false
        highlightFotobondNL: true,
        highlightNonFotobondNL: true,
        highlightColor: .blue
    )

    // Guards `nonDefault` against drift: a field added later must differ from its default there too, or the other
    // tests can't see it fall back. Compares the encoded keys, so a new field is checked without being listed here.
    // Encoding is used rather than decoding, because decoding is what the other tests check.
    @Test("nonDefault differs from the defaults in every field but the four organization switches")
    func nonDefaultDiffersEverywhere() throws {
        let nonDefault = try jsonObject(Self.nonDefault)
        let defaults = try jsonObject(SettingsStruct.defaultValue)
        // NSNumber and NSString compare by value
        let keysAtDefault = Set(defaults.keys.filter { (nonDefault[$0] as? NSObject) == (defaults[$0] as? NSObject) })
        #expect(keysAtDefault == ["showStandardOrganizations", "showInactiveOrganizations", // see nonDefault
                                  "showTemplateOrganizations", "showOutOfScopeOrganizations"])
    }

    @Test("Encoding and decoding gives back the same settings")
    func roundTrip() throws {
        var settings: SettingsStruct = Self.nonDefault
        settings.showStandardOrganizations = false
        settings.showInactiveOrganizations = true
        settings.showTemplateOrganizations = true
        settings.showOutOfScopeOrganizations = true
        let decoded = try JSONDecoder().decode(SettingsStruct.self, from: JSONEncoder().encode(settings))
        #expect(decoded == settings)
    }

    @Test("A blob without the four organization switches, as 3.0.4 stored it, keeps its other values")
    func blobFromVersion304() throws {
        var object = try jsonObject(Self.nonDefault)
        object.removeValue(forKey: "showStandardOrganizations")
        object.removeValue(forKey: "showInactiveOrganizations")
        object.removeValue(forKey: "showTemplateOrganizations")
        object.removeValue(forKey: "showOutOfScopeOrganizations")
        let decoded = try decode(object)
        #expect(decoded == Self.nonDefault)
        #expect(decoded.showStandardOrganizations == true)
        #expect(decoded.showInactiveOrganizations == false)
        #expect(decoded.showTemplateOrganizations == false)
        #expect(decoded.showOutOfScopeOrganizations == false)
    }

    // The standard, template and out-of-scope switches all arrive in 3.0.6 (#900, #914), so 3.0.5 lacks all three.
    @Test("A blob without the standard, template and out-of-scope switches, as 3.0.5 stored it, keeps its other values")
    func blobFromVersion305() throws {
        var settings = Self.nonDefault
        settings.showInactiveOrganizations = true // stored by 3.0.5, so it must survive
        var object = try jsonObject(settings)
        object.removeValue(forKey: "showStandardOrganizations")
        object.removeValue(forKey: "showTemplateOrganizations")
        object.removeValue(forKey: "showOutOfScopeOrganizations")
        let decoded = try decode(object)
        #expect(decoded == settings)
        #expect(decoded.showStandardOrganizations == true)
        #expect(decoded.showTemplateOrganizations == false)
        #expect(decoded.showOutOfScopeOrganizations == false)
    }

    @Test("An unknown highlightColor falls back to the default color, and only that field does")
    func unknownHighlightColor() throws {
        var object = try jsonObject(Self.nonDefault)
        object["highlightColor"] = "noSuchColor"
        let decoded = try decode(object)

        var expected = Self.nonDefault
        expected.highlightColor = SettingsStruct.defaultValue.highlightColor
        #expect(decoded == expected)
    }

    @Test("A field of the wrong type falls back to its default, and only that field does")
    func wrongType() throws {
        var object = try jsonObject(Self.nonDefault)
        object["showClubs"] = "yes"
        let decoded = try decode(object)

        var expected = Self.nonDefault
        expected.showClubs = SettingsStruct.defaultValue.showClubs
        #expect(decoded == expected)
    }

    @Test("An empty blob gives the default settings")
    func emptyBlob() throws {
        #expect(try decode([:]) == SettingsStruct.defaultValue)
    }

}
