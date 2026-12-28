#!/usr/bin/env python3
"""Create drawer icons for WHDLoad game and demo folders that have none.

Workbench only shows a folder when it has a matching .info file. This copies a
known-good drawer icon (auto-placed, so icons do not stack) next to every unit
folder that lacks one. Files are written to an overlay directory, never to the
source tree, so the overlay can be merged in when the stick image is built.

Usage: make-missing-icons.py SOURCE OVERLAY [--units FILE] [--dry-run]
"""
import argparse
import os
import shutil
import sys

# <root>/<letter>/<unit>: each unit folder gets a sibling <unit>.info.
UNIT_ROOTS = [
    "Games/WHDload/AGA",
    "Games/WHDload/ECS-OCS",
    "Games/WHDload/NTSC",
    "Demos/WhdLoad/AGA",
    "Demos/WhdLoad/ECS-OCS",
]
TEMPLATE = "Games/WHDload/AGA/C/ChaosEngineAGA.info"
SKIP_LETTERS = {"catalogs"}


def load_skipped_units(path):
    """Return the set of unit paths that will be packed as .lha instead."""
    if not path:
        return set()
    with open(path, encoding="utf-8") as handle:
        return {line.strip() for line in handle if line.strip()}


def missing_units(source, skipped):
    """Yield relative paths of unit folders that have no .info file."""
    for root in UNIT_ROOTS:
        base = os.path.join(source, root)
        if not os.path.isdir(base):
            continue
        for letter in sorted(os.listdir(base)):
            letter_dir = os.path.join(base, letter)
            if letter in SKIP_LETTERS or not os.path.isdir(letter_dir):
                continue
            for unit in sorted(os.listdir(letter_dir)):
                rel = f"{root}/{letter}/{unit}"
                is_dir = os.path.isdir(os.path.join(source, rel))
                has_info = os.path.exists(os.path.join(source, rel + ".info"))
                if is_dir and not has_info and rel not in skipped:
                    yield rel


def write_icons(source, overlay, units, dry_run):
    """Copy the template icon next to each unit, under the overlay tree."""
    template = os.path.join(source, TEMPLATE)
    count = 0
    for rel in units:
        count += 1
        if dry_run:
            continue
        target = os.path.join(overlay, "Stuff", rel + ".info")
        os.makedirs(os.path.dirname(target), exist_ok=True)
        shutil.copyfile(template, target)
    return count


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("source")
    parser.add_argument("overlay")
    parser.add_argument("--units", help="file listing unit paths to skip")
    parser.add_argument("--dry-run", action="store_true")
    args = parser.parse_args()
    skipped = load_skipped_units(args.units)
    units = list(missing_units(args.source, skipped))
    count = write_icons(args.source, args.overlay, units, args.dry_run)
    print(f"{'would create' if args.dry_run else 'created'} {count} icons")
    return 0


if __name__ == "__main__":
    sys.exit(main())
