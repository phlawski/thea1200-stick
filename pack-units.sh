#!/usr/bin/env bash
# Pack game/demo units whose files FAT and exFAT cannot store into .lha archives.
# Each archive holds the unit folder and its .info icon at the archive root, and is
# round-trip verified by extracting it and comparing with the source.
#
# Usage: pack-units.sh SOURCE UNITS_FILE OUT_DIR
set -u

source_dir=$1
units_file=$2
out_dir=$3
lha_create=${LHA_CREATE:-$HOME/bin/lha-create}

# Replace characters FAT and exFAT forbid in a file name with an underscore.
safe_name() {
    printf '%s' "$1" | tr ':*?"<>|' '_'
}

# Pack one unit (path relative to SOURCE) into OUT_DIR and verify the archive.
pack_unit() {
    local unit=$1 parent name archive check
    parent=$(dirname "$unit")
    name=$(basename "$unit")
    archive="$out_dir/$(safe_name "$name").lha"
    rm -f "$archive"
    (cd "$source_dir/$parent" && "$lha_create" a "$archive" "$name" "$name.info" >/dev/null 2>&1)
    if [ ! -s "$archive" ]; then
        echo "FAILED  $unit"
        return 1
    fi
    check=$(mktemp -d)
    (cd "$check" && lha x "$archive" >/dev/null 2>&1 || true)
    if /usr/bin/diff -rq "$source_dir/$unit" "$check/$name" >/dev/null 2>&1; then
        echo "ok      $unit -> $(basename "$archive") ($(du -h "$archive" | cut -f1))"
    else
        echo "MISMATCH $unit"
    fi
    rm -rf "$check"
}

mkdir -p "$out_dir"
while IFS= read -r unit; do
    [ -n "$unit" ] && pack_unit "$unit"
done < "$units_file"
