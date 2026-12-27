import Networking

// MARK: - GetAccountPlansRequest

/// A networking request to get the plans that cover the user's account.
///
struct GetAccountPlansRequest: Request {
    typealias Response = AccountPlansResponseModel

    // MARK: Properties

    /// The HTTP method for this request.
    let method: HTTPMethod = .get

    /// The URL path for this request.
    let path = "/account/plans"
}
