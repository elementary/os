#!/usr/bin/env bash
set -euo pipefail

base=(
    b43-fwcutter
    dkms
    open-vm-tools-desktop
    setserial
    user-setup
    efibootmgr
    secureboot-db
    shim-signed
    broadcom-sta-dkms
)
amd64=(
    intel-microcode
    iucode-tool
    grub-efi-amd64
    grub-efi-amd64-bin
    grub-efi-amd64-signed
)
arm64=(
    mokgrub-efi-arm64
    grub-efi-arm64-bin
    grub-efi-arm64-signedutil
)

declare -n arch_packages=$DISTRIBUTION_ARCHITECTURE
PACKAGES=("${base[@]}" "${arch_packages[@]}")

ISO=$BUILDROOT/iso_root
BIN=dists/stable/main/binary-$DISTRIBUTION_ARCHITECTURE
mkdir -p "$ISO/pool/main" "$ISO/$BIN"

cd "$ISO/pool/main"
apt-get install --download-only --no-install-recommends \
    -o Dir::Cache::Archives="$ISO/pool/main" "${PACKAGES[@]}"

cd "$ISO"
dpkg-scanpackages -a "$DISTRIBUTION_ARCHITECTURE" pool/main >"$BIN/Packages"
gzip -kf "$BIN/Packages"

cat >dists/stable/Release <<RELEASE
Origin: elementary
Label: elementary OS
Suite: stable
Codename: stable
Architectures: $DISTRIBUTION_ARCHITECTURE
Components: main
Description: elementary OS liveISO offline repo
RELEASE
