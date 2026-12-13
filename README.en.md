# Axiom OS

🇫🇷 [Français](README.md) · 🇬🇧 English · **Version 2.0** · [Changelog](CHANGELOG.md)

**A light and fast Linux system, tuned for modest hardware.**
Based on Debian 13 "Trixie" with the XFCE desktop, and optimized for the **Lenovo IdeaPad 1 15IGL7** (Celeron N4120, 4 GB of RAM, eMMC). It also adapts to other machines thanks to automatic hardware detection.

🌐 **Website**: https://axiom-unit.github.io/Axiom-os/en/
⬇️ **Download**: [latest release](https://github.com/axiom-unit/Axiom-os/releases/latest)

---

## Preview

Four wallpapers ship with the system, selectable in Axiom Tweaks:

<table>
  <tr>
    <td><img src="config/includes.chroot/usr/share/backgrounds/axiom/axiom-orbit.jpg" alt="Orbit wallpaper" width="100%"><br><sub>Orbit</sub></td>
    <td><img src="config/includes.chroot/usr/share/backgrounds/axiom/axiom-aurora.jpg" alt="Aurora wallpaper" width="100%"><br><sub>Aurora</sub></td>
  </tr>
  <tr>
    <td><img src="config/includes.chroot/usr/share/backgrounds/axiom/axiom-dusk.jpg" alt="Dusk wallpaper" width="100%"><br><sub>Dusk</sub></td>
    <td><img src="config/includes.chroot/usr/share/backgrounds/axiom/axiom-graphite.jpg" alt="Graphite wallpaper" width="100%"><br><sub>Graphite</sub></td>
  </tr>
</table>

---

## Highlights

| | |
|---|---|
| **Memory** | zram (zstd-compressed swap), EarlyOOM, lean desktop: smooth with 4 GB |
| **Hardware profiles** | detects RAM, storage and machine type, tunes settings automatically |
| **eMMC storage** | in-RAM journal, deferred writes, weekly TRIM |
| **Optimizations** | zram, BBR, on-demand huge pages, `noatime`, fast shutdown, boot without waiting for network |
| **Battery life** | TLP, thermald, one-click power profiles |
| **Graphics** | Intel UHD 600, VA-API hardware video decoding |
| **Wi-Fi** | Realtek RTL8822CE (kernel `rtw88` driver) |
| **Security** | `ufw` firewall enabled, automatic security updates |
| **Browser** | Pre-tuned Firefox ESR (hardware video, uBlock Origin, memory settings) |
| **Tools** | archives (zip, 7z, rar) via right-click, PDF viewer, calculator, screenshots, NTFS/exFAT, Android phones |
| **Desktop** | modern layout (top bar + centered bottom dock), accent colors, subtle sounds |
| **Identity** | boot menu, Plymouth splash, installer and theme in Axiom colors |
| **Languages** | French and English interface, following the system language |

### Axiom Tweaks

A built-in tool with 6 tabs:

- **General**: live status, power profile, compositor, cleanup, system update.
- **Appearance**: light/dark mode, **accent color**, wallpapers, desktop layout, sounds.
- **Advanced**: swappiness, startup programs, user account (picture, name, password, new user).
- **Diagnostics**: version, hardware profile, Wi-Fi, eMMC health, GPU, boot time, copyable report.
- **Benchmark**: boot time, RAM, CPU and disk, with history and before/after comparison.
- **Software**: Flatpak store (Flathub search, categories, updates).

### Variants

| Variant | For | Differences |
|---|---|---|
| **Standard** | most uses | full version |
| **Lite** | exactly 4 GB of RAM | no Flatpak, Bluetooth or emoji fonts; stricter memory settings |
| **Dev** | programming | adds git, compilers, Python, Geany, tmux, etc. |

---

## Install Axiom OS

1. Download the ISO from the [Releases page](https://github.com/axiom-unit/Axiom-os/releases/latest) and verify its checksum with the `SHA256SUMS-….txt` file.
2. Create a USB drive with **Rufus** (GPT, UEFI) or **balenaEtcher**. On Linux: `sudo dd if=axiom-os-2.0-amd64.hybrid.iso of=/dev/sdX bs=4M status=progress conv=fsync`.
3. Boot from it (**F12** on the IdeaPad) and choose *Axiom OS – Start*. If the screen stays black, use *Safe graphics*. Disable Secure Boot if the drive is not recognized.
4. Try the system in live mode (password: `live`), then run **Install Axiom OS**.

> ⚠️ **Back up your data.** The "whole disk" option erases everything, Windows included. If your Windows is encrypted with BitLocker, note your recovery key before changing the BIOS.

**Recommended file system: ext4**, with no swap partition (Axiom already uses zram).

**"Erase disk" is missing?** In live mode, the welcome page offers **"Prepare the disk"**: the tool creates a fresh partition table (⚠ erases the whole chosen disk), after which the installer offers "Erase disk".

A detailed Windows guide (French) is available in [README-WINDOWS.md](README-WINDOWS.md).

---

## Update Axiom OS

### 1. Debian and your software (no USB drive)

Security updates install automatically. To update everything manually: **Axiom Tweaks → General → Update the system**, or:

```bash
sudo apt update && sudo apt full-upgrade
```

### 2. Axiom-specific files (no reinstall)

When a new version of Axiom OS is released, you do **not** need to reinstall:

1. Create a USB drive with the new ISO.
2. Boot from it and choose **"Axiom OS – Update an installed system"** (or the button of the same name on the welcome page).
3. The tool finds your installed Axiom OS, backs up the files it replaces to `/var/backups`, applies the new version's files, installs new packages (internet required) and regenerates GRUB and the boot splash.
4. Reboot and remove the drive.

Your personal files and software are untouched. **Limits**: only ext4, xfs and f2fs systems are supported; encrypted (LUKS) and btrfs disks are not.

---

## Build the ISO yourself

### With GitHub Actions (nothing to install)
1. Fork or copy the repository.
2. **Actions → Build Axiom OS → Run workflow**, pick the **variant** (standard, lite, dev).
3. Tick *Publish the ISO in a GitHub Release* to create a public release with its SHA256 checksum and release notes (taken from `CHANGELOG.md`). Otherwise the ISO is in the run's **Artifacts**.

The version number lives in the `VERSION` file.

### On Debian / Ubuntu
```bash
git clone https://github.com/axiom-unit/Axiom-os.git
cd Axiom-os
chmod +x build.sh config/hooks/live/* config/includes.chroot/usr/local/bin/*
sudo bash ./build.sh            # or: sudo bash ./build.sh lite   /   dev
```
Plan for about 15 GB of free space. The ISO is created in the current folder.

### Test safely (QEMU)
```bash
qemu-img create -f qcow2 axiom-test.qcow2 20G
qemu-system-x86_64 -enable-kvm -cpu host -m 3G -smp 2 \
  -bios /usr/share/ovmf/OVMF.fd -vga virtio \
  -cdrom axiom-os-2.0-amd64.hybrid.iso \
  -drive file=axiom-test.qcow2,format=qcow2
```

---

## Documentation

- [FAQ](help/FAQ.en.md) · [Troubleshooting](help/TROUBLESHOOTING.en.md)
- [Contributing](CONTRIBUTING.md#english) · [Changelog](CHANGELOG.md) (French)
- [Documentation en français](README.md)

## Customize

- **Add software**: add its name to `config/package-lists/axiom.list.chroot`.
- **Change a system setting**: add or edit a file under `config/includes.chroot/etc/`. To have the updater apply it too, add its path to the `PAYLOAD` list in `axiom-upgrade-core`.
- **Translate an interface string**: add it to `axiom_i18n.py`.
- **Adapt to another machine**: hardware detection is in `axiom-hwdetect`; power settings are in `config/includes.chroot/etc/tlp.d/`.

---

## Project status

Axiom OS is a community and experimental project, **primarily tested on the IdeaPad 1 15IGL7**. Other Intel machines may work but are not validated. Feedback is welcome through [Issues](https://github.com/axiom-unit/Axiom-os/issues/new/choose).

## Credits

Axiom OS builds on [Debian GNU/Linux](https://www.debian.org/), [live-build](https://wiki.debian.org/DebianLive), [XFCE](https://xfce.org/), [Calamares](https://calamares.io/), [Plymouth](https://www.freedesktop.org/wiki/Software/Plymouth/), [Arc](https://github.com/jnsh/arc-theme) and [Papirus](https://github.com/PapirusDevelopmentTeam/papirus-icon-theme). This project is neither affiliated with nor endorsed by the Debian project. "Debian" is a registered trademark of Software in the Public Interest, Inc.

---

## License

Axiom OS's own files (scripts, settings, themes, wallpapers, logo, website) are distributed under the **[PolyForm Noncommercial License 1.0.0](LICENSE)**.

- ✅ **Allowed**: copy or fork the project, adapt it to your device, modify it for personal or non-commercial use, as long as you keep the author notice.
- ❌ **Not allowed without permission**: any commercial use, and passing yourself off as the creator or distributing a modified version under the name and logo "Axiom OS".

Rules for using the name and logo are detailed in [NOTICE.md](NOTICE.md) (French). Third-party software included in the ISO (Debian, Firefox, XFCE…) keeps its own licenses.

## Contributing

Changes are proposed by **Pull Request** and reviewed by the author before merging. Please read the [contributing guide](CONTRIBUTING.md#english). By contributing, you agree that your work is placed under the same license.
