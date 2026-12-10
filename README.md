# Axiom OS 1.0
Distribution basée sur Debian 13, optimisée pour Lenovo IdeaPad 1 15IGL7 (Celeron N4120, 4 Go, eMMC).

## Construire l'ISO (sur une machine Debian/Ubuntu, ~15 Go libres)
    sudo ./build.sh
L'ISO `axiom-os-amd64.hybrid.iso` apparaît dans le dossier.

## Tester avant de flasher
    qemu-system-x86_64 -m 3G -enable-kvm -cdrom axiom-os-amd64.hybrid.iso

## Installer
1. Flasher sur clé USB (balenaEtcher ou `dd`).
2. BIOS (F2 / Fn+F2) : désactiver Secure Boot si l'ISO ne démarre pas.
3. Sauvegarder vos données : l'installation efface l'eMMC si vous choisissez « disque entier ».

## Après installation
- Vérifier le GPU : `vainfo`
- Vérifier zram : `zramctl`
- Autonomie : `sudo powertop` (diagnostic) ; TLP est déjà actif
- Ajouter `noatime` aux options ext4 de `/etc/fstab`
