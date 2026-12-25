# Releases — 01-AltStore (Arabic Edition)

Archived verified unsigned iOS `arm64` IPA builds of **AltStore (Arabic Edition)** for manual signing and installation via **Hema Store (متجر همة)**. Previous versions are always preserved and never overwritten.

## Archived Versions

| Version | File | Size | SHA-256 | CI Build | Notes |
|---|---|---:|---|---|---|
| **`v1.0.1`** (Latest) | [`AltStore-AR-v1.0.1.ipa`](AltStore-AR-v1.0.1.ipa) | `46.7 MiB` (`48,969,336` B) | `1a9bd1a8244e0eadbfb1826d016347b3e4451762ee5f16031ba86943488db3b9` | [Run #51769704414](https://github.com/i6LO/app/actions/runs/51769704414) (`macos-26`, Xcode `26.6`) | Fixes launch error (`NSCocoaErrorDomain 512 / EINVAL`) when sideloaded without App Group entitlement |
| `v1.0.0` | [`AltStore-AR-v1.0.0.ipa`](AltStore-AR-v1.0.0.ipa) | `46.7 MiB` (`48,969,174` B) | `f06d7b99d4f088be52cefd6dbc66f9396765b8867f949f33be0016064a514028` | [Run #51767973217](https://github.com/i6LO/app/actions/runs/51767973217) (`macos-26`, Xcode `26.6`) | Initial Arabic Edition release (`721/721` keys + Cairo + RTL) |

## Verification
```bash
shasum -a 256 -c SHA256SUMS.txt
```
