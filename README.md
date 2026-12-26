<p align="center">
    <picture>
        <source media="(prefers-color-scheme: dark)" srcset=".github/images/logo-dark.png">
        <source media="(prefers-color-scheme: light)" srcset=".github/images/logo-light.png">
        <img alt="JAM IT & Design" src=".github/images/logo-light.png" height="110">
    </picture>
</p>

---

# JAM Vault iOS Password Manager & Authenticator Apps

The iPhone, iPad and Apple Watch apps for JAM Vault, by [JAM IT & Design](https://jamitd.co.uk). By default the apps connect to `https://vault.jamitd.co.uk`. A different server can be chosen on the login screen under **Self-hosted**.

- `Bitwarden` target: JAM Vault, the password manager.
- `Authenticator` target: JAM Vault Authenticator, for two-factor codes. See [`README-bwa.md`](README-bwa.md).

Targets, modules and folders keep their original `Bitwarden` names so that changes from the upstream project can still be merged.

## Building

A Mac with the Xcode version in [`.xcode-version`](.xcode-version) is needed.

1. Set `DEVELOPMENT_TEAM` to your Apple Team ID in `Configs/Common-bwpm.xcconfig`, `Configs/Common-bwa.xcconfig` and `Configs/Common-bwth.xcconfig`.
2. Run `Scripts/bootstrap.sh` to generate the Xcode projects.
3. Open `Bitwarden.xcworkspace` and run the `Bitwarden` or `Authenticator` scheme.

The upstream [iOS contributing documentation](https://contributing.bitwarden.com/getting-started/mobile/ios/) covers the tooling and code style in more detail.

## Related projects

- [jamitd/JAM-Vault-Server](https://github.com/jamitd/JAM-Vault-Server): the server (API, database and so on).
- [jamitd/JAM-Vault-Clients](https://github.com/jamitd/JAM-Vault-Clients): the web vault, browser extension, desktop app and command line tool.
- [jamitd/JAM-Vault-Android](https://github.com/jamitd/JAM-Vault-Android): the Android apps.

## Licence and origin

This is a modified version of [bitwarden/ios](https://github.com/bitwarden/ios), © Bitwarden Inc., changed by JAM IT & Design from December 2026 onwards. It is distributed under the GNU General Public License v3.0; see [`LICENSE.txt`](LICENSE.txt). There is no warranty.

JAM Vault is not made, endorsed or supported by Bitwarden Inc. Bitwarden is a trademark of Bitwarden Inc.

## Security

Please read [`SECURITY.md`](SECURITY.md) before reporting a security problem.
