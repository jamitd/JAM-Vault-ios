// swiftlint:disable:this file_name
import BitwardenKitMocks
import BitwardenResources
import ViewInspectorTestHelpers
import XCTest

@testable import BitwardenKit

// MARK: - LegalNoticesViewTests

class LegalNoticesViewTests: BitwardenTestCase {
    // MARK: Tests

    /// The view shows Bitwarden's and JAM's copyright notices.
    @MainActor
    func test_copyrightNotices() throws {
        let subject = LegalNoticesView(
            timeProvider: MockTimeProvider(.mockTime(Date(year: 2027, month: 1, day: 15))),
        )
        XCTAssertNoThrow(
            try subject.inspect().find(
                text: "© 2015-2027 Bitwarden Inc.\nModifications © 2027 JAM IT & Design Ltd",
            ),
        )
    }

    /// The view shows the no-warranty statement, the license and the source code links.
    @MainActor
    func test_warrantyLicenseAndSourceCode() throws {
        let view = try LegalNoticesView().inspect()
        XCTAssertNoThrow(try view.find(text: Localizations.legalNoticesNoWarrantyDescriptionLong))
        XCTAssertNoThrow(try view.find(button: Localizations.readTheGNUGeneralPublicLicense))
        XCTAssertNoThrow(try view.find(button: Localizations.sourceCodeForThisApp))
        XCTAssertNoThrow(try view.find(button: Localizations.sourceCodeForTheServer))
    }

    /// The license text that ships with the app is complete.
    func test_licenseText() {
        XCTAssertTrue(GPLLicenseText.version3.hasPrefix("GNU GENERAL PUBLIC LICENSE\nVersion 3, 29 June 2007"))
        XCTAssertTrue(GPLLicenseText.version3.contains("END OF TERMS AND CONDITIONS"))
    }
}
