#!/usr/bin/env bash
set -euo pipefail

export PATH="$HOME/kernel-6.6/clang-r510928/bin:$PATH"
SRC="$HOME/kernel-6.6/src"
OUT="$HOME/kernel-6.6/out"
mkdir -p "$OUT"
cd "$SRC"

# === Permanent FinaSU Quad-Signature Guard (0x0377 + 0x02e8 + 0x02e7 + 0x29c) ===
export KSU_EXPECTED_SIZE2="${KSU_EXPECTED_SIZE2:-0x0377}"
export KSU_EXPECTED_HASH2="${KSU_EXPECTED_HASH2:-d6d2bc48d107a283a7e93cc1a7e439e87b023452c299f07ea731e3ba52074653}"
export KSU_SECOND_SIGNATURE_RELEASE="${KSU_SECOND_SIGNATURE_RELEASE:-1}"
python3 "$HOME/kernel-6.6/ensure_dual_sig.py"


# Prevent -dirty or + suffix on UTS_RELEASE
: > "$SRC/.scmversion"

cp -f "$HOME/kernel-6.6/penguin66_ikcfg" "$OUT/.config"

./scripts/config --file "$OUT/.config" \
  --set-str LOCALVERSION "-android15-8-4k" \
  --disable LOCALVERSION_AUTO \
  --enable KSU \
  --enable KSU_HOOK_SUSFS_INLINE \
  --disable KSU_HOOK_TRACEPOINT \
  --enable KSU_DYNAMIC_MANAGER \
  --enable KSU_SUSFS \
  --enable KSU_SUSFS_SUS_PATH \
  --enable KSU_SUSFS_SUS_MOUNT \
  --enable KSU_SUSFS_SUS_KSTAT \
  --enable KSU_SUSFS_SPOOF_UNAME \
  --enable KSU_SUSFS_ENABLE_LOG \
  --enable KSU_SUSFS_HIDE_KSU_SUSFS_SYMBOLS \
  --enable KSU_SUSFS_SPOOF_CMDLINE_OR_BOOTCONFIG \
  --enable KSU_SUSFS_OPEN_REDIRECT \
  --enable KSU_SUSFS_SUS_MAP \
  --enable KSU_SUSFS_PRIORITY_UID_FILTER \
  --enable NOMOUNT \
  --set-str SYSTEM_TRUSTED_KEYS "" \
  --set-str SYSTEM_REVOCATION_KEYS ""

# If CONFIG_MODULE_SIG_KEY points to a missing file, allow kernel build to auto-generate certs/signing_key.pem
MAKE_ARGS=(
  -j"$(nproc)"
  O="$OUT"
  ARCH=arm64
  LLVM=1
  LLVM_IAS=1
  LOCALVERSION=""
)

make "${MAKE_ARGS[@]}" olddefconfig
echo "=== Verified key config flags ==="
grep -E "^CONFIG_(LOCALVERSION|KSU|NOMOUNT|MODVERSIONS|CFI_CLANG|LTO)" "$OUT/.config" | head -n 30

echo "=== Building Image + modules (16 cores) ==="
make "${MAKE_ARGS[@]}" Image modules

echo "=== Build SUCCESS! Kernel release ==="
cat "$OUT/include/config/kernel.release"
ls -lh "$OUT/arch/arm64/boot/Image" "$OUT/Module.symvers"

echo "=== KMI CRC Check against PenguinOS 17.1 stock boot.img (ALL 9404 symbols) ==="
python3 - << "PYEOF"
import json, sys
req = json.load(open("/home/compicat/kernel-6.6/penguin17_stock_crcs.json"))
built = {}
with open("/home/compicat/kernel-6.6/out/Module.symvers") as f:
    for line in f:
        p = line.strip().split("	")
        if len(p) >= 2:
            built[p[1]] = p[0].lower()

missing = []
mismatch = []
matched = 0
for sym, crc in req["symbols"].items():
    bc = built.get(sym)
    if bc is None:
        missing.append(sym)
    elif int(bc, 16) != int(crc, 16):
        mismatch.append((sym, crc, bc))
    else:
        matched += 1

print(f"Matched: {matched}/{len(req['symbols'])} | Mismatch: {len(mismatch)} | Missing: {len(missing)}")
for k in ["module_layout", "icc_set_bw", "of_icc_get", "devm_of_icc_get", "icc_enable", "icc_disable", "icc_put", "icc_set_tag"]:
    print(f"  {k:18s} stock={req['symbols'].get(k)} built={built.get(k)}")
if mismatch:
    print("MISMATCHES:")
    for sym, c1, c2 in mismatch[:25]:
        print(f"  {sym}: stock={c1} built={c2}")
    sys.exit(1)
if missing:
    print("MISSING:", missing[:25])
    sys.exit(1)
PYEOF
