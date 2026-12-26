import BitwardenKit
import BitwardenKitMocks
import BitwardenResources
import BitwardenSdk
import XCTest

@testable import BitwardenShared

// MARK: - RegionHelperTests

class RegionHelperTests: BitwardenTestCase {
    // MARK: Properties

    var coordinator: MockCoordinator<AuthRoute, AuthEvent>!
    var environmentService: MockEnvironmentService!
    var regionDelegate: MockRegionDelegate!
    var subject: RegionHelper!

    // MARK: Setup & Teardown

    override func setUp() {
        super.setUp()
        coordinator = MockCoordinator<AuthRoute, AuthEvent>()
        environmentService = MockEnvironmentService.withDefaults()
        regionDelegate = MockRegionDelegate()

        subject = RegionHelper(
            coordinator: coordinator.asAnyCoordinator(),
            delegate: regionDelegate,
            environmentService: environmentService,
        )
        subject.delegate = regionDelegate
    }

    override func tearDown() {
        super.tearDown()
        coordinator = nil
        environmentService = nil
        regionDelegate = nil
        subject = nil
    }

    // MARK: Tests

    /// `loadRegion()` with pre auth region
    func test_loadRegion_eu() async throws {
        environmentService.getPreAuthURLsReturnValue = .defaultEU
        await subject.loadRegion()
        XCTAssertTrue(regionDelegate.setRegionCalled)
        XCTAssertEqual(regionDelegate.setRegionType, .europe)
        XCTAssertEqual(regionDelegate.setRegionUrls, RegionType.europe.defaultURLs)
    }

    /// `loadRegion()` with pre auth region
    func test_loadRegion_gov() async throws {
        environmentService.getPreAuthURLsReturnValue = .defaultGov
        await subject.loadRegion()
        XCTAssertTrue(regionDelegate.setRegionCalled)
        XCTAssertEqual(regionDelegate.setRegionType, .gov)
        XCTAssertEqual(regionDelegate.setRegionUrls, RegionType.gov.defaultURLs)
    }

    /// `loadRegion()` resolves a `bitwarden.pw` pre-auth environment (including subdomains) to
    /// `.internal` rather than treating it as self-hosted.
    func test_loadRegion_internal() async throws {
        let urls = EnvironmentURLData(base: URL(string: "https://qa-team.sh.bitwarden.pw"))
        environmentService.getPreAuthURLsReturnValue = urls
        await subject.loadRegion()
        XCTAssertTrue(regionDelegate.setRegionCalled)
        XCTAssertEqual(regionDelegate.setRegionType, .internal)
        XCTAssertEqual(regionDelegate.setRegionUrls, urls)
    }

    /// `loadRegion()` with pre auth region as nil default to us
    func test_loadRegion_nil() async throws {
        environmentService.getPreAuthURLsReturnValue = nil
        await subject.loadRegion()
        XCTAssertTrue(regionDelegate.setRegionCalled)
        XCTAssertEqual(regionDelegate.setRegionType, .unitedStates)
        XCTAssertEqual(regionDelegate.setRegionUrls, RegionType.unitedStates.defaultURLs)
    }

    /// `loadRegion()` with pre auth region
    func test_loadRegion_selfHosted() async throws {
        environmentService.getPreAuthURLsReturnValue = EnvironmentURLData(base: URL(string: "https://selfhosted.com"))
        await subject.loadRegion()
        XCTAssertTrue(regionDelegate.setRegionCalled)
        XCTAssertEqual(regionDelegate.setRegionType, .selfHosted)
        XCTAssertEqual(regionDelegate.setRegionUrls, EnvironmentURLData(base: URL(string: "https://selfhosted.com")))
    }

    /// `loadRegion()` with pre auth region
    func test_loadRegion_us() async throws {
        environmentService.getPreAuthURLsReturnValue = .defaultUS
        await subject.loadRegion()
        XCTAssertTrue(regionDelegate.setRegionCalled)
        XCTAssertEqual(regionDelegate.setRegionType, .unitedStates)
        XCTAssertEqual(regionDelegate.setRegionUrls, RegionType.unitedStates.defaultURLs)
    }

