# Dépannage

[English version](TROUBLESHOOTING.en.md)

Pour tout ticket, joignez le rapport **Axiom Tweaks → Diagnostic → Copier le rapport**.

## La clé USB ne démarre pas
- Au démarrage, appuyez sur **F12** (menu de démarrage) ou **Fn+F2** (BIOS).
- Désactivez **Secure Boot** si la clé n'apparaît pas.
- Avec Rufus : schéma **GPT**, système cible **UEFI**, et mode **DD** si proposé.

## Écran noir ou figé au démarrage
Choisissez **Axiom OS – Graphismes sûrs** dans le menu de démarrage.

## Le Wi-Fi n'apparaît pas ou se coupe (Realtek RTL8822CE)
```bash
lsmod | grep rtw          # le pilote rtw88 doit être chargé
sudo dmesg | grep -i rtw  # messages d'erreur éventuels
```
Si le Wi-Fi est instable, décommentez les lignes de `/etc/modprobe.d/axiom-rtw88.conf` (désactivation des économies d'énergie ASPM/LPS), puis redémarrez.

## « Effacer le disque » n'apparaît pas dans l'installateur
Dans le mode live, ouvrez **Préparer le disque** depuis la page d'accueil (⚠ efface tout le disque choisi). Relancez ensuite l'installateur.

## Windows ne démarre plus / n'apparaît pas dans le menu
```bash
sudo os-prober
sudo update-grub
```
Si Windows demande une clé BitLocker, saisissez la clé de récupération de votre compte Microsoft.

## La barre du bas a disparu ou le bureau est cassé
Dans un terminal (touche Alt+F2 pour lancer une commande) :
```bash
rm -f ~/.config/xfce4/xfconf/xfce-perchannel-xml/xfce4-panel.xml
xfce4-panel --quit; xfce4-panel &
```
Puis choisissez la disposition dans *Axiom Tweaks → Apparence*.

## Plus de son
Ouvrez `pavucontrol` et vérifiez la sortie choisie (onglet « Configuration »).

## Une application Flatpak n'apparaît pas dans le menu
Déconnectez-vous puis reconnectez-vous.

## Retour en arrière après « Mettre à jour un système installé »
La sauvegarde est dans `/var/backups/axiom-upgrade-*.tar.gz` :
```bash
ls /var/backups/axiom-upgrade-*
sudo tar -xzf /var/backups/axiom-upgrade-AAAAMMJJ-HHMM.tar.gz -C /
```

## La mise à jour du système échoue
```bash
sudo dpkg --configure -a
sudo apt update && sudo apt full-upgrade
```
Vérifiez aussi votre connexion internet.

## Un bip se fait entendre
```bash
xset b off
```
Axiom le désactive à chaque connexion ; si le bip persiste, signalez-le avec votre modèle d'ordinateur.

## Mesurer avant d'optimiser
*Axiom Tweaks → Benchmark* : lancez une mesure, changez un réglage, relancez, et comparez.
