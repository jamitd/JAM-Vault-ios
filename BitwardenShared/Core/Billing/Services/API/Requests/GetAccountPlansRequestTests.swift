import Networking
import XCTest

@testable import BitwardenShared

class GetAccountPlansRequestTests: BitwardenTestCase {
    // MARK: Properties

    var subject: GetAccountPlansRequest!

    // MARK: Setup & Teardown

    override func setUp() {
        super.setUp()

        subject = GetAccountPlansRequest()
    }

    override func tearDown() {
        super.tearDown()

        subject = nil
    }

    // MARK: Tests

    /// `body` returns `nil`.
    func test_body() throws {
        XCTAssertNil(subject.body)
    }

    /// `method` returns the method of the request.
    func test_method() {
        XCTAssertEqual(subject.method, .get)
    }

    /// `path` returns the path of the request.
    func test_path() {
        XCTAssertEqual(subject.path, "/account/plans")
    }
}
