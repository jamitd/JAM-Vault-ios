import Foundation
import TestHelpers

// swiftlint:disable missing_docs

public extension APITestData {
    // MARK: Account Plans

    static let accountPlans = APITestData(data: Data("""
    {
        "object": "list",
        "data": [
            {
                "object": "accountPlan",
                "organizationId": null,
                "type": 1,
                "state": 1,
                "isOwner": true,
                "validUntil": "2027-03-11T00:00:00Z"
            },
            {
                "object": "accountPlan",
                "organizationId": "organization-1",
                "type": 0,
                "state": 2,
                "isOwner": false,
                "validUntil": null
            }
        ],
        "continuationToken": null
    }
    """.utf8))

    // MARK: Checkout Session

    static let checkoutSession = APITestData(data: Data("""
    {
        "checkoutSessionUrl": "https://checkout.stripe.com/c/pay/test_session_123"
    }
    """.utf8))

    // MARK: Plans

    static let premiumPlanResponse = APITestData(data: Data("""
    {
        "name": "Premium",
        "legacyYear": null,
        "available": true,
        "seat": {
            "stripePriceId": "premium-annually-2026",
            "price": 19.80,
            "provided": 0
        },
        "storage": {
            "stripePriceId": "personal-storage-gb-annually",
            "price": 4,
            "provided": 5
        }
    }
    """.utf8))

    // MARK: Subscription

    static let subscriptionResponse = APITestData(data: Data("""
    {
        "status": "active",
        "cart": {
            "passwordManager": {
                "seats": {
                    "translationKey": "premiumMembership",
                    "quantity": 1,
                    "cost": 19.8,
                    "discount": null
                },
                "additionalStorage": null
            },
            "secretsManager": null,
            "cadence": "annually",
            "discount": null,
            "estimatedTax": 4.55
        },
        "storage": {
            "available": 5,
            "used": 0,
            "readableUsed": "0 Bytes"
        },
        "cancelAt": null,
        "canceled": null,
        "nextCharge": "2027-02-20T15:48:11Z",
        "suspension": null,
        "gracePeriod": null
    }
    """.utf8))

    // MARK: Portal URL

    static let portalUrl = APITestData(data: Data("""
    {
        "url": "https://billing.stripe.com/p/session/test_portal_456"
    }
    """.utf8))
}

// swiftlint:enable missing_docs
