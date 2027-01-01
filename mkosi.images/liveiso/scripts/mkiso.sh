#!/usr/bin/env bash
set -euo pipefail

ISO=$BUILDROOT/iso_root
SQUASH=(-comp zstd -Xcompression-level "$SQUASHFS_LEVEL")

mkdir -p "$ISO/casper"

KERNEL=$(ls "$BUILDROOT/usr/lib/modules" | head -n1)
mkosi-chroot update-initramfs -u -k "$KERNEL"
cp "$BUILDROOT/boot/vmlinuz-$KERNEL" "$ISO/casper/vmlinuz"
cp "$BUILDROOT/boot/initrd.img-$KERNEL" "$ISO/casper/initrd"

mksquashfs "$BUILDROOT" "$ISO/casper/filesystem.squashfs" "${SQUASH[@]}" -noappend -e iso_root work

