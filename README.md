# mondrian-finasu-nomount-susfs-6.6-kernel

Full GKI 6.6.164 kernel source tree for **POCO F5 Pro (`mondrian`)** running **PenguinOS 17.1**, pre-integrated with:

- **Kernel Base:** AOSP `android15-6.6-lts` (`6.6.164`, commit `807d8c34a74fa`)
- **Root Solution:** `lsfqxd2006/FinaSU` (`v2.0.6-9ff4f794` in snapshot source; latest prebuilt release `v2.1.0-33553-9adcdccc`) with dual-signature guard (`0x02e7` + `0x29c`)
- **SUSFS:** `v2.4.0` (`0834560`, inline hooks, `KSU_HOOK_TRACEPOINT=n`)
- **NoMount:** `v2.4.0` (`950d2ca` in snapshot source; latest prebuilt release `cd1cc93`)
- **KMI CRC Compatibility:** `#ifdef __GENKSYMS__` guard in `drivers/interconnect/internal.h` preserving all 7 `icc_*` CRCs across Clang 18 vs stock Clang 23.1.7 (`9,404 / 9,404` symbols matched)

## Repository Layout

- Root tree: complete self-contained Linux `6.6.164` source with `drivers/kernelsu/` (FinaSU) and `fs/nomount/` (NoMount) materialized directly in-tree.
- `scripts/mondrian/`:
  - `build_66.sh` — GKI build script with automated 9,404-symbol KMI CRC check
  - `ensure_dual_sig.py` — FinaSU dual-signature guard (`0x02e7` + `0x29c`)
  - `penguin66_ikcfg` — base PenguinOS 17.1 6.6 kernel config
  - `penguin17_stock_crcs.json` — stock CRC manifest for verification

## Safety & Licensing

- Licensed under **GPLv2** (Linux kernel).
- Private signing keystores are **never** stored in this repository.
- Always flash via AnyKernel3 zip in recovery (e.g. OrangeFox). Do **not** flash raw ramdisk-less images to `mondrian`.

> A richer cover README, feature badges, and installation guide will be added shortly.
