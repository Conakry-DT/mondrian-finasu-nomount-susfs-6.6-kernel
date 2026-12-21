# Changelog

All notable kernel releases for **POCO F5 Pro (`mondrian`) — GKI 6.6.164** (based on **Keosh's PenguinOS v17.1 A17 Vanilla · `2026-12-13`**).

## [v6.6.164-finasu-v2.1.0-33553] — 2026-12-20

- **Base:** Keosh's PenguinOS v17.1 A17 Vanilla (`2026-12-13`) · AOSP `android15-6.6-lts` (`6.6.164`, `807d8c34a74fa`)
- **FinaSU Fork:** [`lsfqxd2006/FinaSU`](https://github.com/lsfqxd2006/FinaSU) updated to `v2.1.0` (`33553`, `9adcdccc`; `kernel/` driver unchanged vs `9ff4f794`)
- **Manager APK:** `FinaSU-Fork_v2.1.0_33553-release.apk` (dual-signature guard `0x02e7` + `0x29c`, FolkZygisk + Sui bundled)
- **SUSFS:** `v2.4.0` (`0834560`, inline hooks, `KSU_HOOK_TRACEPOINT=n`)
- **NoMount:** synced `fs/nomount/{Makefile,nomount.c,nomount.h}` to [`cd1cc93`](https://github.com/maxsteeel/nomount/commit/cd1cc931bafe07aafa42a5836fcaef0175a9d05a) (includes tmpfs direct path exclusion `#148`)
- **KMI:** `9,404 / 9,404` stock PenguinOS 17.1 CRCs verified (`0` mismatch, `0` missing)
- **Source Parity:** `main` tree now matches the `v2.1.0` release components (`drivers/kernelsu/` + `fs/nomount/` `cd1cc93`).

> Note: This release zip's `anykernel.sh` banner text still displays `v2.0.6 (9ff4f794) / 86076de` from the previous template; the next rebuild will sync that text automatically.

### SHA256
```
edc2baf2a597201f7d9202803f6591ccd9fd24e92fbfba8aaf6cf34c7c35b8cb  PenguinOS-6.6.164-FinaSU-v2.1.0-33553-9adcdccc-SUSFS-v2.4.0-0834560-NoMount-cd1cc93-mondrian.zip
fcaa86f0ee84be83aca2dd7ae7fb55ddc4285ff0b6e83c99270d457260f86447  FinaSU-Fork_v2.1.0_33553-release.apk
```

---

## [v6.6.164-finasu-v2.0.6-9ff4f794] — 2026-12-18 (Initial Source Snapshot)

- Initial full self-contained `android15-6.6-lts` (`6.6.164`) source tree based on Keosh's PenguinOS v17.1 (`2026-12-13`) stock boot
- Integrated **[`lsfqxd2006/FinaSU`](https://github.com/lsfqxd2006/FinaSU) `v2.0.6` (`9ff4f794`, `33539`)**, **SUSFS `v2.4.0` (`0834560`)**, and **NoMount `v2.4.0` (`950d2ca`)** in-tree
- Added `drivers/interconnect/internal.h` `#ifdef __GENKSYMS__` guard (Clang 18 vs stock Clang 23.1.7, `7` `icc_*` CRCs)
- Added `scripts/mondrian/{build_66.sh,ensure_dual_sig.py,penguin66_ikcfg,penguin17_stock_crcs.json}`

### SHA256
```
36165ecff2eb9b88aa598cbd65454a2ca770df8ab314808e16d99c16b13e29f5  PenguinOS-6.6.164-FinaSU-v2.0.6-9ff4f794-SUSFS-v2.4.0-0834560-NoMount-v2.4.0-950d2ca-mondrian.zip
```
