# FAQ

[Version française](FAQ.md)

**What is Axiom OS?**
A Linux system based on Debian 13 with the XFCE desktop, tuned for modest hardware (4 GB of RAM, eMMC storage). It is primarily tested on the Lenovo IdeaPad 1 15IGL7.

**Will it work on my computer?**
Probably, if it is x86-64 with UEFI boot. Axiom detects RAM and storage type to adapt its settings, but only the IdeaPad 1 15IGL7 is truly validated. Try live mode first (nothing is modified) and tell us what you see.

**What is the difference between Standard, Lite and Dev?**
*Standard* is the full version. *Lite* removes Flatpak, Bluetooth and emoji fonts and tightens memory settings (for exactly 4 GB). *Dev* adds programming tools (git, compilers, Python, etc.).

**Can I keep Windows?**
Yes, as a dual boot, but with 128 GB of eMMC space is tight. The "whole disk" option erases Windows. Back up your data and, if Windows is encrypted (BitLocker), note your recovery key before touching the BIOS.

**What is the live mode password?**
`live`.

**Do I need to disable Secure Boot?**
Only if the USB drive is not recognized at boot.

**How do I update?**
For Debian and your software: *Axiom Tweaks → General → Update the system*. For Axiom-specific files: boot the new USB drive and choose *Update an installed system*, no reinstall needed.

**How do I install software?**
*Axiom Tweaks → Software* (Flatpak/Flathub: search, categories, updates), or `sudo apt install package-name` in a terminal.

**Why is there no swap partition or hibernation?**
Axiom uses zram (compressed swap in RAM), which is faster and does not wear the eMMC. Hibernation would need a swap on disk.

**Can I game on it?**
Light games, yes (Steam, SuperTuxKart… via Flatpak). The integrated graphics remain modest.

**Does Axiom collect data?**
No. Firefox telemetry is disabled by default. Security updates come from Debian's servers.

**Can I reuse or modify Axiom?**
For personal or non-commercial use, yes, keeping the author notice (PolyForm Noncommercial license). See [NOTICE.md](../NOTICE.md).

**How do I report a bug or suggest an idea?**
Open an [Issue](https://github.com/axiom-unit/Axiom-os/issues/new/choose). For a bug, attach the report from *Axiom Tweaks → Diagnostics → Copy report*.
