# Test & Verification Report — 01-AltStore (Arabic Edition)

- **Project:** `OpenSourceApps/01-AltStore`
- **Latest Release Artifact:** [`Releases/AltStore-AR-v1.0.2.ipa`](Releases/AltStore-AR-v1.0.2.ipa) (previous `AltStore-AR-v1.0.0.ipa` preserved)
- **Upstream Commit:** `56854e66fef2eac32dad88dcbad1dc131d430e60` (`marketplace` `2.3.12` / Build `87`)
- **Report Date:** 2026-12-25

## 1. Local Static Validation (Linux Devbox)
- **String Catalog JSON Integrity:** Passed — all 8 `.xcstrings` files parse cleanly as valid UTF-8 JSON.
- **Arabic Translation Coverage:** Passed — `721/721` keys (`100%`) have valid `ar` translations (`stringUnit` or `substitutions`).
- **Format Specifier & Plural Substitutions Audit:** Passed — all `%@`, `%lld`, positional specifiers, and Arabic 6-form plural substitutions (`%#@added@`, `%#@failed@`) verified.
- **Property Lists (`Info.plist`) Validation:** Passed — `AltStore/Info.plist` and `AltWidget/Info.plist` declare `CFBundleDevelopmentRegion = ar`, `ar` in `CFBundleLocalizations`, and all 4 Cairo TTF weights in `UIAppFonts`.
- **Zero Hardcoded UI Strings in New Swift Code:** Passed — `ArabicLocalizationBootstrap.swift` loads all switcher/alert labels from `Localizable.xcstrings`.

## 2. Automated macOS / Xcode CI Build & IPA Verification — PASSED
- **Workflow:** [`.github/workflows/build-altstore-ipa.yml`](../../.github/workflows/build-altstore-ipa.yml)
- **Latest CI Run (`v1.0.2`):** [Run #51777523126](https://github.com/i6LO/OpenSourceApps-iOS-AR/actions/runs/51777523126) (Duration: `5m 22s`, Conclusion: `success`)
- **Previous CI Run (`v1.0.0`):** [Run #51767973217](https://github.com/i6LO/app/actions/runs/51767973217) (Duration: `2m 13s`, Conclusion: `success`)
- **Runner & Toolchain:** `macos-26` · Xcode `26.6` · `iPhoneOS 26.5 SDK`
- **Build Target:** `AltStore-iOS.xcworkspace` / Scheme `AltStore` / Configuration `Release` / SDK `iphoneos` / Destination `generic/platform=iOS` (`CODE_SIGNING_ALLOWED=NO`)
- **Binary Verification:**
  - `file`: `Mach-O 64-bit executable arm64`
  - `xcrun lipo -info`: `arm64`
  - `xcrun vtool -show-build`: `platform IOS`
  - Unsigned verification: zero `_CodeSignature` directories and zero `embedded.mobileprovision` files
- **Compiled Localization & Font Bundle Verification:**
  - `Payload/AltStore.app/ar.lproj/` (all 8 `.strings` / `.stringsdict` tables)
  - `Payload/AltStore.app/Frameworks/AltStoreCore.framework/ar.lproj/Localizable.strings`
  - `Payload/AltStore.app/PlugIns/AltWidgetExtension.appex/ar.lproj/`
  - `Payload/AltStore.app/Cairo-{Regular,Medium,SemiBold,Bold}.ttf`
- **Archive Integrity (`v1.0.2`):**
  - `unzip -tq`: `No errors detected`
  - File size: `48,970,383` bytes (`46.7 MiB`)
  - SHA-256: `e9d26558951397694bf7a98efb769352b791dfdd290d03623980395988f07a33` (verified via `sha256sum -c`)

## 3. Real-Device Testing (Physical iPhone via Hema Store)
- **`v1.0.0` Real-Device Observation:**
  - Confirmed app installed via Hema Store and launched directly in **Arabic RTL** with **Cairo** typography (`تعذّر تشغيل AltStore` / `إعادة المحاولة`).
  - Surfaced launch error `NSCocoaErrorDomain Code=512` / `NSPOSIXErrorDomain Code=22 ("Invalid argument")` during `DatabaseManager.migrateDatabaseToAppGroupIfNeeded` because personal signing removed `group.io.altstore.AltStore`, causing `replaceItemAt` to target the same sandbox `Application Support/Apps` directory as both source and destination.
- **`v1.0.2` Fix & Pending Re-Test:**
  - Fixed App Group migration check + `UserDefaults.shared` sandbox fallback in `AltStoreCore`.
  - Ready for user re-install of `Releases/AltStore-AR-v1.0.2.ipa` via Hema Store to confirm full main UI launch, tab navigation, Arabic/English switcher, and Light/Dark modes.
