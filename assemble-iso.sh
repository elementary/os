#!/usr/bin/env bash

# Assemble the ISO, called from the main mkosi.conf build script.

set -euo pipefail

ARCH=$DISTRIBUTION_ARCHITECTURE
STREAM=${STREAM:-unknown}
[[ $STREAM == proposed ]] && LEVEL=3 || LEVEL=15
LEVEL=${SQUASHFS_LEVEL:-$LEVEL}

OUT=$SRCDIR/mkosi.output
ISO=$OUT/liveiso_$IMAGE_VERSION/iso_root
RAW=elementary_$IMAGE_VERSION.raw

mkdir -p "$ISO/extra"
mksquashfs "$OUT/$RAW" "$ISO/extra/$RAW.squashfs" -comp zstd -Xcompression-level "$LEVEL" -noappend

grub-mkrescue -o "$OUT/elementaryos-9.0-$STREAM-$ARCH.$IMAGE_VERSION.iso" \
    -iso-level 3 -volid "elementary OS $STREAM $ARCH" -appid "elementary OS" "$ISO"

rm -rf "$ISO/extra"