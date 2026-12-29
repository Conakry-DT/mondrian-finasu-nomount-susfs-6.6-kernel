#!/usr/bin/env python3
from pathlib import Path

ap = Path("/home/compicat/kernel-6.6/finasu/kernel/manager/apk_sign.c")
txt = ap.read_text()
tgt = (
    "static apk_sign_key_t apk_sign_keys[] = {\n"
    "    { FINASU_TRUSTED_SIZE, FINASU_TRUSTED_HASH, APK_SIGN_FLAG_TRUSTED, \"FinaSU\" },"
)
assert tgt in txt, "apk_sign.c target block not found!"
if "FinaSU-Legacy-v221" not in txt:
    rep = (
        tgt
        + "\n    { 0x02e8, \"0aa5c2faca52ee14b103f1955e1500cb1041b0faf65da828e2c25e4a75ee4707\", APK_SIGN_FLAG_TRUSTED, \"FinaSU-Legacy-v221\" },"
        + "\n    { 0x02e7, \"6cda8ccf5a45d45697f9149dc387a53d47c06485c225e5a001bab85e5463787b\", APK_SIGN_FLAG_TRUSTED, \"FinaSU-Legacy-v220\" },"
        + "\n    { 0x29c, \"224ad6f3436123ed79588192cba9c8892a93bf9b89c8f734413e02afc627174a\", APK_SIGN_FLAG_TRUSTED, \"FinaSU-Upstream\" },"
    )
    ap.write_text(txt.replace(tgt, rep, 1))
    print("Applied quad-signature guard to apk_sign.c (0x0377 new + 0x02e8 v221 + 0x02e7 v220 + 0x29c upstream)")
else:
    print("Quad-signature guard already present in apk_sign.c")
