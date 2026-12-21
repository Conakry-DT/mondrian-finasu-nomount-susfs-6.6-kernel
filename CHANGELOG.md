# Changelog

All notable kernel releases for **POCO F5 Pro (`mondrian`) — GKI 6.6.164**.

## [v6.6.164-finasu-v2.1.0-33553] - 2026-12-20

- **Base:** AOSP `android15-6.6-lts` (`6.6.164`, `807d8c34a74fa`)
- **FinaSU:** `v2.1.0-33553-9adcdccc` (dual-signature guard `0x02e7` + `0x29c`, FolkZygisk + Sui support)
- **SUSFS:** `v2.4.0` (`0834560`)
- **NoMount:** `cd1cc93`
- **Asset:** `PenguinOS-6.6.164-FinaSU-v2.1.0-33553-9adcdccc-SUSFS-v2.4.0-0834560-NoMount-cd1cc93-mondrian.zip`

## [v6.6.164-finasu-v2.0.6-9ff4f794] - 2026-12-18 (Initial Source Snapshot)

- Integrated **FinaSU `v2.0.6-9ff4f794`**, **SUSFS `v2.4.0` (`0834560`)**, and **NoMount `v2.4.0` (`950d2ca`)** in-tree.
- Applied Clang 18 / Clang 23.1.7 KMI CRC compatibility patch in `drivers/interconnect/internal.h` (`#ifdef __GENKSYMS__`, `9,404 / 9,404` CRCs matched).
- Added `scripts/mondrian/{build_66.sh,ensure_dual_sig.py,penguin66_ikcfg,penguin17_stock_crcs.json}`.
