import Foundation

#if DEBUG
extension URL {
    static let bitwardenAccountSecurity = URL(string: "jamvault://settings/account_security")!
    static let bitwardenAuthenticatorNewItem = URL(string: "jamvault://authenticator/newItem")!
    static let bitwardenInvalidPath = URL(string: "jamvault://unsupported/urll")!
    static let bitwardenSchemeOnly = URL(string: "jamvault://")!
    static let bitwardenSSOCookieVendor = URL(string: "jamvault://sso-cookie-vendor?auth=token123&session=abc")!
    static let bitwardenSSOCookieVendorNoCookies = URL(string: "jamvault://sso-cookie-vendor")!
    static let bitwardenSSOCookieVendorDParam = URL(string: "jamvault://sso-cookie-vendor?d=ignored&auth=myToken")!
}
#endif
