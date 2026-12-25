# Project Status — 01-AltStore (Arabic Edition)

- **Version:** `AR-v1.0.2 (Build 88)` (Upstream `marketplace` `2.3.12` / Build `87` @ `56854e66fef2eac32dad88dcbad1dc131d430e60`)
- **Last Updated:** 2026-12-25
- **Overall Status:** **Completed (`v1.0.2` CI-Verified Unsigned IPA Archived)** — includes real-device launch fix for Hema Store personal signing.

## Milestone Tracker

| Phase | Status | Details |
|---|---|---|
| 1. Upstream Import & License Audit | Done | Cloned `altstoreio/AltStore` (`marketplace`), preserved GNU AGPLv3 license (`LICENSE`). |
| 2. Complete Arabic Localization | Done | `721/721` keys (`100%`) across all 8 `.xcstrings` catalogs + `ar.lproj`/`en.lproj` `InfoPlist.strings`. |
| 3. Arabic Default & Language Switcher | Done | `ArabicLocalizationBootstrap.swift` defaults to Arabic on first launch; globe switcher in Settings toggles العربية / English with zero hardcoded UI strings. |
| 4. RTL & Cairo Typography | Done | RTL semantic direction, `.natural` alignments, directional SF Symbols (`chevron.forward.circle`), flipped `Back`/`Next` assets, static Cairo TTF weights registered. Confirmed on real iPhone in `v1.0.0` screenshot. |
| 5. Standalone iOS Build Setup | Done | `Scripts/fetch_dependencies.sh` (6 pinned commits) + `AltStore-iOS.xcworkspace` (no macOS Pods needed). |
| 6. macOS CI Build & Unsigned IPA | **Done** | `v1.0.2` passed on `macos-26` / Xcode `26.6` ([CI Run #51777523126](https://github.com/i6LO/OpenSourceApps-iOS-AR/actions/runs/51777523126), 2m 35s). |
| 7. Release Archiving | **Done** | Archived `Releases/AltStore-AR-v1.0.2 (Build 88).ipa` (`46.7 MiB`, SHA-256 verified) alongside preserved `AltStore-AR-v1.0.0.ipa`. |
| 8. Real-Device Verification (Hema) | In Progress | `v1.0.0` confirmed Arabic RTL + Cairo rendering on physical iPhone and surfaced App Group migration error (`NSCocoaErrorDomain 512`), fixed in `v1.0.2`; awaiting user re-test of `v1.0.2`. |
