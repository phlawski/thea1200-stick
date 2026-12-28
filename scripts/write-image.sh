#!/usr/bin/env bash
# Write the prepared exFAT image to the Kingston USB stick.
#
# Safety checks before anything is written: the target must be an external,
# removable USB disk that identifies as "DataTraveler 3.0" and is about 62 GB.
# Only the first COUNT blocks of 4 MiB are written (the rest of the image is zeros).
#
# Usage: write-image.sh IMAGE DISK    e.g. write-image.sh stick.img disk4
set -eu

image=${1:?usage: write-image.sh IMAGE DISK}
disk=${2:?usage: write-image.sh IMAGE DISK}
count=6400

# Print a field from `diskutil info` for the target disk.
field() {
    diskutil info "/dev/$disk" | awk -F': *' -v key="$1" '$1 ~ key {print $2; exit}'
}

# Abort with a message unless the target disk looks like the Kingston stick.
check_target() {
    local name location protocol bytes
    name=$(field "Device / Media Name")
    location=$(field "Device Location")
    protocol=$(field "Protocol")
    bytes=$(diskutil info "/dev/$disk" | sed -n 's/.*Disk Size:.*(\([0-9]*\) Bytes).*/\1/p' | head -1)
    echo "target: /dev/$disk  name='$name'  location=$location  protocol=$protocol  bytes=$bytes"
    [ "$location" = "External" ] || { echo "ABORT: not an external disk"; exit 1; }
    [ "$protocol" = "USB" ] || { echo "ABORT: not a USB disk"; exit 1; }
    case "$name" in *DataTraveler*) ;; *) echo "ABORT: not the Kingston"; exit 1;; esac
    [ "${bytes:-0}" -gt 60000000000 ] && [ "${bytes:-0}" -lt 64000000000 ] || { echo "ABORT: unexpected size"; exit 1; }
}

check_target
[ -f "$image" ] || { echo "ABORT: image missing"; exit 1; }
echo "unmounting /dev/$disk ..."
diskutil unmountDisk "/dev/$disk"
echo "writing $((count * 4)) MiB to /dev/r$disk (about 15 minutes) ..."
sudo dd if="$image" of="/dev/r$disk" bs=4m count="$count" status=progress
sync
echo "done. Re-reading the partition table ..."
diskutil mountDisk "/dev/$disk" || true
diskutil list "/dev/$disk"
