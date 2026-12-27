import Foundation
import Testing

@testable import BitwardenShared
@testable import BitwardenSharedMocks

struct PlanNoticeTests {
    // MARK: Properties

    /// The start of the day after a plan's last day.
    let validUntil = Date(year: 2027, month: 3, day: 11)

    // MARK: Tests

    /// `init(plans:organizations:)` returns `nil` when there are no plans or all of them are active.
    @Test
    func init_active() {
        #expect(PlanNotice(plans: [], organizations: [.fixture()]) == nil)
        #expect(
            PlanNotice(
                plans: [plan(), plan(organizationId: "organization-1")],
                organizations: [.fixture()],
            ) == nil,
        )
    }

    /// `init(plans:organizations:)` returns the grace notice with the plan's last day and the last
    /// day to renew it when the user owns the plan.
    @Test
    func init_grace() throws {
        let notice = PlanNotice(plans: [plan(state: .grace, validUntil: validUntil)], organizations: [])

        guard case let .grace(endedOn, lastDay) = try #require(notice) else {
            Issue.record("Expected a grace notice, got \(String(describing: notice))")
            return
        }
        #expect(endedOn.iso8601DateOnlyString == "2027-03-10")
        #expect(lastDay.iso8601DateOnlyString == "2027-03-24")
    }

    /// `init(plans:organizations:)` returns `nil` for a plan in its grace period when someone else
    /// owns it, another plan is active, or an organization has no plan record.
    @Test
    func init_grace_notShown() {
        let grace = plan(state: .grace, validUntil: validUntil)
        #expect(
            PlanNotice(
                plans: [plan(isOwner: false, state: .grace, validUntil: validUntil)],
                organizations: [],
            ) == nil,
        )
        #expect(PlanNotice(plans: [grace, plan()], organizations: []) == nil)
        #expect(PlanNotice(plans: [grace], organizations: [.fixture()]) == nil)
    }

    /// `init(plans:organizations:)` names only the enabled organizations that are view-only.
    @Test
    func init_organizationsViewOnly() {
        let notice = PlanNotice(
            plans: [
                plan(),
                plan(organizationId: "1", state: .viewOnly),
                plan(organizationId: "2"),
                plan(organizationId: "3", state: .viewOnly),
            ],
            organizations: [
                .fixture(id: "1", name: "Example Ltd"),
                .fixture(id: "2", name: "Active Ltd"),
                .fixture(enabled: false, id: "3", name: "Disabled Ltd"),
            ],
        )
        #expect(notice == .organizationsViewOnly(organizationNames: ["Example Ltd"]))
    }

    /// `init(plans:organizations:)` returns the view-only notice when every plan is view-only.
    @Test
    func init_viewOnly() {
        let notice = PlanNotice(
            plans: [plan(state: .viewOnly), plan(organizationId: "1", state: .viewOnly)],
            organizations: [.fixture(id: "1", name: "Example Ltd")],
        )
        #expect(notice == .viewOnly)
    }

    /// `init(plans:organizations:)` doesn't say the whole vault is view-only when the user belongs
    /// to an organization without a plan record.
    @Test
    func init_viewOnly_organizationWithoutPlan() {
        let notice = PlanNotice(
            plans: [plan(organizationId: "1", state: .viewOnly)],
            organizations: [
                .fixture(id: "1", name: "Example Ltd"),
                .fixture(id: "2", name: "Unlisted Ltd"),
            ],
        )
        #expect(notice == .organizationsViewOnly(organizationNames: ["Example Ltd"]))
    }

    // MARK: Private

    /// Creates a plan.
    private func plan(
        isOwner: Bool = true,
        organizationId: String? = nil,
        state: AccountPlanState = .active,
        validUntil: Date? = nil,
    ) -> AccountPlanResponseModel {
        AccountPlanResponseModel(
            isOwner: isOwner,
            organizationId: organizationId,
            state: state,
            validUntil: validUntil,
        )
    }
}
