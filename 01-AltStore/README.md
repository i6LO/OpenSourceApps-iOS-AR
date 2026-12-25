# 01 — AltStore (Arabic Edition — v1.0.0)

Arabic-localized iOS build of **AltStore**, an open-source alternative app store for iOS devices, prepared for unsigned IPA packaging and manual signing (e.g., via Hema Store).

- **Upstream Repository:** https://github.com/altstoreio/AltStore
- **Upstream Branch:** `marketplace` (AltStore PAL `2.3.12`, build `87`)
- **Upstream Commit:** `56854e66fef2eac32dad88dcbad1dc131d430e60` (2026-07-14)
- **License:** GNU Affero General Public License v3.0 ([`LICENSE`](LICENSE)) · Cairo font under SIL Open Font License 1.1 (`AltStore/Resources/Fonts/OFL.txt`)
- **Bundle Identifier:** `io.altstore.AltStore` (Widget: `io.altstore.AltStore.AltWidget`, Marketplace Extension: `io.altstore.AltStore.AltMarketplace`)
- **Minimum iOS Target:** iOS `17.4`

## Key Features in This Edition
- **100% Arabic Localization (`721/721` keys across 8 Apple String Catalogs `.xcstrings`)** plus localized `ar.lproj/InfoPlist.strings` and `en.lproj/InfoPlist.strings` for system permissions and app metadata.
- **Arabic Default with Live Language Switching:** Launches in Arabic (`ar`) on first start while preserving full English (`en`), Japanese (`ja`), and Portuguese (`pt-BR`) support. Users can switch between **العربية** and **English** at any time from the Settings navigation bar globe menu.
- **Native RTL Layout Adaptation:** Automatic RTL semantic direction via `ArabicLocalizationBootstrap`, `.natural` text alignment fixes, directional SF Symbols (`chevron.forward.circle`), and flipped `Back`/`Next` image assets in `Assets.xcassets`.
- **Cairo Typography:** Bundled static **Cairo** (`Regular`, `Medium`, `SemiBold`, `Bold`) fonts applied to Arabic navigation bars, tab bars, and bar buttons while keeping system fonts when switched to English.
- **Reproducible Dependency Setup:** [`Scripts/fetch_dependencies.sh`](Scripts/fetch_dependencies.sh) fetches all 6 pinned upstream submodules (`Roxas`, `AltSign`, `MarkdownAttributedString`, `libimobiledevice`, `libplist`, `libusbmuxd`) at their exact upstream commits, paired with the iOS-only workspace [`AltStore-iOS.xcworkspace`](AltStore-iOS.xcworkspace).

## Quick Start (macOS / Xcode)
1. Fetch the pinned dependencies:
   ```bash
   ./Scripts/fetch_dependencies.sh
   ```
2. Open `AltStore-iOS.xcworkspace` in Xcode (`Xcode 26` / `iOS 17.4+` SDK).
3. Select the `AltStore` scheme and build for an iOS Simulator or device (or build unsigned via `xcodebuild` — see [`BUILD.md`](BUILD.md)).

## Documentation Index
- [`README_AR.md`](README_AR.md) — الشرح الكامل باللغة العربية
- [`BUILD.md`](BUILD.md) — Unsigned IPA build & signing instructions
- [`LOCALIZATION.md`](LOCALIZATION.md) — String Catalog architecture, RTL, and Cairo font guide
- [`CHANGELOG.md`](CHANGELOG.md) — Release history
- [`PROJECT_STATUS.md`](PROJECT_STATUS.md) — Completed & pending milestones
- [`TEST_REPORT.md`](TEST_REPORT.md) — Verification, CI build, and testing results
- [`AGENTS.md`](AGENTS.md) — Maintainer & AI assistant handbook
- [`Releases/`](Releases/) — Archived unsigned IPA builds and SHA-256 checksums