    /// `presentRegionSelectorAlert(title:currentRegion:)` offers exactly the user-selectable regions
    /// (JAM Vault and self-hosted) plus cancel — Bitwarden's own cloud regions must never appear in the
    /// picker.
    @MainActor
    func test_presentRegionSelectorAlert_excludesBitwardenRegions() async throws {
        await subject.presentRegionSelectorAlert(title: Localizations.creatingOn, currentRegion: .unitedStates)

        let alert = try XCTUnwrap(coordinator.alertShown.last)
        let actionTitles = alert.alertActions.map(\.title)
        XCTAssertEqual(
            actionTitles,
            ["vault.jamitd.co.uk", Localizations.selfHosted, Localizations.cancel],
        )
    }

    /// `presentRegionSelectorAlert(title:currentRegion:excludingRegions:)` omits excluded regions.
    @MainActor
    func test_presentRegionSelectorAlert_excludingRegions() async throws {
        await subject.presentRegionSelectorAlert(
            title: Localizations.creatingOn,
            currentRegion: .unitedStates,
            excludingRegions: [.selfHosted],
        )

        let alert = try XCTUnwrap(coordinator.alertShown.last)
        XCTAssertEqual(alert.alertActions.map(\.title), ["vault.jamitd.co.uk", Localizations.cancel])
    }

    /// `presentRegionSelectorAlert(title:currentRegion)` with current region as nil default to us
    @MainActor
    func test_presentRegionSelectorAlert_nil() async throws {
        await subject.presentRegionSelectorAlert(title: Localizations.loggingInOn, currentRegion: nil)

        let alert = try XCTUnwrap(coordinator.alertShown.last)
        XCTAssertEqual(alert.title, Localizations.loggingInOn)
        XCTAssertNil(alert.message)
        XCTAssertEqual(alert.alertActions.count, 3)

        XCTAssertEqual(alert.alertActions[1].title, Localizations.selfHosted)
        try await alert.tapAction(title: Localizations.selfHosted)
        XCTAssertEqual(coordinator.routes.last, .selfHosted(currentRegion: .unitedStates))
    }

    /// `presentRegionSelectorAlert(title:currentRegion)` shows alert and tap selfhosted.
    @MainActor
    func test_presentRegionSelectorAlert_selfHosted() async throws {
        await subject.presentRegionSelectorAlert(title: Localizations.creatingOn, currentRegion: .europe)

        let alert = try XCTUnwrap(coordinator.alertShown.last)
        XCTAssertEqual(alert.title, Localizations.creatingOn)
        XCTAssertNil(alert.message)
        XCTAssertEqual(alert.alertActions.count, 3)

        XCTAssertEqual(alert.alertActions[1].title, Localizations.selfHosted)
        try await alert.tapAction(title: Localizations.selfHosted)
        XCTAssertEqual(coordinator.routes.last, .selfHosted(currentRegion: .europe))
    }

    /// `presentRegionSelectorAlert(title:currentRegion)` shows alert and tap vault.jamitd.co.uk.
    @MainActor
    func test_presentRegionSelectorAlert_us() async throws {
        await subject.presentRegionSelectorAlert(title: Localizations.creatingOn, currentRegion: .unitedStates)

        let alert = try XCTUnwrap(coordinator.alertShown.last)
        XCTAssertEqual(alert.title, Localizations.creatingOn)
        XCTAssertNil(alert.message)
        XCTAssertEqual(alert.alertActions.count, 3)

        XCTAssertEqual(alert.alertActions[0].title, "vault.jamitd.co.uk")
        try await alert.tapAction(title: "vault.jamitd.co.uk")
        XCTAssertTrue(regionDelegate.setRegionCalled)
        XCTAssertEqual(regionDelegate.setRegionType, .unitedStates)
        XCTAssertEqual(regionDelegate.setRegionUrls, RegionType.unitedStates.defaultURLs)
    }
}

class MockRegionDelegate: RegionDelegate {
    var setRegionCalled = false
    var setRegionType: RegionType?
    var setRegionUrls: EnvironmentURLData?

    func setRegion(_ region: RegionType, _ urls: EnvironmentURLData) async {
        setRegionCalled = true
        setRegionType = region
        setRegionUrls = urls
    }
}
