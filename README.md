<div align="center">

<img src="banner.webp" alt="Mondrian 6.6 GKI — FinaSU + SUSFS + NoMount" width="100%">

# Mondrian 6.6 GKI — FinaSU + SUSFS + NoMount

**POCO F5 Pro / Redmi K60** · `mondrian` · Snapdragon 8+ Gen 1 · **PenguinOS 17.1 / 17.1.1 (A17 · `2026-12-13` & `2026-12-26`)**

**Maintainer:** [Conakry-DT](https://github.com/Conakry-DT) · **[Download releases](../../releases)**

</div>

---

> [!NOTE]
> **This repository is a complete, self-contained AOSP GKI `6.6.164` kernel tree for `mondrian`**, built on top of **[Keosh's](https://github.com/keosh1) PenguinOS v17.1 (`2026-12-13`) & v17.1.1 (`2026-12-26`) (Android 17, Vanilla, Kernel 6.6)** stock boot baseline (`penguin66_ikcfg` + `9,404` stock vendor/KMI symbol CRCs; v17.1.1 retains the identical `6.6.164` `gbd2d34bf0208` stock kernel & KMI):
>
> - **FinaSU Fork — [`lsfqxd2006/FinaSU`](https://github.com/lsfqxd2006/FinaSU)** *(important: this build uses the **`lsfqxd2006`** fork, **not** upstream `LyraVoid/FinaSU`)* — integrated in `drivers/kernelsu/` at release [`v2.3.0`](https://github.com/lsfqxd2006/FinaSU/releases/tag/v2.3.0) (`33607`, [`9da6ff6e`](https://github.com/lsfqxd2006/FinaSU/commit/9da6ff6e), with upstream `#128` `path_hide.c` SUSFS compatibility and `ksud` NoMount v24 multipage support). Built with **SUSFS inline hooks** (`CONFIG_KSU_HOOK_SUSFS_INLINE=y`, `CONFIG_KSU_HOOK_TRACEPOINT=n`) and a **quad-signature guard** (`ensure_dual_sig.py`: `0x0377` new local release slot + `0x02e8` legacy `v2.2.1` + `0x02e7` legacy `v2.2.0` + `0x29c` upstream FinaSU slot). Use the matching **`FinaSU-Fork_v2.3.0_33607-release.apk`** attached in Releases.
> - **SUSFS v2.4.0** from **[`simonpunk/susfs4ksu`](https://gitlab.com/simonpunk/susfs4ksu)** ([`51df29b7`](https://gitlab.com/simonpunk/susfs4ksu/-/commit/51df29b7) kernel-side sync including `94986ea8` `selinuxfs.c` `READ_ONCE`/`WRITE_ONCE` fix; FinaSU preserves its own safe `NEED_BACKPORT_COMPAT` `disable_seccomp()` check rather than upstream `10_enable_susfs_for_ksu.patch` `5391c3b`): `SUS_PATH`, `SUS_MOUNT`, `SUS_KSTAT`, `SPOOF_UNAME`, `SPOOF_CMDLINE_OR_BOOTCONFIG`, `OPEN_REDIRECT`, `SUS_MAP`, `HIDE_KSU_SUSFS_SYMBOLS`, and `PRIORITY_UID_FILTER`.
> - **NoMount v24 (`dev` CI)** from **[`maxsteeel/nomount`](https://github.com/maxsteeel/nomount)** built in (`fs/nomount/`) at commit [`423ab609`](https://github.com/maxsteeel/nomount/commit/423ab609) (`18` VFS/lookup/readdir/ACL/dentry optimizations & fixes ahead of `76dd5490`, matched with FinaSU v2.3.0 `ksud` v24), enabling kernel-native module mounting without a separate metamodule.
> - **Clang 18 / Clang 23.1.7 KMI CRC Compatibility:** Stock PenguinOS 17.1 / 17.1.1 ships a kernel built with **Clang 23.1.7** (`CONFIG_CC_HAS_COUNTED_BY=y`). A targeted `#ifdef __GENKSYMS__` guard in `drivers/interconnect/internal.h` keeps all **7 `icc_*` symbol CRCs** identical when compiled with AOSP Clang 18 (`r510928`), verified **`9,404 / 9,404` matched** against stock CRCs before packaging.
>
> This is **not** based on Equinox (5.10). It starts directly from Keosh's PenguinOS 17.1 / 17.1.1 `6.6` stock boot baseline and AOSP `android15-6.6-lts`.

---

## Current Build

| Component | Current |
|:--|:--|
| **Kernel** | `6.6.164-android15-8-4k` (AOSP `android15-6.6-lts` · `807d8c34a74fa`) |
| **ROM Compatibility** | **[Keosh's](https://github.com/keosh1) PenguinOS v17.1 (`2026-12-13`) & v17.1.1 (`2026-12-26`) A17 Vanilla (Kernel 6.6)** |
| **Root (Fork)** | **[`lsfqxd2006/FinaSU`](https://github.com/lsfqxd2006/FinaSU)** · `v2.3.0` (`33607`, [`9da6ff6e`](https://github.com/lsfqxd2006/FinaSU/commit/9da6ff6e)) |
| **Manager APK** | `FinaSU-Fork_v2.3.0_33607-release.apk` (attached in Releases) |
| **Hook Backend** | SUSFS Inline (`KSU_HOOK_SUSFS_INLINE=y`, `KSU_HOOK_TRACEPOINT=n`) |
| **SUSFS** | `v2.4.0` ([`51df29b7`](https://gitlab.com/simonpunk/susfs4ksu/-/commit/51df29b7) kernel-side + FinaSU `NEED_BACKPORT_COMPAT`) |
| **NoMount** | `v24` `dev` CI built in ([`423ab609`](https://github.com/maxsteeel/nomount/commit/423ab609)) |
| **Toolchain** | AOSP Clang 18 (`clang-r510928`) · `LLVM=1 LLVM_IAS=1` |
| **KMI Verification** | `9,404 / 9,404` CRCs matched (`0` mismatch, `0` missing) |
| **Packaging** | AnyKernel3 (`mondrian` / `mondrianin`, A/B slot-aware) |

---

## Features

| Group | Included |
|:--|:--|
| **Root & Hiding** | [`lsfqxd2006/FinaSU`](https://github.com/lsfqxd2006/FinaSU) · SUSFS v2.4.0 inline hooks · `HIDE_KSU_SUSFS_SYMBOLS` · `PRIORITY_UID_FILTER` |
| **Mounting** | Built-in [`maxsteeel/nomount`](https://github.com/maxsteeel/nomount) v24 `dev` CI (`fs/nomount/`) — no metamodule required |
| **KMI Safety** | `drivers/interconnect/internal.h` `__GENKSYMS__` guard · automated 9,404-symbol CRC check |
| **Manager Trust** | Quad-signature guard (`ensure_dual_sig.py`: `0x0377` + `0x02e8` + `0x02e7` + `0x29c`) · **no keystores in repo** |
| **Reproducibility** | Full self-contained Linux `6.6.164` source + `scripts/mondrian/` build tooling |

---

## Flashing

> [!WARNING]
> Always back up your current `boot` partition first. **Do not** flash raw ramdisk-less images on `mondrian`.

1. Download the latest AnyKernel3 `.zip` and matching `FinaSU-Fork_*.apk` from **[Releases](../../releases)**.
2. Verify the SHA-256 checksums listed in the release notes.
3. Boot into recovery (original ROM AOSP recovery or OrangeFox `R12.0_2-Beta` recommended) and flash the `.zip` directly (automatically detects active `_a` / `_b` slot).
4. Reboot and install/update the matching **FinaSU Fork** manager APK.

---

## Building from Source

```bash
scripts/mondrian/build_66.sh
```

The build script applies `ensure_dual_sig.py`, configures `penguin66_ikcfg` with FinaSU + SUSFS + NoMount flags, builds `Image` and `modules`, and verifies all **9,404** stock CRCs against `scripts/mondrian/penguin17_stock_crcs.json`.

---

## Credits

- **[Keosh (`keosh1`)](https://github.com/keosh1)** — PenguinOS v17.1 / v17.1.1 (`2026-12-13` & `2026-12-26`) `6.6` ROM & stock boot baseline
- **[`lsfqxd2006/FinaSU`](https://github.com/lsfqxd2006/FinaSU)** (fork used here) & **[KernelSU](https://github.com/tiann/KernelSU)**
- **[`simonpunk/susfs4ksu`](https://gitlab.com/simonpunk/susfs4ksu)** — SUSFS v2.4.0
- **[`maxsteeel/nomount`](https://github.com/maxsteeel/nomount)** — NoMount v24
- Layout inspiration: [Equinox FinaSU Edition](https://github.com/nanairo8890/Equinox-Kernel-sm8450-FinaSU-Edition)
- Licensed under **GPLv2**.

