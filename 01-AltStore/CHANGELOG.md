# Changelog — 01-AltStore (Arabic Edition)

## v1.0.2 — 2026-12-25 (Build 88)
### Fixed
- **CloudKit Launch Crash (`NSInternalInconsistencyException`):** Added `RuntimeEntitlements` (`embedded.mobileprovision` inspection) and made `CKContainer` properties in `AltStore/Fediverse/iCloudAPI.swift` lazy optionals so personally signed builds (Hema Store / ESign) never construct unavailable CloudKit containers on launch.
- **MarketplaceKit Launch Crash (`iOS 18+` / `iOS 27.2.1`):** Guarded `AppTrackerView` (`TabBarController.swift`), `AppMarketplace` (`init`, `update`, `catalogRegion`, `installedApps`), and `VerifyAppPledgeOperation` behind `RuntimeEntitlements.hasMarketplaceEntitlement`.
- **Background Core Data Crash (`SIGABRT`):** Guarded `DatabaseManager.purgeLoggedErrors(before:completion:)` with `guard self.isStarted` to prevent crashing when entering background before the database opens.
- **Build Number Bump:** Incremented `CURRENT_PROJECT_VERSION` from `87` to `88`.

## v1.0.1 — 2026-12-25
### Fixed
- **Sideloaded Launch Error (`NSCocoaErrorDomain Code=512` / `NSPOSIXErrorDomain Code=22 Invalid argument`):** Fixed `DatabaseManager.migrateDatabaseToAppGroupIfNeeded` in `AltStoreCore/Model/DatabaseManager.swift` so migration is skipped safely when the App Group container (`group.io.altstore.AltStore`) is unavailable on personally signed builds (e.g., via Hema Store) or when legacy and target paths resolve to the same sandbox directory.
- **Persistent Settings Fallback:** Updated `UserDefaults.shared` in `AltStoreCore/Extensions/UserDefaults+AltStore.swift` to fall back to `UserDefaults.standard` when `FileManager.default.altstoreSharedDirectory` is `nil`.

## v1.0.0 — 2026-12-25
Based on upstream `altstoreio/AltStore` branch `marketplace` (`2.3.12` / Build `87`, commit `56854e66fef2eac32dad88dcbad1dc131d430e60`).

### Added
- Complete Modern Standard Arabic (`ar`) translations for all **721 keys** across all 8 Apple String Catalogs (`.xcstrings`), including full Arabic 6-form plural substitutions (`zero`, `one`, `two`, `few`, `many`, `other`) and `AltWidget`.
- Localized `AltStore/ar.lproj/InfoPlist.strings` and `AltStore/en.lproj/InfoPlist.strings` for all iOS system permission prompts.
- [`AltStore/Localization/ArabicLocalizationBootstrap.swift`](AltStore/Localization/ArabicLocalizationBootstrap.swift) for Arabic first-launch default, in-app Arabic/English switcher in Settings, RTL/LTR semantic direction, and Cairo typography.
- Bundled static **Cairo** font weights (`Regular`, `Medium`, `SemiBold`, `Bold`) with SIL OFL 1.1 license (`AltStore/Resources/Fonts/`).
- [`Scripts/fetch_dependencies.sh`](Scripts/fetch_dependencies.sh) for idempotent checkout of the 6 pinned upstream submodules.
- [`AltStore-iOS.xcworkspace`](AltStore-iOS.xcworkspace) for clean iOS builds without macOS-only CocoaPods.
- Dedicated macOS GitHub Actions workflow (`.github/workflows/build-altstore-ipa.yml`) for unsigned arm64 iOS IPA packaging.
- Full bilingual documentation set (`README.md`, `README_AR.md`, `BUILD.md`, `LOCALIZATION.md`, `PROJECT_STATUS.md`, `TEST_REPORT.md`, `AGENTS.md`).

### Changed
- `AltStore/Components/ToastView.swift`: Switched to directional `chevron.forward.circle` and `directionalLayoutMargins.trailing`.
- `AltStore/Authentication/RefreshAltStoreViewController.swift` & `AltStore/Operations/Patch App/PatchViewController.swift`: Switched hardcoded `.left` alignment to `.natural`.
- `AltStore/Resources/Assets.xcassets/{Back,Next}.imageset/Contents.json`: Enabled RTL mirroring for directional navigation icons.
- `AltStore/Info.plist` & `AltWidget/Info.plist`: Added `ar` to `CFBundleLocalizations`, set `CFBundleDevelopmentRegion` to `ar`, and registered Cairo fonts in `UIAppFonts`.
