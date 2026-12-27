/// The state of a plan that covers the user's account.
///
enum AccountPlanState: Int, Codable, Equatable, Sendable {
    /// The plan is active.
    case active = 0

    /// The plan has ended, but items can still be changed for a short time.
    case grace = 1

    /// Items can be viewed and exported, but not added or changed.
    case viewOnly = 2
}
