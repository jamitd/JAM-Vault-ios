import BitwardenKit
import XCTest

import BitwardenResources
@testable import BitwardenShared

class RegionTypeTests: BitwardenTestCase {
    // MARK: Tests

    /// `authCallbackHost` returns the apex host for Bitwarden's cloud regions and `nil` for the JAM Vault
    /// and self-hosted regions.
    func test_authCallbackHost() {
        XCTAssertEqual(RegionType.europe.authCallbackHost, "bitwarden.eu")
        XCTAssertEqual(RegionType.gov.authCallbackHost, "bitwarden-gov.com")
        XCTAssertEqual(RegionType.internal.authCallbackHost, "bitwarden.pw")
        XCTAssertNil(RegionType.selfHosted.authCallbackHost)
        XCTAssertNil(RegionType.unitedStates.authCallbackHost)
    }

    /// `getter:localizedName` returns the correct values.
    func test_localizedName() {
        XCTAssertEqual(RegionType.europe.localizedName, Localizations.eu)
        XCTAssertEqual(RegionType.gov.localizedName, Localizations.gov)
        XCTAssertEqual(RegionType.internal.localizedName, "Internal")
        XCTAssertEqual(RegionType.selfHosted.localizedName, Localizations.selfHosted)
        XCTAssertEqual(RegionType.unitedStates.localizedName, Localizations.us)
    }

    /// `getter:baseURLDescription` returns the correct values.
    func test_baseURLDescription() {
        XCTAssertEqual(RegionType.europe.baseURLDescription, "bitwarden.eu")
        XCTAssertEqual(RegionType.gov.baseURLDescription, "bitwarden-gov.com")
        XCTAssertEqual(RegionType.internal.baseURLDescription, Localizations.selfHosted)
        XCTAssertEqual(RegionType.selfHosted.baseURLDescription, Localizations.selfHosted)
        XCTAssertEqual(RegionType.unitedStates.baseURLDescription, "vault.jamitd.co.uk")
    }

    /// `getter:defaultURLs` returns the correct values.
    func test_defaultURLs() {
        XCTAssertEqual(RegionType.europe.defaultURLs?.api?.absoluteString, "https://api.bitwarden.eu")
        XCTAssertEqual(RegionType.gov.defaultURLs?.api?.absoluteString, "https://api.bitwarden-gov.com")
        XCTAssertNil(RegionType.internal.defaultURLs)
        XCTAssertNil(RegionType.selfHosted.defaultURLs)
        XCTAssertEqual(RegionType.unitedStates.defaultURLs?.api?.absoluteString, "https://vault.jamitd.co.uk/api")
    }

    /// `getter:isUserSelectable` is true for the JAM Vault and self-hosted regions only.
    func test_isUserSelectable() {
        XCTAssertFalse(RegionType.europe.isUserSelectable)
        XCTAssertFalse(RegionType.gov.isUserSelectable)
        XCTAssertFalse(RegionType.internal.isUserSelectable)
        XCTAssertTrue(RegionType.selfHosted.isUserSelectable)
        XCTAssertTrue(RegionType.unitedStates.isUserSelectable)
    }

    /// `userSelectableCases` returns the user-facing regions in display order.
    func test_userSelectableCases() {
        XCTAssertEqual(RegionType.userSelectableCases, [.unitedStates, .selfHosted])
    }
}
