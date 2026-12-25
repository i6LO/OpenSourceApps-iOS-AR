# Localization Guide — 01-AltStore

## Overview
All user-facing text in `01-AltStore` is localized through Apple's native **String Catalogs (`.xcstrings`)** and **`InfoPlist.strings`**, with **zero hardcoded Arabic UI strings** inside Swift view controllers.

## String Catalog Inventory (`721/721` keys — `100%` Arabic coverage)

| Catalog File | Keys | Arabic (`ar`) | Original Locales Preserved |
|---|---:|---:|---|
| `AltStore/Resources/Localizable.xcstrings` | 487 | 487 (100%) | `en`, `ja`, `pt-BR` |
| `AltStoreCore/Resources/Localizable.xcstrings` | 98 | 98 (100%) | `en`, `ja`, `pt-BR` |
| `AltStore/Settings/mul.lproj/Settings.xcstrings` | 50 | 50 (100%) | `en`, `ja`, `pt-BR` |
| `AltStore/Authentication/mul.lproj/Authentication.xcstrings` | 27 | 27 (100%) | `en`, `ja`, `pt-BR` |
| `AltStore/mul.lproj/Main.xcstrings` | 27 | 27 (100%) | `en`, `ja`, `pt-BR` |
| `AltWidget/Localizable.xcstrings` | 17 | 17 (100%) | `en` |
| `AltStore/Sources/mul.lproj/Sources.xcstrings` | 8 | 8 (100%) | `en`, `ja`, `pt-BR` |
| `AltStore/Settings/mul.lproj/AboutPatreonHeaderView.xcstrings` | 7 | 7 (100%) | `en`, `ja`, `pt-BR` |
| **Total** | **721** | **721 (100%)** | **All preserved** |

Additionally:
- `AltStore/ar.lproj/InfoPlist.strings` and `AltStore/en.lproj/InfoPlist.strings` localize all system permission prompts (`NSLocalNetworkUsageDescription`, `NSFaceIDUsageDescription`, `NSBluetoothAlwaysUsageDescription`, `NSPhotoLibraryUsageDescription`, etc.).
- `AltStore/Info.plist` and `AltWidget/Info.plist` declare `CFBundleDevelopmentRegion = ar` and `CFBundleLocalizations = [ar, en, ja, pt-BR]`.
- `AltStore.xcodeproj/project.pbxproj` registers `ar` in `knownRegions` alongside `en`, `Base`, `ja`, `pt-BR`.

## Default Language & Runtime Switching
Managed cleanly in [`AltStore/Localization/ArabicLocalizationBootstrap.swift`](AltStore/Localization/ArabicLocalizationBootstrap.swift):
1. On first launch (`AppDelegate.init()` and `application(_:didFinishLaunchingWithOptions:)`), `configureDefaultLanguageIfNeeded()` sets `AppleLanguages = ["ar", "en"]` unless the user has already chosen a language.
2. Inside `SettingsViewController`, a globe button (`makeLanguageSwitcherBarButtonItem`) lets the user switch between **العربية** and **English**, storing the choice in `UserDefaults` (`com.altstore.preferredAppLanguage` and `AppleLanguages`) and reading all menu/alert text from `Localizable.xcstrings` (`altstore.language.*` keys).

## RTL Layout Handling
- `UIView`, `UINavigationBar`, `UITabBar`, `UISearchBar`, and connected `UIWindow` instances receive `.forceRightToLeft` when Arabic is active and `.forceLeftToRight` when English is active.
- `RefreshAltStoreViewController.swift` and `PatchViewController.swift` updated from `.left` to `.natural` text alignment.
- `ToastView.swift` updated to directional SF Symbol `chevron.forward.circle` and `directionalLayoutMargins.trailing`.
- `Assets.xcassets/Back.imageset/Contents.json` and `Next.imageset/Contents.json` configured with `"language-direction": "left-to-right"` / automatic RTL mirroring.

## Arabic Typography (Cairo)
- Bundled static fonts in `AltStore/Resources/Fonts/`: `Cairo-Regular.ttf`, `Cairo-Medium.ttf`, `Cairo-SemiBold.ttf`, `Cairo-Bold.ttf` (with `OFL.txt`), registered in `AltStore/Info.plist` (`UIAppFonts`) and the `AltStore` Xcode Resources build phase.
- `UIFont.cairo(size:weight:)` and `UIFont.cairo(forTextStyle:weight:)` apply Cairo cleanly to navigation bars (`NavigationBar.swift`, `SettingsViewController.swift`), tab bar items, and bar button items only when Arabic is active, restoring native system fonts in English.

## Technical Terms Kept Unmodified
Brand names, technical protocols, file formats, and identifiers remain in their standard form (`AltStore`, `AltServer`, `AltJIT`, `AltDaemon`, `IPA`, `Wi-Fi`, `Patreon`, `URL`, `JSON`, format specifiers `%@`, `%lld`, `%#@added@`, etc.).
