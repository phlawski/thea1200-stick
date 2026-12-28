#!/usr/bin/env python3
"""List game/demo units whose files FAT32 or exFAT cannot store.

A unit is the folder a game lives in: <root>/<letter>/<name> under the WHDLoad
trees, or <root>/<name> directly under the other Games folders. Any path
component containing : * ? " < > | or ending in a dot or space disqualifies the
whole unit, so it can be packed as .lha instead.

Usage: find-unfriendly-units.py SOURCE UNITS_OUT EXCLUDES_OUT
"""
import argparse
import os
import re
import sys

BAD_CHARS = re.compile(r'[:*?"<>|]')
WHD_ROOTS = ["Games/WHDload", "Demos/WhdLoad"]
OTHER_ROOTS = ["Games/Amiten", "Games/JOTD_Arcade", "Games/Mixed", "Games/RTGGames", "Games/WBGames"]


def is_bad_name(name):
    """True when FAT cannot store this single path component."""
    return bool(BAD_CHARS.search(name)) or name.endswith((".", " "))


def unit_of(rel):
    """Return the unit path that contains a relative path, or None."""
    parts = rel.split("/")
    for root in WHD_ROOTS:
        if rel.startswith(root + "/") and len(parts) >= 5:
            return "/".join(parts[:5])
    for root in OTHER_ROOTS:
        if rel.startswith(root + "/") and len(parts) >= 3:
            return "/".join(parts[:3])
    return None


def scan(source):
    """Return (units to pack, bad paths that belong to no unit)."""
    units, stray = set(), []
    for top in ("Games", "Demos"):
        for dirpath, dirnames, filenames in os.walk(os.path.join(source, top)):
            for name in dirnames + filenames:
                if not is_bad_name(name):
                    continue
                rel = os.path.relpath(os.path.join(dirpath, name), source)
                unit = unit_of(rel)
                (units.add(unit) if unit else stray.append(rel))
    return sorted(units), stray


def escape(path):
    """Escape rsync glob characters in a literal path."""
    return re.sub(r"([\\*?\[])", r"\\\1", path)


def write_outputs(units, units_out, excludes_out):
    """Write the unit list and anchored rsync excludes (unit plus its .info)."""
    with open(units_out, "w", encoding="utf-8") as handle:
        handle.writelines(u + "\n" for u in units)
    with open(excludes_out, "w", encoding="utf-8") as handle:
        for unit in units:
            handle.write(f"/{escape(unit)}\n/{escape(unit)}.info\n")


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("source")
    parser.add_argument("units_out")
    parser.add_argument("excludes_out")
    args = parser.parse_args()
    units, stray = scan(args.source)
    write_outputs(units, args.units_out, args.excludes_out)
    print(f"{len(units)} units to pack, {len(stray)} bad paths outside any unit")
    return 0


if __name__ == "__main__":
    sys.exit(main())
