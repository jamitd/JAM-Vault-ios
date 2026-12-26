import BitwardenSdk
import XCTest

@testable import AuthenticatorShared

final class IconImageHelperTests: BitwardenTestCase {
    // MARK: Parameters

    let defaultURL = URL(string: "https://vault.jamitd.co.uk/icons")!

    // MARK: Tests

    func test_getIconImage_emptyURIs() {
        let loginView = BitwardenSdk.LoginView.fixture(
            uris: [],
        )
        let result = IconImageHelper.getIconImage(for: loginView, from: defaultURL)
        XCTAssertNil(result)
    }

    func test_getIconImage_nilURIs() {
        let loginView = BitwardenSdk.LoginView.fixture()
        let result = IconImageHelper.getIconImage(for: loginView, from: defaultURL)
        XCTAssertNil(result)
    }

    func test_getIconImage_nilURL() {
        let loginView = BitwardenSdk.LoginView.fixture(
            uris: [
                .fixture(uri: "jamitd.co.uk", match: nil),
            ],
        )
        let result = IconImageHelper.getIconImage(for: loginView, from: defaultURL)
        XCTAssertNotNil(result)
        XCTAssertEqual(result?.absoluteString, "https://vault.jamitd.co.uk/icons/jamitd.co.uk/icon.png")
    }

    func test_getIconImage_multiURI() {
        let loginView = BitwardenSdk.LoginView.fixture(
            uris: [
                .fixture(uri: nil, match: nil),
                .fixture(uri: "://peanuts", match: nil),
                .fixture(uri: "://peanuts.yum", match: nil),
                .fixture(uri: "jamitd.co.uk", match: nil),
            ],
        )
        let result = IconImageHelper.getIconImage(for: loginView, from: defaultURL)
        XCTAssertNotNil(result)
        XCTAssertEqual(result?.absoluteString, "https://vault.jamitd.co.uk/icons/jamitd.co.uk/icon.png")
    }
}
