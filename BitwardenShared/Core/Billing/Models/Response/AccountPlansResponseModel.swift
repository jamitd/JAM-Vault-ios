import Foundation
import Networking

// MARK: - AccountPlansResponseModel

/// API response model for the plans that cover the user's account.
///
struct AccountPlansResponseModel: JSONResponse, Equatable {
    // MARK: Properties

    /// The user's own plan and the plans of the organizations they belong to.
    let data: [AccountPlanResponseModel]
}

// MARK: - AccountPlanResponseModel

/// API response model for a single plan that covers the user's account.
///
struct AccountPlanResponseModel: Codable, Equatable {
    // MARK: Properties

    /// Whether the user owns the plan, and so can renew it.
    let isOwner: Bool

    /// The organization the plan belongs to, or `nil` for the user's own plan.
    let organizationId: String?

    /// The state of the plan.
    let state: AccountPlanState

    /// The moment the plan runs until, or `nil` if it has no end date.
    let validUntil: Date?
}
