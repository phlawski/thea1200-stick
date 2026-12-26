#!/usr/bin/env bash
# Tidy the extracted games and demos tree so Workbench 3.2.3 shows proper icons.
#
#  1. Replaces every drawer icon next to a folder with the GlowIcons drawer
#     (the original CaffeineOS drawers show as a hammer on 3.2.3). A tar backup
#     of the replaced icons is written first.
#  2. Gives every iGame.info a proper tool icon. The shipped ones are plain PNG
#     files, so Workbench asks "Execute a file" instead of starting the program.
#  3. Deletes the hidden ._* files macOS adds on exFAT.
#
# Usage: prepare-stuff.sh TREE GLOW_DIR BACKUP_TAR
#   TREE        the extracted tree (the folder that holds Games and Demos)
#   GLOW_DIR    the GlowIcons3.2 folder unpacked from the CD's ADF/GlowIcons3.2.adf
#   BACKUP_TAR  where to write the backup of the replaced drawer icons
set -eu

tree=${1:?usage: prepare-stuff.sh TREE GLOW_DIR BACKUP_TAR}
glow=${2:?missing GLOW_DIR}
backup=${3:?missing BACKUP_TAR}
here=$(cd "$(dirname "$0")/.." && pwd)
sys="$glow/Prefs/Env-Archive/Sys"

# Replace drawer icons of any size with the Glow drawer, keeping a backup.
replace_drawers() {
    python3 -I "$here/apply-glow-drawers.py" "$tree" "$sys/def_drawer.info" "$backup" --max-size 20000 --apply
}

# Copy the system tool icon over every iGame.info below the tree.
fix_igame_icons() {
    find "$tree" -name 'iGame.info' -exec cp -f "$sys/def_tool.info" {} \;
}

# Remove macOS AppleDouble files.
remove_appledouble() {
    find "$tree" -name '._*' -delete
}

[ -f "$sys/def_drawer.info" ] && [ -f "$sys/def_tool.info" ] || { echo "GlowIcons files not found in $sys"; exit 1; }
replace_drawers
fix_igame_icons
remove_appledouble
echo "Done."
