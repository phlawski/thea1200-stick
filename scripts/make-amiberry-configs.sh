#!/usr/bin/env bash
# Write the three Amiberry configurations used in docs/TUTORIAL.md.
#
# Usage: make-amiberry-configs.sh BUILD_DIR STUFF_DIR [CONFIG_DIR]
#   BUILD_DIR   the working folder (holds cd/, updates/, share/ and system.img)
#   STUFF_DIR   the extracted games and demos tree (shown as Stuff:)
#   CONFIG_DIR  Amiberry's configuration folder
#               (default: ~/Documents/Amiberry/Configurations)
#
# Creates Build-Install, Build-Update and Build-Daily. An existing file with the
# same name is never overwritten: the script stops and says so.
set -eu

build=${1:?usage: make-amiberry-configs.sh BUILD_DIR STUFF_DIR [CONFIG_DIR]}
stuff=${2:?missing STUFF_DIR}
dest=${3:-$HOME/Documents/Amiberry/Configurations}
here=$(cd "$(dirname "$0")/.." && pwd)

# Turn a relative or ~ path into an absolute one.
absolute() {
    (cd "$1" && pwd)
}

# Fill in one template and write it as an Amiberry configuration.
render() {
    local template=$1 name=$2
    if [ -e "$dest/$name.uae" ]; then
        echo "$dest/$name.uae already exists; move or delete it first" >&2
        exit 1
    fi
    sed -e "s#@BUILD@#$build#g" -e "s#@STUFF@#$stuff#g" "$here/amiberry/$template.uae.template" > "$dest/$name.uae"
    echo "wrote $dest/$name.uae"
}

build=$(absolute "$build")
stuff=$(absolute "$stuff")
mkdir -p "$dest"
render Install Build-Install
render Update Build-Update
render Daily Build-Daily
