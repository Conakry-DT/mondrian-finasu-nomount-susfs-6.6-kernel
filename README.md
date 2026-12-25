<div align="center">

<img src="banner.webp" alt="Mondrian 6.6 GKI — FinaSU + SUSFS + NoMount" width="100%">

# Mondrian 6.6 GKI — FinaSU + SUSFS + NoMount

**POCO F5 Pro / Redmi K60** · `mondrian` · Snapdragon 8+ Gen 1 · **PenguinOS 17.1 (A17 · 2026-12-13)**

**Maintainer:** [Conakry-DT](https://github.com/Conakry-DT) · **[Download releases](../../releases)**

</div>

---

> [!NOTE]
> **This repository is a complete, self-contained AOSP GKI `6.6.164` kernel tree for `mondrian`**, built on top of **[Keosh's](https://github.com/keosh1) PenguinOS v17.1 (Android 17, Vanilla, Kernel 6.6 — build date `2026-12-13`)** stock boot baseline (`penguin66_ikcfg` + `9,404` stock vendor/KMI symbol CRCs):
>
> - **FinaSU Fork — [`lsfqxd2006/FinaSU`](https://github.com/lsfqxd2006/FinaSU)** *(important: this build uses the **`lsfqxd2006`** fork, **not** upstream `LyraVoid/FinaSU`)* — integrated in `drivers/kernelsu/` at commit [`50e15691`](https://github.com/lsfqxd2006/FinaSU/commit/50e15691) (`v2.2.0`, build `33565`, with `feature/path_hide.c` adapted to the SUSFS `0834560` 1-arg ABI). Built with **SUSFS inline hooks** (`CONFIG_KSU_HOOK_SUSFS_INLINE=y`, `CONFIG_KSU_HOOK_TRACEPOINT=n`) and a **multi-signature guard** (`ensure_dual_sig.py`: `0x02e7` local release slot + `0x29c` upstream FinaSU slot + `0x02cc` LyraVoid v2.2.0 slot). Use the matching **`FinaSU-Fork_v2.2.0_33565-release.apk`** attached in Releases.
> - **SUSFS v2.4.0** from **[`simonpunk/susfs4ksu`](https://gitlab.com/simonpunk/susfs4ksu)** ([`0834560`](https://gitlab.com/simonpunk/susfs4ksu/-/commit/0834560), intentionally pinned before broken `5391c3b` / `07b2a14` `seccomp_filter_release` regression on 6.6): `SUS_PATH`, `SUS_MOUNT`, `SUS_KSTAT`, `SPOOF_UNAME`, `SPOOF_CMDLINE_OR_BOOTCONFIG`, `OPEN_REDIRECT`, `SUS_MAP`, `HIDE_KSU_SUSFS_SYMBOLS`, and `PRIORITY_UID_FILTER`.
> - **NoMount v2.4.0** from **[`maxsteeel/nomount`](https://github.com/maxsteeel/nomount)** built in (`fs/nomount/`) at commit [`cd1cc93`](https://github.com/maxsteeel/nomount/commit/cd1cc931bafe07aafa42a5836fcaef0175a9d05a) (includes tmpfs direct path exclusion `#148`), enabling kernel-native module mounting without a separate metamodule.
> - **Clang 18 / Clang 23.1.7 KMI CRC Compatibility:** Stock PenguinOS 17.1 ships a kernel built with **Clang 23.1.7** (`CONFIG_CC_HAS_COUNTED_BY=y`). A targeted `#ifdef __GENKSYMS__` guard in `drivers/interconnect/internal.h` keeps all **7 `icc_*` symbol CRCs** identical when compiled with AOSP Clang 18 (`r510928`), verified **`9,404 / 9,404` matched** against stock CRCs before packaging.
>
> This is **not** based on Equinox (5.10). It starts directly from Keosh's PenguinOS 17.1 `6.6` stock boot baseline and AOSP `android15-6.6-lts`.

---

## Current Build

| Component | Current |
|:--|:--|
| **Kernel** | `6.6.164-android15-8-4k` (AOSP `android15-6.6-lts` · `807d8c34a74fa`) |
| **ROM Baseline** | **[Keosh's](https://github.com/keosh1) PenguinOS v17.1 A17 Vanilla (Kernel 6.6 · `2026-12-13`)** |
| **Root (Fork)** | **[`lsfqxd2006/FinaSU`](https://github.com/lsfqxd2006/FinaSU)** · `v2.2.0` (`33565`, [`50e15691`](https://github.com/lsfqxd2006/FinaSU/commit/50e15691)) |
| **Manager APK** | `FinaSU-Fork_v2.2.0_33565-release.apk` (attached in Releases) |
| **Hook Backend** | SUSFS Inline (`KSU_HOOK_SUSFS_INLINE=y`, `KSU_HOOK_TRACEPOINT=n`) |
| **SUSFS** | `v2.4.0` ([`0834560`](https://gitlab.com/simonpunk/susfs4ksu/-/commit/0834560) — latest working on 6.6) |
| **NoMount** | `v2.4.0` built in ([`cd1cc93`](https://github.com/maxsteeel/nomount/commit/cd1cc931bafe07aafa42a5836fcaef0175a9d05a)) |
| **Toolchain** | AOSP Clang 18 (`clang-r510928`) · `LLVM=1 LLVM_IAS=1` |
| **KMI Verification** | `9,404 / 9,404` CRCs matched (`0` mismatch, `0` missing) |
| **Packaging** | AnyKernel3 (`mondrian` / `mondrianin`, A/B slot-aware) |

---

## Features

| Group | Included |
|:--|:--|
| **Root & Hiding** | [`lsfqxd2006/FinaSU`](https://github.com/lsfqxd2006/FinaSU) · SUSFS v2.4.0 inline hooks · `HIDE_KSU_SUSFS_SYMBOLS` · `PRIORITY_UID_FILTER` |
| **Mounting** | Built-in [`maxsteeel/nomount`](https://github.com/maxsteeel/nomount) v2.4.0 (`fs/nomount/`) — no metamodule required |
| **KMI Safety** | `drivers/interconnect/internal.h` `__GENKSYMS__` guard · automated 9,404-symbol CRC check |
| **Manager Trust** | Multi-signature guard (`ensure_dual_sig.py`: `0x02e7` + `0x29c` + `0x02cc`) · **no keystores in repo** |
| **Reproducibility** | Full self-contained Linux `6.6.164` source + `scripts/mondrian/` build tooling |

---

## Flashing

> [!WARNING]
> Always back up your current `boot` partition first. **Do not** flash raw ramdisk-less images on `mondrian`.

1. Download the latest AnyKernel3 `.zip`, matching `FinaSU-Fork_*.apk`, and `SHA256SUMS.txt` from **[Releases](../../releases)**.
2. Verify the SHA-256 checksum.
3. Boot into recovery (original ROM AOSP recovery recommended) and flash the `.zip` directly (automatically detects active `_a` / `_b` slot).
4. Reboot and install/update the matching **FinaSU Fork** manager APK.

---

## Building from Source

```bash
scripts/mondrian/build_66.sh
```

The build script applies `ensure_dual_sig.py`, configures `penguin66_ikcfg` with FinaSU + SUSFS + NoMount flags, builds `Image` and `modules`, and verifies all **9,404** stock CRCs against `scripts/mondrian/penguin17_stock_crcs.json`.

---

## Credits

- **[Keosh (`keosh1`)](https://github.com/keosh1)** — PenguinOS v17.1 (`2026-12-13`) `6.6` ROM & stock boot baseline
- **[`lsfqxd2006/FinaSU`](https://github.com/lsfqxd2006/FinaSU)** (fork used here) & **[KernelSU](https://github.com/tiann/KernelSU)**
- **[`simonpunk/susfs4ksu`](https://gitlab.com/simonpunk/susfs4ksu)** — SUSFS v2.4.0
- **[`maxsteeel/nomount`](https://github.com/maxsteeel/nomount)** — NoMount v2.4.0
- Layout inspiration: [Equinox FinaSU Edition](https://github.com/nanairo8890/Equinox-Kernel-sm8450-FinaSU-Edition)
- Licensed under **GPLv2**.

