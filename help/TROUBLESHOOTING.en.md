# Troubleshooting

[Version française](TROUBLESHOOTING.md)

For any ticket, attach the report from **Axiom Tweaks → Diagnostics → Copy report**.

## The USB drive does not boot
- At startup, press **F12** (boot menu) or **Fn+F2** (BIOS).
- Disable **Secure Boot** if the drive does not show up.
- With Rufus: **GPT** partition scheme, **UEFI** target, and **DD** mode if offered.

## Black or frozen screen at boot
Choose **Axiom OS – Safe graphics** in the boot menu.

## Wi-Fi is missing or drops (Realtek RTL8822CE)
```bash
lsmod | grep rtw          # the rtw88 driver should be loaded
sudo dmesg | grep -i rtw  # possible error messages
```
If Wi-Fi is unstable, uncomment the lines in `/etc/modprobe.d/axiom-rtw88.conf` (disables ASPM/LPS power saving), then reboot.

## "Erase disk" is missing in the installer
In live mode, open **Prepare the disk** from the welcome page (⚠ erases the whole chosen disk). Then start the installer again.

## Windows no longer boots / is missing from the menu
```bash
sudo os-prober
sudo update-grub
```
If Windows asks for a BitLocker key, enter the recovery key from your Microsoft account.

## The bottom dock vanished or the desktop is broken
In a terminal (press Alt+F2 to run a command):
```bash
rm -f ~/.config/xfce4/xfconf/xfce-perchannel-xml/xfce4-panel.xml
xfce4-panel --quit; xfce4-panel &
```
Then pick a layout in *Axiom Tweaks → Appearance*.

## No sound
Open `pavucontrol` and check the selected output (Configuration tab).

## A Flatpak app is missing from the menu
Log out and back in.

## Rolling back after "Update an installed system"
The backup is in `/var/backups/axiom-upgrade-*.tar.gz`:
```bash
ls /var/backups/axiom-upgrade-*
sudo tar -xzf /var/backups/axiom-upgrade-YYYYMMDD-HHMM.tar.gz -C /
```

## System update fails
```bash
sudo dpkg --configure -a
sudo apt update && sudo apt full-upgrade
```
Also check your internet connection.

## A beep is heard
```bash
xset b off
```
Axiom disables it at every login; if the beep persists, report it with your computer model.

## Measure before optimizing
*Axiom Tweaks → Benchmark*: run a measurement, change a setting, run it again, and compare.
