#!/usr/bin/env python3
"""Replace old-style drawer icons beside folders with the GlowIcons drawer icon.

Usage: apply-glow-drawers.py ROOT GLOW_ICON BACKUP_TAR [--apply] [--max-size BYTES]
Dry run by default. Only replaces NAME.info when directory NAME exists next to it
and the icon is a drawer (type 2) no larger than --max-size (default 2000 bytes,
which covers the old 4-colour style; use 20000 to include the large generic ones).
"""
import os, sys, tarfile, shutil

root, glow, backup = sys.argv[1:4]
apply = "--apply" in sys.argv
max_size = int(sys.argv[sys.argv.index("--max-size") + 1]) if "--max-size" in sys.argv else 2000
glow_bytes = open(glow, "rb").read()
targets = []
for dirpath, dirnames, filenames in os.walk(root):
    dirset = set(dirnames)
    for fn in filenames:
        if not fn.endswith(".info") or fn.startswith("._"):
            continue
        if fn[:-5] not in dirset:
            continue
        path = os.path.join(dirpath, fn)
        data = open(path, "rb").read()
        if len(data) < 64 or data[:2] != b"\xe3\x10" or data[0x30] != 2:
            continue
        if len(data) > max_size or data == glow_bytes:
            continue
        targets.append(path)
print(f"candidates: {len(targets)}")
if not apply:
    for p in targets[:5]:
        print(" e.g.", p)
    sys.exit(0)
with tarfile.open(backup, "w") as tar:
    for p in targets:
        tar.add(p, arcname=os.path.relpath(p, root))
for i, p in enumerate(targets, 1):
    shutil.copyfile(glow, p)
    if i % 1000 == 0:
        print(i, flush=True)
print("replaced", len(targets))
