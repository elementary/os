#!/usr/bin/env bash
set -euo pipefail

ARCH=$DISTRIBUTION_ARCHITECTURE
ISO=$BUILDROOT/iso_root

echo "Writing minimal APT disc structure for apt-cdrom..."

mkdir -p "$ISO/dists/stable/main/binary-$ARCH" "$ISO/pool"
touch "$ISO/dists/stable/main/binary-$ARCH/Packages"
gzip -kf "$ISO/dists/stable/main/binary-$ARCH/Packages"

source "$BUILDROOT/usr/lib/os-release"
sed -i "s|%PLACEHOLDER_VERSION%|$PRETTY_NAME|g" "$ISO/boot/grub/grub.cfg" "$ISO/.disk/info"
sed -i "s|%PLACEHOLDER_ARCH%|${ARCHITECTURE})|g" "$ISO/.disk/info"
