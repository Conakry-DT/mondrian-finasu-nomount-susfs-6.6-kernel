#!/usr/bin/env python3
from pathlib import Path

ap = Path("/home/compicat/kernel-6.6/finasu/kernel/manager/apk_sign.c")
txt = ap.read_text()
if "FinaSU-Upstream" not in txt:
    tgt = (
        "static apk_sign_key_t apk_sign_keys[] = {\n"
        "    { FINASU_TRUSTED_SIZE, FINASU_TRUSTED_HASH, APK_SIGN_FLAG_TRUSTED, \"FinaSU\" },"
    )
    rep = (
        tgt
        + "\n    { 0x29c, \"224ad6f3436123ed79588192cba9c8892a93bf9b89c8f734413e02afc627174a\", APK_SIGN_FLAG_TRUSTED, \"FinaSU-Upstream\" },"
    )
    assert tgt in txt, "apk_sign.c target block not found!"
    ap.write_text(txt.replace(tgt, rep, 1))
    print("Applied dual-signature guard to apk_sign.c (0x02e7 + 0x29c)")
else:
    print("Dual-signature guard already present in apk_sign.c")
