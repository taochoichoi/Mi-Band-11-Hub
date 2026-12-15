# Mi Band 11 Hub — iOS prototype

This is an independent SwiftUI starter project inspired by the feature categories discussed for the user's Mi Band companion app. It does not copy the original app's source code, proprietary assets, paid entitlements, or private APIs.

## Included in this prototype
- Dark-mode tabbed UI: Discover, Watch Faces, Quick Apps, My Library, Settings.
- Import local `.bin`, `.face`, and `.rpk` files using the iOS document picker.
- Local file library with file sizes, share/export, and delete.
- CoreBluetooth discovery scaffold for nearby BLE peripherals.

## Not yet implemented
- Mi Band 11 pairing/authentication and actual file transfer/install.
- Watch-face online catalog, search backend, previews, categories and download service.
- Quick App catalog and RPK compatibility validation.
- Turn-by-turn navigation and map-to-band transfer.
- Proprietary device protocol support.

Bluetooth scanning alone is not enough to install files. The exact Mi Band 11 protocol and a lawful, tested implementation are required.

## Open in Xcode
1. Create a new iOS App project named `MiBand11Hub` in Xcode (SwiftUI, Swift).
2. Replace the generated Swift files with the files in `MiBand11Hub/`.
3. Set deployment target to iOS 17 or later.
4. Add `NSBluetoothAlwaysUsageDescription` to Info.plist: `Bluetooth is used to discover your fitness band.`
5. Build and run on a physical iPhone.

The archive does not contain a signed IPA. Xcode on macOS is required to compile and sign an installable IPA using your own Apple developer signing setup.


## GitHub Actions: build unsigned IPA
1. Create a GitHub repository and upload the contents of this folder (the `.github` folder must be included).
2. Open the repository's **Actions** tab.
3. Select **Build unsigned iOS IPA** and click **Run workflow**. A push to `main` also triggers a build.
4. When the run completes, download the `MiBand11Hub-unsigned-IPA` artifact.

The workflow builds on a GitHub-hosted macOS runner and packages the `.app` as an unsigned `.ipa`. Unsigned IPA files cannot normally be installed directly by tapping them; use a compatible sideloading/signing method. A valid signing identity is required for ordinary installation. The workflow does not include a developer certificate or provisioning profile.
