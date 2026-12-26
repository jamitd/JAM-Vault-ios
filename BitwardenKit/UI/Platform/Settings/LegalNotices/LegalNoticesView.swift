import BitwardenResources
import SwiftUI

// MARK: - LegalNoticesView

/// The "Appropriate Legal Notices" that section 5(d) of the GPL v3.0 asks for: the copyright
/// notices, the lack of warranty, the right to pass the app on under the license, and the
/// text of the license. It also says where to get the source code.
///
/// Bitwarden's copyright notice must stay in this view.
///
public struct LegalNoticesView: View {
    // MARK: Properties

    /// An object used to open urls from this view.
    @Environment(\.openURL) private var openURL

    /// Whether the full text of the license is shown.
    @State private var isLicenseShown = false

    /// The year shown in the copyright notices.
    private let year: Int

    // MARK: View

    public var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            notice(copyrightText)
            notice(Localizations.legalNoticesModifiedDescriptionLong)
            notice(Localizations.legalNoticesNoWarrantyDescriptionLong)
            notice(Localizations.legalNoticesLicenseDescriptionLong)
            notice(Localizations.legalNoticesSourceCodeDescriptionLong)

            ContentBlock {
                SettingsListItem(Localizations.readTheGNUGeneralPublicLicense) {
                    isLicenseShown.toggle()
                } trailingContent: {
                    SharedAsset.Icons.chevronDown24.swiftUIImage
                        .imageStyle(.rowIcon)
                        .rotationEffect(.degrees(isLicenseShown ? 180 : 0))
                }
            }

            if isLicenseShown {
                notice(GPLLicenseText.version3)
            }

            ContentBlock(dividerLeadingPadding: 16) {
                linkRow(Localizations.sourceCodeForThisApp, url: LegalNoticesLinks.appSourceCode)
                linkRow(Localizations.sourceCodeForTheServer, url: LegalNoticesLinks.serverSourceCode)
            }
        }
        .scrollView()
        .navigationBar(title: Localizations.legalNotices, titleDisplayMode: .inline)
    }

    // MARK: Private

    /// The copyright notices of Bitwarden and JAM IT & Design.
    private var copyrightText: String {
        "© 2015-\(year) Bitwarden Inc.\nModifications © \(year) JAM IT & Design Ltd"
    }

    // MARK: Initialization

    /// Initializes a `LegalNoticesView`.
    ///
    /// - Parameter timeProvider: Provides the present time, for the year in the copyright notices.
    ///
    public init(timeProvider: any TimeProvider = CurrentTime()) {
        year = Calendar.current.component(.year, from: timeProvider.presentTime)
    }

    // MARK: Private Methods

    /// A row that opens a web page.
    ///
    /// - Parameters:
    ///   - name: The localized name of the row.
    ///   - url: The page to open.
    ///
    private func linkRow(_ name: String, url: URL) -> some View {
        SettingsListItem(name) {
            openURL(url)
        } trailingContent: {
            SharedAsset.Icons.externalLink24.swiftUIImage
                .imageStyle(.rowIcon)
        }
    }

    /// A paragraph of the notices.
    ///
    /// - Parameter text: The localized text.
    ///
    private func notice(_ text: String) -> some View {
        Text(text)
            .styleGuide(.subheadline)
            .foregroundColor(SharedAsset.Colors.textPrimary.swiftUIColor)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}

// MARK: - LegalNoticesLinks

/// The web pages that `LegalNoticesView` links to.
///
enum LegalNoticesLinks {
    /// The source code of the iOS apps.
    static let appSourceCode = URL(string: "https://github.com/jamitd/JAM-Vault-ios")!

    /// The source code of the server.
    static let serverSourceCode = URL(string: "https://github.com/jamitd/JAM-Vault-Server")!
}

// MARK: - Previews

#Preview {
    NavigationView {
        LegalNoticesView()
    }
}
