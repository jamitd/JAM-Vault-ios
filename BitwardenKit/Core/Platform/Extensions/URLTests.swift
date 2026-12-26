import XCTest

@testable import BitwardenKit

class URLTests: BitwardenTestCase {
    // MARK: Tests

    /// `hasHTTPScheme` returns `true` when the URL has an `http` or `https` scheme in any case,
    /// `false` otherwise.
    func test_hasHTTPScheme_isTrue() {
        XCTAssertTrue(URL(string: "https://example.com")?.hasHTTPScheme == true)
        XCTAssertTrue(URL(string: "http://example.com")?.hasHTTPScheme == true)
        XCTAssertTrue(URL(string: "HTTPS://example.com")?.hasHTTPScheme == true)
        XCTAssertTrue(URL(string: "Http://example.com")?.hasHTTPScheme == true)
    }

    func test_hasHTTPScheme_isFalse() {
        XCTAssertFalse(URL(string: "example.com")?.hasHTTPScheme == true)
        XCTAssertFalse(URL(string: "iosapp://com.example.app")?.hasHTTPScheme == true)
        XCTAssertFalse(URL(string: "ssh://server.example.com")?.hasHTTPScheme == true)
        XCTAssertFalse(URL(string: "httpx://example.com")?.hasHTTPScheme == true)
    }

    /// `isIPAddress` returns `true` when the URL is an IP Address, `false` otherwise.
    func test_isIPAddress() {
        XCTAssertFalse(URL(string: "https://localhost")?.isIPAddress == true)
        XCTAssertFalse(URL(string: "https://localhost/test")?.isIPAddress == true)
        XCTAssertTrue(URL(string: "https://1.1.1.1")?.isIPAddress == true)
        XCTAssertTrue(URL(string: "http://192.168.0.1")?.isIPAddress == true)
        XCTAssertTrue(URL(string: "http://192.168.0.1:8080")?.isIPAddress == true)

        XCTAssertFalse(URL(string: "https://example.com")?.isIPAddress == true)
        XCTAssertFalse(URL(string: "https://example.co.uk")?.isIPAddress == true)
    }

    /// `sanitized` prepends a https scheme if the URL is missing a scheme.
    func test_sanitized_missingScheme() {
        XCTAssertEqual(
            URL(string: "jamitd.co.uk")?.sanitized,
            URL(string: "https://jamitd.co.uk"),
        )
        XCTAssertEqual(
            URL(string: "example.com")?.sanitized,
            URL(string: "https://example.com"),
        )
        XCTAssertEqual(
            URL(string: "vault.jamitd.co.uk/#/vault")?.sanitized,
            URL(string: "https://vault.jamitd.co.uk/#/vault"),
        )
        XCTAssertEqual(
            URL(string: "google.com/search?q=bitwarden")?.sanitized,
            URL(string: "https://google.com/search?q=bitwarden"),
        )
    }

    /// `sanitized` preserves a non-web scheme, such as an app URI.
    func test_sanitized_nonWebScheme() {
        XCTAssertEqual(
            URL(string: "iosapp://com.example.app")?.sanitized,
            URL(string: "iosapp://com.example.app"),
        )
        XCTAssertEqual(
            URL(string: "ssh://server.example.com/")?.sanitized,
            URL(string: "ssh://server.example.com"),
        )
    }

    /// `sanitized` removes a trailing slash from the URL.
    func test_sanitized_trailingSlash() {
        XCTAssertEqual(
            URL(string: "https://jamitd.co.uk/")?.sanitized,
            URL(string: "https://jamitd.co.uk"),
        )
        XCTAssertEqual(
            URL(string: "example.com/")?.sanitized,
            URL(string: "https://example.com"),
        )
    }

    /// `sanitized` returns the URL unchanged if it's valid and contains a scheme.
    func test_sanitized_validURL() {
        XCTAssertEqual(
            URL(string: "https://jamitd.co.uk")?.sanitized,
            URL(string: "https://jamitd.co.uk"),
        )
        XCTAssertEqual(
            URL(string: "http://jamitd.co.uk")?.sanitized,
            URL(string: "http://jamitd.co.uk"),
        )
        XCTAssertEqual(
            URL(string: "https://vault.jamitd.co.uk/#/vault")?.sanitized,
            URL(string: "https://vault.jamitd.co.uk/#/vault"),
        )
        XCTAssertEqual(
            URL(string: "https://google.com/search?q=bitwarden")?.sanitized,
            URL(string: "https://google.com/search?q=bitwarden"),
        )
    }

    /// `withoutScheme` returns a string of the URL with the scheme removed.
    func test_withoutScheme() {
        XCTAssertEqual(URL(string: "https://jamitd.co.uk")?.withoutScheme, "jamitd.co.uk")
        XCTAssertEqual(URL(string: "https://jamitd.co.uk/vault")?.withoutScheme, "jamitd.co.uk/vault")
        XCTAssertEqual(
            URL(string: "https://jamitd.co.uk/vault?q=https://jamitd.co.uk")?.withoutScheme,
            "jamitd.co.uk/vault?q=https://jamitd.co.uk",
        )
        XCTAssertEqual(URL(string: "https://vault.jamitd.co.uk/#/send/39ngaol3")?.withoutScheme, "vault.jamitd.co.uk/#/send/39ngaol3")
        XCTAssertEqual(
            URL(string: "vault.jamitd.co.uk/#/send/39ngaol3")?.withoutScheme,
            "vault.jamitd.co.uk/#/send/39ngaol3",
        )
    }
}
