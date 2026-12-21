//
//  FilteredMapsView+Geocoding.swift
//  Photo Club Hub
//
//  Created by Peter van den Hamer on 30/12/2021.
//

import CoreLocation // for CLGeocoder, CLLocation, CLLocationCoordinate2D
import Photo_Club_Hub_Data // for Organization, Language

extension FilteredMapsView { // reverse GeoCoding

    /// True when this organization has no localized address in `language`, or when it has moved since
    /// the stored one was derived.
    ///
    /// A row is per (organization × language), so unlike the deprecated single-slot columns this cannot
    /// serve a name in the wrong language: a device switched to another supported language simply finds
    /// no row and geocodes afresh. `prevCoordinates` covers the other staleness — a club whose
    /// coordinates changed in the JSON — which the columns could not express at all (#827).
    static func needsGeocoding(_ organization: Organization, for language: Language) -> Bool {
        guard let address = organization.localizedAddress(for: language) else { return true }
        return address.prevCoordinates != organization.coordinates
    }

    /// Reverse-geocodes in `isoCode` rather than in whatever the device implies, so the stored name is a
    /// decision rather than an accident. Mirrors `OrganizationGeocoder`, which sets `preferredLocale` per
    /// language as it loops over the languages the site publishes in (#827).
    func reverseGeocode(coordinates: CLLocationCoordinate2D,
                        isoCode: String) async throws -> (city: String?, country: String?) {
        let geocoder = CLGeocoder()
        let location = CLLocation(latitude: coordinates.latitude,
                                  longitude: coordinates.longitude)

        guard let placemark = try await geocoder.reverseGeocodeLocation(
            location, preferredLocale: Locale(identifier: isoCode)).first else {
            throw CLError(.geocodeFoundNoResult)
        }

        let town: String? = placemark.locality
        let country: String? = placemark.country
        return (town, country)
    }

}
