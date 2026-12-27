// swiftlint:disable:this file_name
import BitwardenKitMocks
import Foundation
import TestHelpers
import Testing

@testable import BitwardenShared
@testable import BitwardenSharedMocks

/// Tests for the `BillingService` methods that tell the user a plan has ended or is view-only.
@MainActor
struct BillingServicePlanNoticeTests {
    // MARK: Properties

    let billingAPIService: MockBillingAPIService
    let stateService: MockStateService
    let subject: DefaultBillingService

    // MARK: Initialization

    init() {
        billingAPIService = MockBillingAPIService()
        billingAPIService.getAccountPlansReturnValue = AccountPlansResponseModel(
            data: [
                AccountPlanResponseModel(
                    isOwner: true,
                    organizationId: nil,
                    state: .viewOnly,
                    validUntil: nil,
                ),
            ],
        )
        stateService = MockStateService()
        stateService.activeAccount = .fixture()
        subject = DefaultBillingService(
            billingAPIService: billingAPIService,
            billingStateService: MockBillingStateService(),
            configService: MockConfigService(),
            environmentService: MockEnvironmentService.withDefaults(),
            errorReporter: MockErrorReporter(),
            premiumStatusService: MockPremiumStatusService.withDefaults(),
            stateService: stateService,
            syncService: MockSyncService(),
            timeProvider: MockTimeProvider(.currentTime),
        )
    }

    // MARK: Tests

    /// `dismissPlanNotice(_:)` hides that notice for the active account only.
    @Test
    func dismissPlanNotice() async {
        await subject.dismissPlanNotice(.viewOnly)
        #expect(await subject.getPlanNotice(organizations: []) == nil)

        stateService.activeAccount = .fixture(profile: .fixture(userId: "2"))
        #expect(await subject.getPlanNotice(organizations: []) == .viewOnly)
    }

    /// `dismissPlanNotice(_:)` doesn't hide a different notice.
    @Test
    func dismissPlanNotice_differentNotice() async {
        await subject.dismissPlanNotice(.organizationsViewOnly(organizationNames: ["Example Ltd"]))
        #expect(await subject.getPlanNotice(organizations: []) == .viewOnly)
    }

    /// `getPlanNotice(organizations:)` returns the notice for the user's plans.
    @Test
    func getPlanNotice() async {
        #expect(await subject.getPlanNotice(organizations: []) == .viewOnly)
    }

    /// `getPlanNotice(organizations:)` returns `nil` when the plans can't be read.
    @Test
    func getPlanNotice_error() async {
        billingAPIService.getAccountPlansThrowableError = URLError(.notConnectedToInternet)
        #expect(await subject.getPlanNotice(organizations: []) == nil)
    }
}
