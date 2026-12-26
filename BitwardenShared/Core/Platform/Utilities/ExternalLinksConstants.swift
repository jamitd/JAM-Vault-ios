import BitwardenKit
import Foundation

// MARK: - ExternalLinksConstants

/// Links that are used throughout the app.
///
extension ExternalLinksConstants {
    // MARK: Properties

    /// A link to Bitwarden's organizations information webpage.
    static let aboutOrganizations = URL(string: "https://jamitd.co.uk/help/about-organizations")!

    /// A deep link to the Bitwarden app.
    static let appDeepLink = URL(string: "jamvault://")!

    /// A link to the app review page within the app store.
    ///
    /// This opens the JAM Vault website until the app has its own App Store listing.
    static let appReview = URL(string: "https://jamitd.co.uk/download")

    /// A link to Bitwarden's help page for the integrated authenticator feature.
    static let authenticatorHelp = URL(string: "https://jamitd.co.uk/help/integrated-authenticator")!

    /// A link to the auto fill help page.
    static let autofillHelp = URL(string: "https://jamitd.co.uk/help/auto-fill-ios/#keyboard-auto-fill")!

    /// A link to Bitwarden's help page for autofilling from the desktop app.
    static let desktopAppAutofillHelp = URL(string: "https://jamitd.co.uk/help/autofill-from-desktop-app/")!

    /// A link to Bitwarden's help page for the Fill Assist feature.
    static let fillAssistHelp = URL(string: "https://jamitd.co.uk/help/fill-assist/")!

    /// A link to Bitwarden's help page for learning more about the account fingerprint phrase.
    static let fingerprintPhrase = URL(string: "https://jamitd.co.uk/help/fingerprint-phrase/")!

    /// A link to Bitwarden's help page for generating username types.
    static let generatorUsernameTypes = URL(string: "https://jamitd.co.uk/help/generator/#username-types")!

    /// A link to the import logins help page.
    static let importHelp = URL(string: "https://jamitd.co.uk/help/import-data/")!

    /// A link to Bitwarden's help page for learning more about Premium features.
    static let learnMoreAboutPremium = URL(string: "https://jamitd.co.uk/help/password-manager-plans/")!

    /// A link to the password options within the passwords section of the settings menu.
    static let passwordOptions = URL(string: "App-prefs:PASSWORDS&path=PASSWORD_OPTIONS")!

    /// A markdown link to Bitwarden's help page about protecting individual items.
    static let protectIndividualItems = URL(
        string: "https://jamitd.co.uk/help/managing-items/#protect-individual-items",
    )!

    /// A link to Bitwarden's product page for Sends.
    static let sendInfo = URL(string: "https://jamitd.co.uk/products/send/")!

    /// A markdown link to Bitwarden's terms of service.
    static let termsOfService = URL(string: "https://jamitd.co.uk/terms/")!

    /// A link to Bitwarden's help page for My vault items migration. .
    static let transferOwnership = URL(string: "https://jamitd.co.uk/help/transfer-ownership/")!

    /// A markdown link to Bitwarden's marketing email preferences.
    static let unsubscribeFromMarketingEmails = URL(string: "https://jamitd.co.uk/email-preferences/")!

    /// A link to Bitwarden's help page for URI match detection.
    static let uriMatchDetections = URL(string: "https://jamitd.co.uk/help/uri-match-detection/")!

    /// A link to Bitwarden's help page for showing website icons.
    static let websiteIconsHelp = URL(string: "https://jamitd.co.uk/help/website-icons/")!
}
