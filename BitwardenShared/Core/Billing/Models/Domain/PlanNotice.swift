import BitwardenResources
import Foundation

// MARK: - PlanNotice

/// A notice for the user about a plan that has ended or that only lets them view their items.
///
enum PlanNotice: Equatable {
    /// The user's plan has ended, but they can still change their items until the last day.
    case grace(endedOn: Date, lastDay: Date)

    /// The items in the named organizations can't be added or changed.
    case organizationsViewOnly(organizationNames: [String])

    /// None of the user's items can be added or changed.
    case viewOnly

    // MARK: Properties

    /// The localized message of the notice. It has no prices or buying links, because of the App
    /// Store's rules.
    var message: String {
        switch self {
        case let .grace(endedOn, lastDay):
            Localizations.yourPlanEndedOnXRenewItByXDescriptionLong(
                endedOn.longCalendarDateDisplay,
                lastDay.longCalendarDateDisplay,
            )
        case let .organizationsViewOnly(organizationNames):
            Localizations.itemsInXCantBeAddedOrChangedDescriptionLong(
                organizationNames.joined(separator: ", "),
            )
        case .viewOnly:
            Localizations.youCanViewAndExportYourItemsDescriptionLong
        }
    }

    /// The localized title of the notice.
    var title: String {
        switch self {
        case .grace:
            Localizations.yourPlanHasEnded
        case .organizationsViewOnly:
            Localizations.someItemsAreViewOnly
        case .viewOnly:
            Localizations.yourVaultIsViewOnly
        }
    }

    // MARK: Initialization

    /// Creates the notice to show for a user's plans, or `nil` if there is nothing to tell them.
    ///
    /// - Parameters:
    ///   - plans: The plans that cover the user's account.
    ///   - organizations: The organizations the user belongs to.
    ///
    init?(plans: [AccountPlanResponseModel], organizations: [Organization]) {
        guard plans.contains(where: { $0.state != .active }) else { return nil }
        let organizations = organizations.filter(\.enabled)

        // An organization without a plan record isn't in the list, and is never view-only.
        let isEveryOrganizationListed = organizations.allSatisfy { organization in
            plans.contains { $0.organizationId == organization.id }
        }
        if isEveryOrganizationListed {
            if plans.allSatisfy({ $0.state == .viewOnly }) {
                self = .viewOnly
                return
            }
            if let graceNotice = Self.graceNotice(plans: plans) {
                self = graceNotice
                return
            }
        }

        let names = organizations
            .filter { organization in
                plans.contains { $0.organizationId == organization.id && $0.state == .viewOnly }
            }
            .map(\.name)
        guard !names.isEmpty else { return nil }
        self = .organizationsViewOnly(organizationNames: names)
    }

    // MARK: Private

    /// Returns the notice for a plan that has ended but still works, when the user owns that plan
    /// and no other plan covers them.
    ///
    /// - Parameter plans: The plans that cover the user's account.
    /// - Returns: The notice, or `nil` if it doesn't apply.
    ///
    private static func graceNotice(plans: [AccountPlanResponseModel]) -> PlanNotice? {
        guard !plans.contains(where: { $0.state == .active }),
              let validUntil = plans.first(where: { $0.isOwner && $0.state == .grace })?.validUntil
        else { return nil }

        // The stored moment is the start of the day after the plan's last day.
        let endedOn = validUntil.addingTimeInterval(-1)
        return .grace(endedOn: endedOn, lastDay: endedOn.addingTimeInterval(Constants.planGracePeriod))
    }
}
