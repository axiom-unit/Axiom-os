#!/usr/bin/env bash
# Axiom OS - script de build (à lancer sur Debian/Ubuntu, en root, ~15 Go libres)
set -euo pipefail
[ "$(id -u)" -eq 0 ] || { echo "Lancer avec sudo."; exit 1; }

apt-get update && apt-get install -y live-build debootstrap squashfs-tools xorriso

lb clean --purge || true

lb config \
  --distribution trixie \
  --architectures amd64 \
  --linux-flavours amd64 \
  --archive-areas "main contrib non-free non-free-firmware" \
  --binary-images iso-hybrid \
  --bootloaders "grub-efi,syslinux" \
  --debian-installer none \
  --iso-application "Axiom OS" \
  --iso-volume "AXIOM_OS" \
  --image-name "axiom-os" \
  --chroot-squashfs-compression-type zstd \
  --bootappend-live "boot=live components quiet splash locales=fr_FR.UTF-8 keyboard-layouts=fr timezone=Europe/Paris"

lb build 2>&1 | tee build.log
echo "ISO générée : $(ls -1 *.iso)"
