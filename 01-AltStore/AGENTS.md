# AGENTS.md — 01-AltStore (Arabic Edition)

Instructions for future maintainers and AI coding assistants working on `OpenSourceApps/01-AltStore`.

## Project Identity
- **Location:** `OpenSourceApps/01-AltStore` inside private repo `i6LO/app` (`main`).
- **Upstream:** `https://github.com/altstoreio/AltStore` · branch `marketplace` · commit `56854e66fef2eac32dad88dcbad1dc131d430e60`.
- **License:** GNU AGPLv3 (`LICENSE`). Cairo font is SIL OFL 1.1 (`AltStore/Resources/Fonts/OFL.txt`).
- **Target:** Native iOS (`iPhoneOS arm64`, iOS `17.4+`), unsigned IPA archived under `Releases/` for manual signing via Hema Store.

## Architecture & Key Custom Files
- **Localization Bootstrap:** `AltStore/Localization/ArabicLocalizationBootstrap.swift` — handles default Arabic startup, Settings globe language switcher (`العربية` / `English`), RTL/LTR semantic direction, and Cairo font appearance.
- **String Catalogs (8 total, 721 keys):**
  - `AltStore/Resources/Localizable.xcstrings` (487 keys, includes `altstore.language.*`)
  - `AltStoreCore/Resources/Localizable.xcstrings` (98 keys)
  - `AltStore/Settings/mul.lproj/Settings.xcstrings` (50 keys)
  - `AltStore/Authentication/mul.lproj/Authentication.xcstrings` (27 keys)
  - `AltStore/mul.lproj/Main.xcstrings` (27 keys)
  - `AltWidget/Localizable.xcstrings` (17 keys)
  - `AltStore/Sources/mul.lproj/Sources.xcstrings` (8 keys)
  - `AltStore/Settings/mul.lproj/AboutPatreonHeaderView.xcstrings` (7 keys)
- **System Permissions Strings:** `AltStore/ar.lproj/InfoPlist.strings` & `AltStore/en.lproj/InfoPlist.strings`.
- **Fonts:** `AltStore/Resources/Fonts/Cairo-{Regular,Medium,SemiBold,Bold}.ttf` (registered in `AltStore/Info.plist` `UIAppFonts` and `AltStore.xcodeproj/project.pbxproj`).
- **iOS Build Workspace:** `AltStore-iOS.xcworkspace` (excludes macOS-only `Pods/Pods.xcodeproj`).
- **Pinned Dependencies Script:** `Scripts/fetch_dependencies.sh` fetches the 6 upstream submodules into `Dependencies/`. Never commit nested `.git` clones inside `Dependencies/`.

## Rules for Future Changes
1. **Never hardcode UI strings in Swift.** Add all new user-facing text to the appropriate `.xcstrings` catalog for both `en` and `ar`.
2. **Preserve all original locales** (`en`, `ja`, `pt-BR`) and never break format specifiers (`%@`, `%lld`, `%#@...@`).
3. **Never disable features or commit signing secrets.** Keep builds unsigned (`CODE_SIGNING_ALLOWED=NO`).
4. **Preserve previous IPAs in `Releases/`.** When releasing `v1.0.1`, keep `AltStore-AR-v1.0.0.ipa` untouched and add the new version alongside it.
5. **Verify builds via `.github/workflows/build-altstore-ipa.yml`** on macOS (`macos-26`) before updating `TEST_REPORT.md` and `PROJECT_STATUS.md`.
