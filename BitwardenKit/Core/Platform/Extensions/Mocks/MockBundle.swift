import BitwardenKit

public class MockBundle: BundleProtocol {
    public var appExtensionIdentifier = "uk.co.jamitd.jamvault.find-login-action-extension"
    public var appIdentifier = "uk.co.jamitd.jamvault"
    public var appName = "Bitwarden"
    public var appVersion = "1.0"
    public var bundleIdentifier: String? = "uk.co.jamitd.jamvault"
    public var buildNumber = "1"
    public var groupIdentifier = "group.uk.co.jamitd.jamvault"
    public var keychainAccessGroup = "group.uk.co.jamitd.jamvault"
    public var sharedAppGroupIdentifier = "group.uk.co.jamitd.jamvault-authenticator"

    public init() {}
}
