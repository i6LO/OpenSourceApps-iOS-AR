# Build & IPA Packaging Guide — 01-AltStore

## Prerequisites
- **macOS** with **Xcode 26+** (`macos-26` GitHub Actions runner or local Apple Silicon Mac — required for `AppIcon.icon` Icon Composer catalog and iOS `17.4+` SDK).
- **Git** with internet access to fetch the 6 pinned upstream dependencies and 5 SwiftPM packages (`Nuke`, `TelemetryDeck/SwiftClient`, `KeychainAccess`, `LaunchAtLogin`, `swift-argument-parser`).
- **No signing certificates or provisioning profiles** are required to build the unsigned device IPA.

## 1. Fetch Pinned Upstream Dependencies
AltStore depends on 6 upstream submodules pinned at exact commits. Run the idempotent fetch script from `OpenSourceApps/01-AltStore`:

```bash
./Scripts/fetch_dependencies.sh
```

This populates `Dependencies/` with:
- `Roxas` @ `0c7d89f6314b7e3a5de9dd5a75457818f11b8f33`
- `AltSign` @ `790b9ccdaf2cec831689395c527e80f1f2838041`
- `MarkdownAttributedString` @ `ec0d1eff57133f2a56ec1d0260be6d3f725f4e77`
- `libimobiledevice` @ `9b98387dd8c78a3db388f10d0ac9bf980bbab777`
- `libplist` @ `17546f53ac1377b0d4f45a800aaec7366ba5b6a0`
- `libusbmuxd` @ `8b82ef166eb2ac12bc5228cf06a883ec86d520ca`

> Note: CocoaPods (`Podfile`) is only used by the macOS `AltServer` target. The iOS-only workspace `AltStore-iOS.xcworkspace` builds `AltStore`, `AltStoreCore`, `AltWidget`, and `AltMarketplace` without CocoaPods.

## 2. Build Unsigned iPhoneOS (`arm64`) Release App
```bash
xcodebuild \
  -workspace AltStore-iOS.xcworkspace \
  -scheme AltStore \
  -configuration Release \
  -sdk iphoneos \
  -destination 'generic/platform=iOS' \
  -derivedDataPath build/DerivedData \
  CODE_SIGNING_ALLOWED=NO \
  CODE_SIGNING_REQUIRED=NO \
  CODE_SIGN_IDENTITY="" \
  DEVELOPMENT_TEAM="" \
  PROVISIONING_PROFILE_SPECIFIER="" \
  build
```

## 3. Package Unsigned IPA (`AltStore-AR-v1.0.0.ipa`)
```bash
APP="build/DerivedData/Build/Products/Release-iphoneos/AltStore.app"
mkdir -p build/Package/Payload Releases
ditto "$APP" build/Package/Payload/AltStore.app
(cd build/Package && zip -qry ../../Releases/AltStore-AR-v1.0.0.ipa Payload)
shasum -a 256 Releases/AltStore-AR-v1.0.0.ipa
```

## 4. Automated CI Build
This project includes a dedicated GitHub Actions workflow at [`../../.github/workflows/build-altstore-ipa.yml`](../../.github/workflows/build-altstore-ipa.yml) that:
1. Validates all 8 `.xcstrings`, `Info.plist`, and `.strings` files.
2. Runs `./Scripts/fetch_dependencies.sh`.
3. Builds `AltStore` for `generic/platform=iOS` (`Release`, `iphoneos`, `arm64`, unsigned).
4. Verifies Mach-O `arm64` iPhoneOS platform header and confirms zero embedded signatures/profiles.
5. Packages `AltStore-AR-v1.0.0.ipa` with `SHA256SUMS.txt` as a downloadable build artifact.

## 5. Manual Signing & Installation (Hema Store / متجر همة)
1. Download `AltStore-AR-v1.0.0.ipa` from `Releases/` (or the GitHub Release link listed in `Releases/README.md`).
2. Import the unsigned IPA into **Hema Store (متجر همة)**, sign it with your personal certificate, and install on iPhone.
3. **Important Entitlements Note:** Upstream `marketplace` branch includes Apple-restricted entitlements (`com.apple.developer.marketplace.app-installation`, CloudKit `iCloud.io.altstore.AltStore.*`, App Groups `group.io.altstore.AltStore`). Personal signing tools automatically strip or remap unsupported entitlements during re-signing. Features requiring Apple's EU marketplace entitlement or private CloudKit containers will require official entitlements, while local app UI, localization, sources browsing, and settings remain accessible.
