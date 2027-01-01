# Changelog

All notable kernel releases for **POCO F5 Pro (`mondrian`) — GKI 6.6.164** (compatible with **Keosh's PenguinOS v17.1 · `2026-12-13` & v17.1.1 · `2026-12-26` A17 Vanilla**).

## [v6.6.164-finasu-v2.3.0-33607] — 2027-01-01

- **Base & ROM Compatibility:** Keosh's PenguinOS v17.1 (`2026-12-13`) & **v17.1.1 (`2026-12-26`)** A17 Vanilla (both ship the identical `6.6.164` `gbd2d34bf0208` stock kernel & KMI) · AOSP `android15-6.6-lts` (`6.6.164`, `807d8c34a74fa`)
- **FinaSU Fork:** [`lsfqxd2006/FinaSU`](https://github.com/lsfqxd2006/FinaSU) updated to [`v2.3.0`](https://github.com/lsfqxd2006/FinaSU/releases/tag/v2.3.0) (`33607`, [`9da6ff6e`](https://github.com/lsfqxd2006/FinaSU/commit/9da6ff6e)) — fixes SELinux policy reads after rule updates (`ebd52ba0`), records Unix timestamps for sulog events (`357eeb0e`), recognizes KriZygisk as a Zygisk provider (`ba335cae`), fills missing install page translations (`59805bd4`), upstream legacy compatibility changes, and `HomeGridLayout.kt` update (`9da6ff6e`)
- **Manager APK:** `FinaSU-Fork_v2.3.0_33607-release.apk` (quad-signature guard `0x0377` + `0x02e8` + `0x02e7` + `0x29c`, FolkZygisk + Sui + `ksud` bundled; upgrades directly in place over `v2.2.3-33587`)
- **NoMount:** synced to latest `dev` CI **`v24`** ([`423ab609`](https://github.com/maxsteeel/nomount/commit/423ab609), `5` commits ahead of `cba19ac9`: retains RCU walk on backed virtual inodes `#162`, skips redundant add-rule invalidation, reduces rule batch & module walk overhead, retries only unresolved symlinks after rule flush)
- **SUSFS:** `v2.4.0` synced to latest CI **`51df29b7`** (`fs/susfs.c` updated with [`aa6ebdc5`](https://gitlab.com/simonpunk/susfs4ksu/-/commit/aa6ebdc5) so root-allowed apps always see sus paths + `susfs_init()` syntax cleanup; `security/selinux/selinuxfs.c` retains `94986ea8` `READ_ONCE`/`WRITE_ONCE` guard).
- **Kernel Compatibility Fixes:**
  - `drivers/kernelsu/feature/path_hide.c`: upstream `#128` SUSFS `sus_path` guard
  - `drivers/interconnect/internal.h`: `#ifdef __GENKSYMS__` compatibility guard (Clang 18 vs stock Clang 23.1.7, `7` `icc_*` CRCs)
- **KMI & On-Device Verification:** `9,404 / 9,404` stock CRCs verified (`0` mismatch, `0` missing); booted and confirmed working on `mondrian` running **PenguinOS v17.1.1 (`2026-12-26`)**.

### SHA256
```
3df0ad6b4ede80361cd84326369ce7d718957c36fecad87f48f92fbbf29661e2  PenguinOS-6.6.164-FinaSU-v2.3.0-33607-9da6ff6e-SUSFS-v2.4.0-51df29b7-NoMount-dev-423ab609-mondrian.zip
b51ba39db69b0b282a531c75478a48726706fa784c218d99e480f7a30c1354bb  FinaSU-Fork_v2.3.0_33607-release.apk
```

---

## [v6.6.164-finasu-v2.2.3-33587] — 2026-12-30

- **Base & ROM Compatibility:** Keosh's PenguinOS v17.1 (`2026-12-13`) & **v17.1.1 (`2026-12-26`)** A17 Vanilla (both ship the identical `6.6.164` `gbd2d34bf0208` stock kernel & KMI) · AOSP `android15-6.6-lts` (`6.6.164`, `807d8c34a74fa`)
- **FinaSU Fork:** [`lsfqxd2006/FinaSU`](https://github.com/lsfqxd2006/FinaSU) updated to [`v2.2.3`](https://github.com/lsfqxd2006/FinaSU/releases/tag/v2.2.3) (`33587`, [`7c743969`](https://github.com/lsfqxd2006/FinaSU/commit/7c743969)) — excludes conflicting path-hiding backend when SUSFS `sus_path` is enabled (`d844aed8`, `#128`), adds `ksud` NoMount v24 multipage transfer support (`4f50b546`), opt-in automatic safe mode after two incomplete boots (`856774bd`), advanced boot patch install options (`385da21c`), and COUI top app bar custom font support (`b044a462`)
- **Manager APK:** `FinaSU-Fork_v2.2.3_33587-release.apk` (quad-signature guard `0x0377` permanent release key + `0x02e8` legacy `v2.2.1` + `0x02e7` legacy `v2.2.0` + `0x29c` upstream, FolkZygisk + Sui + `ksud 2.2.3` bundled — upgrades directly in place over `v2.2.2-33578`)
- **NoMount:** synced to latest `dev` CI **`v24`** ([`cba19ac9`](https://github.com/maxsteeel/nomount/commit/cba19ac9), `18` commits ahead of `76dd5490`: reduced dentry revalidation & lookup hot-path overhead, skip readdir proxy for non-matching UIDs, direct open precomputation, backing ACL/flags forwarding, locked redirected readdir, refreshed virtual inode stat, and `Makefile` `NM_HAS_KSTAT_ATTRIBUTES*` checks)
- **SUSFS:** kernel-side remains on latest CI **`7717325`** ([`94986ea8`](https://gitlab.com/simonpunk/susfs4ksu/-/commit/94986ea8) `READ_ONCE`/`WRITE_ONCE` concurrency guard in `security/selinux/selinuxfs.c`, inline hooks, `KSU_HOOK_TRACEPOINT=n`). Upstream `10_enable_susfs_for_ksu.patch` still carries the `5391c3b` `sighand=NULL` regression on 6.6, which does **not** affect FinaSU because FinaSU preserves its own safe `NEED_BACKPORT_COMPAT` (`has_call_to_spin_lock`) path.
- **Kernel Compatibility Fixes:**
  - `drivers/kernelsu/feature/path_hide.c`: now natively SUSFS-compatible upstream (`#128`)
  - `drivers/interconnect/internal.h`: `#ifdef __GENKSYMS__` compatibility guard (Clang 18 vs stock Clang 23.1.7, `7` `icc_*` CRCs)
- **KMI & On-Device Verification:** `9,404 / 9,404` stock CRCs verified (`0` mismatch, `0` missing); booted and confirmed working on `mondrian` running **PenguinOS v17.1.1 (`2026-12-26`)**.

### SHA256
```
918420968fb46f1d9fa4dbe103c5db86b99b08e453af4900f073f3deb6b0ced4  PenguinOS-6.6.164-FinaSU-v2.2.3-33587-7c743969-SUSFS-v2.4.0-7717325-NoMount-dev-cba19ac9-mondrian.zip
4032cef6368e9034b0238e164ac7d3aec8b6df0234f3a1b34fd3da99079ca32f  FinaSU-Fork_v2.2.3_33587-release.apk
```

---

## [v6.6.164-finasu-v2.2.2-33578] — 2026-12-29

- **Base & ROM Compatibility:** Keosh's PenguinOS v17.1 (`2026-12-13`) & **v17.1.1 (`2026-12-26`)** A17 Vanilla (both ship the identical `6.6.164` `gbd2d34bf0208` stock kernel & KMI) · AOSP `android15-6.6-lts` (`6.6.164`, `807d8c34a74fa`)
- **FinaSU Fork:** [`lsfqxd2006/FinaSU`](https://github.com/lsfqxd2006/FinaSU) updated to `v2.2.2` + latest `master` (`33578`, [`9606bf9f`](https://github.com/lsfqxd2006/FinaSU/commit/9606bf9f)) — preserves original SELinux callbacks across hook rollback (`76c9fb69`), exposes verified Zygisk state to module installers (`28f435b1`), syncs filesystems during soft reboot (`1f797ed8`), enforces `0755` on top-level module directories (`e7d38072`), and updates manager `HomeGridLayout` (`9606bf9f`)
- **Manager APK:** `FinaSU-Fork_v2.2.2_33578-release.apk` (quad-signature guard `0x0377` new permanent release key + `0x02e8` legacy `v2.2.1` + `0x02e7` legacy `v2.2.0` + `0x29c` upstream, FolkZygisk + Sui + `ksud 2.2.2` bundled)
- **NoMount:** synced to latest `dev` CI **`v2.4.1`** ([`76dd5490`](https://github.com/maxsteeel/nomount/commit/76dd5490), includes `f7884985` immutable superblock stat from virtual inode, no metamodule required)
- **SUSFS:** kernel-side synced to latest CI **`7717325`** ([`94986ea8`](https://gitlab.com/simonpunk/susfs4ksu/-/commit/94986ea8), adds `READ_ONCE`/`WRITE_ONCE` concurrency guard in `security/selinux/selinuxfs.c`; `fs/susfs.c` and headers unchanged from `0834560`). Upstream `10_enable_susfs_for_ksu.patch` still carries the `5391c3b` `sighand=NULL` regression on 6.6, which does **not** affect FinaSU because FinaSU preserves its own runtime `NEED_BACKPORT_COMPAT` (`has_call_to_spin_lock`) check in `drivers/kernelsu/policy/app_profile.c`.
- **Kernel Compatibility Fixes:**
  - `drivers/kernelsu/feature/path_hide.c`: SUSFS 1-arg `susfs_is_inode_sus_path(inode)` ABI guard preserved
  - `drivers/interconnect/internal.h`: `#ifdef __GENKSYMS__` compatibility guard (Clang 18 vs stock Clang 23.1.7, `7` `icc_*` CRCs)
- **KMI & On-Device Verification:** `9,404 / 9,404` stock CRCs verified (`0` mismatch, `0` missing); booted and confirmed working on `mondrian` running **PenguinOS v17.1.1 (`2026-12-26`)** (`388` modules loaded, `ksud 2.2.2 (uapi: 7)`, SUSFS `v2.4.0` builtin, NoMount `v2.4.1` active).

> Note: A new permanent release keystore (`0x0377`) was provisioned and backed up across local + cloud storage. Because `0x0377`, `0x02e8` (`v2.2.1`), `0x02e7` (`v2.2.0`), and `0x29c` (upstream) are all trusted in `apk_sign.c`, existing `v2.2.1` manager installs keep root immediately after flashing the AK3 zip. Moving to `FinaSU-Fork_v2.2.2_33578-release.apk` is a one-time clean reinstall (backup allowlist → uninstall `v2.2.1` → install `v2.2.2` → restore allowlist); subsequent releases signed with `0x0377` will upgrade directly in place.

### SHA256
```
a9316b08e1f1703699b066e0c532519b5f9279e5ef57663028d9026210f9d4d7  PenguinOS-6.6.164-FinaSU-v2.2.2-33578-9606bf9f-SUSFS-v2.4.0-7717325-NoMount-v2.4.1-76dd5490-mondrian.zip
5119e854b56fa015a93ea6d37ce1071c24037334eeba325eea4a0b6280ba9f20  FinaSU-Fork_v2.2.2_33578-release.apk
```

---

## [v6.6.164-finasu-v2.2.1-33572] — 2026-12-28

- **Base & ROM Compatibility:** Keosh's PenguinOS v17.1 (`2026-12-13`) & **v17.1.1 (`2026-12-26`)** A17 Vanilla (both ship the identical `6.6.164` `gbd2d34bf0208` stock kernel & KMI) · AOSP `android15-6.6-lts` (`6.6.164`, `807d8c34a74fa`)
- **FinaSU Fork:** [`lsfqxd2006/FinaSU`](https://github.com/lsfqxd2006/FinaSU) updated to latest release `v2.2.1` (`33572`, [`40d8b99a`](https://github.com/lsfqxd2006/FinaSU/commit/40d8b99a)) — parses context and access once in SELinux hide (`1da3052f`), restores locking when opening the SELinux status file (`2a9ffa36`), recognizes NekoZygisk (`4cf2a460`), and fixes WebUI insets/large callback payloads/bridge lifetime (`f9e4dc97`, `c5e9229b`, `fd6589d0`)
- **Manager APK:** `FinaSU-Fork_v2.2.1_33572-release.apk` (triple-signature guard `0x02e8` new + `0x02e7` legacy `v2.2.0` + `0x29c` upstream, FolkZygisk + Sui + `ksud 2.2.1` bundled)
- **NoMount:** synced to latest `dev` CI [`d3eb2c9a`](https://github.com/maxsteeel/nomount/commit/d3eb2c9a) (`17` commits ahead of `cd1cc93`: `#147` fresh virtual size/seek, `#150` boot version log, `#151` readdir dedupe, `#153` UID gating/readdir lifetime fixes, per-file readdir cursor cookies, `#154` bloom-skip child lookup)
- **SUSFS:** intentionally kept on the latest working CI commit [`0834560`](https://gitlab.com/simonpunk/susfs4ksu/-/commit/0834560) (`v2.4.0`, inline hooks, `KSU_HOOK_TRACEPOINT=n`). Upstream CI `07b2a144` (`2026-12-24`) still carries the `5391c3b` `fake->flags |= PF_EXITING; fake->sighand = NULL;` regression in `disable_seccomp()`, causing an immediate NULL pointer dereference in `seccomp_filter_release()` on `android15-6.6`.
- **Kernel Compatibility Fixes:**
  - `drivers/kernelsu/feature/path_hide.c`: SUSFS `0834560` 1-arg `susfs_is_inode_sus_path(inode)` ABI guard preserved
  - `drivers/interconnect/internal.h`: `#ifdef __GENKSYMS__` compatibility guard (Clang 18 vs stock Clang 23.1.7, `7` `icc_*` CRCs)
- **KMI & On-Device Verification:** `9,404 / 9,404` stock CRCs verified (`0` mismatch, `0` missing); booted and confirmed working on `mondrian` on both **PenguinOS v17.1 (`2026-12-13`)** and **PenguinOS v17.1.1 (`2026-12-26`)** (`388` modules loaded, `ksud 2.2.1 (uapi: 7)`, SUSFS `v2.4.0` builtin `failures: {}`, NoMount active).

> Note: The previous `0x02e7` local keystore was replaced by a new release keystore (`0x02e8`). Because `0x02e8`, `0x02e7`, and `0x29c` are all trusted in `apk_sign.c`, existing `v2.2.0` manager installs keep root immediately after flashing the AK3 zip. Moving to `FinaSU-Fork_v2.2.1_33572-release.apk` is a one-time clean reinstall (backup allowlist → uninstall `v2.2.0` → install `v2.2.1` → restore allowlist).

### SHA256
```
45ef4f8033438209f5d004c99b52725aff8e9613ea686e202acca7e2e56f7f82  PenguinOS-6.6.164-FinaSU-v2.2.1-33572-40d8b99a-SUSFS-v2.4.0-0834560-NoMount-d3eb2c9a-mondrian.zip
3bb7fcc16d8a195a72960a3c871d942eab48d568f9660b5675e169cbf2c8a35c  FinaSU-Fork_v2.2.1_33572-release.apk
```

---

## [v6.6.164-finasu-v2.2.0-33565] — 2026-12-25

- **Base:** Keosh's PenguinOS v17.1 A17 Vanilla (`2026-12-13`) · AOSP `android15-6.6-lts` (`6.6.164`, `807d8c34a74fa`)
- **FinaSU Fork:** [`lsfqxd2006/FinaSU`](https://github.com/lsfqxd2006/FinaSU) updated to latest CI `v2.2.0` (`33565`, [`50e15691`](https://github.com/lsfqxd2006/FinaSU/commit/50e15691)) — adds independent path hiding with SUSFS priority (`d98db124`), path UID filtering (`00294f5b`), kernel-version-based `MO=` selection (`e46eba62`), Sui stability backports (`9e479e6c`), `ksud` startup/SUSFS kstat mount retry fixes (`2d821835`, `feaa74ea`), and manager in-app updates (`96196ea6`)
- **Manager APK:** `FinaSU-Fork_v2.2.0_33565-release.apk` (multi-signature guard `0x02e7` + `0x29c` + `0x02cc`, FolkZygisk + Sui + `ksud 2.2.0` bundled; direct upgrade over `v2.1.1 / 33555`)
- **NoMount:** synced at latest CI [`cd1cc93`](https://github.com/maxsteeel/nomount/commit/cd1cc931bafe07aafa42a5836fcaef0175a9d05a) (`#148` tmpfs direct path exclusion, no metamodule required)
- **SUSFS:** intentionally kept on the latest working CI commit [`0834560`](https://gitlab.com/simonpunk/susfs4ksu/-/commit/0834560) (`v2.4.0`, inline hooks, `KSU_HOOK_TRACEPOINT=n`). Upstream commit `5391c3b` — still unchanged in latest CI `07b2a14` (`2026-12-24`) — unconditionally sets `fake->flags |= PF_EXITING` and `fake->sighand = NULL` in `disable_seccomp()`, causing an immediate NULL pointer dereference in `seccomp_filter_release()` on `android15-6.6`.
- **Kernel Compatibility Fixes:**
  - `drivers/kernelsu/feature/path_hide.c`: adapted `ph_preserved_dirent_filter()` to SUSFS `0834560` ABI (1-arg `susfs_is_inode_sus_path(inode)` signature & guarded absent `susfs_is_fuse_dirent_sus_path`)
  - `drivers/interconnect/internal.h`: `#ifdef __GENKSYMS__` compatibility guard (Clang 18 vs stock Clang 23.1.7, `7` `icc_*` CRCs)
- **KMI Verification:** `9,404 / 9,404` stock PenguinOS 17.1 CRCs verified (`0` mismatch, `0` missing).

### SHA256
```
cde2fbccf830bd81732ce51478d0a49f7b6fe82f10ddd586483d66f09d479bf9  PenguinOS-6.6.164-FinaSU-v2.2.0-33565-50e15691-SUSFS-v2.4.0-0834560-NoMount-cd1cc93-mondrian.zip
9bf50c6be17554ba8f9c4455292ce1c4cbdf3f45d362c1821ff3bbea6a07324f  FinaSU-Fork_v2.2.0_33565-release.apk
```

---

## [v6.6.164-finasu-v2.1.1-33555] — 2026-12-22

- **Base:** Keosh's PenguinOS v17.1 A17 Vanilla (`2026-12-13`) · AOSP `android15-6.6-lts` (`6.6.164`, `807d8c34a74fa`)
- **FinaSU Fork:** [`lsfqxd2006/FinaSU`](https://github.com/lsfqxd2006/FinaSU) updated to latest CI `v2.1.1` (`33555`, [`214166b5`](https://github.com/lsfqxd2006/FinaSU/commit/214166b5)) — restores upstream `CHECK_FASTBOOTD` / `UID_POLICY` ioctl numbers in `uapi/supercall.h`
- **Manager APK:** `FinaSU-Fork_v2.1.1_33555-release.apk` (dual-signature guard `0x02e7` + `0x29c`, FolkZygisk + Sui + `ksud 2.1.1` bundled)
- **NoMount:** synced at latest CI [`cd1cc93`](https://github.com/maxsteeel/nomount/commit/cd1cc931bafe07aafa42a5836fcaef0175a9d05a) (`#148` tmpfs direct path exclusion, no metamodule required)
- **SUSFS:** intentionally kept on the latest working CI commit [`0834560`](https://gitlab.com/simonpunk/susfs4ksu/-/commit/0834560) (`v2.4.0`, inline hooks, `KSU_HOOK_TRACEPOINT=n`). The newer upstream CI commit `5391c3b` unconditionally sets both `fake->flags |= PF_EXITING` and `fake->sighand = NULL` in `disable_seccomp()`, bypassing FinaSU's `NEED_BACKPORT_COMPAT` (`has_call_to_spin_lock`) guard and causing an immediate kernel NULL pointer dereference (`spin_lock_irq(&tsk->sighand->siglock)`) in `seccomp_filter_release()` on `android15-6.6` upon the first non-root `su` request after unlock. Keeping `0834560` preserves full stability with zero missing kernel-side SUSFS features.
- **KMI & On-Device Verification:** `9,404 / 9,404` stock PenguinOS 17.1 CRCs verified (`0` mismatch, `0` missing); boot, unlock, root grants, and `ksud 2.1.1 (uapi: 7)` verified on `mondrian`.
- **AnyKernel3:** `anykernel.sh` banner text synced to `v2.1.1 (214166b5)` / `0834560` / `cd1cc93`.

### SHA256
```
76efcee2764ca8b70cd5aef4764325fb8393e250bd1ee2fdad5d9789a7dd3aa3  PenguinOS-6.6.164-FinaSU-v2.1.1-33555-214166b5-SUSFS-v2.4.0-0834560-NoMount-cd1cc93-mondrian.zip
adbaef0bec1e31fe22f2a219181eec873c0c4d403b64e041a9b91aef29de8d51  FinaSU-Fork_v2.1.1_33555-release.apk
```

---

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
