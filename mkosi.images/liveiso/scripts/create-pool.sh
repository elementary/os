#!/usr/bin/env bash
set -euo pipefail

ISO=$BUILDROOT/iso_root

echo "Writing minimal APT disc structure for apt-cdrom..."

source "$BUILDROOT/usr/lib/os-release"
sed -i "s|%PLACEHOLDER_VERSION%|$PRETTY_NAME|g" "$ISO/boot/grub/grub.cfg" "$ISO/.disk/info"
sed -i "s|%PLACEHOLDER_ARCH%|$DISTRIBUTION_ARCHITECTURE|g" "$ISO/.disk/info"