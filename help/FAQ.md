# FAQ

[English version](FAQ.en.md)

**Qu'est-ce qu'Axiom OS ?**
Un système Linux basé sur Debian 13 avec le bureau XFCE, réglé pour les petites configurations (4 Go de RAM, stockage eMMC). Il est testé en priorité sur le Lenovo IdeaPad 1 15IGL7.

**Fonctionne-t-il sur mon ordinateur ?**
Probablement, s'il est en x86-64 avec démarrage UEFI. Axiom détecte la RAM et le type de stockage pour adapter ses réglages, mais seul l'IdeaPad 1 15IGL7 est réellement validé. Essayez d'abord en mode live (rien n'est modifié) et dites-nous ce que vous constatez.

**Quelle différence entre Standard, Lite et Dev ?**
*Standard* est la version complète. *Lite* retire Flatpak, le Bluetooth et les émojis et resserre les réglages mémoire (pour 4 Go justes). *Dev* ajoute des outils de programmation (git, compilateurs, Python, etc.).

**Peut-on garder Windows ?**
Oui, en double démarrage, mais avec 128 Go d'eMMC l'espace est limité. L'option « disque entier » efface Windows. Sauvegardez vos données et, si Windows est chiffré (BitLocker), notez votre clé de récupération avant de toucher au BIOS.

**Quel est le mot de passe du mode live ?**
`live`.

**Dois-je désactiver Secure Boot ?**
Seulement si la clé n'est pas reconnue au démarrage.

**Comment mettre à jour ?**
Pour Debian et vos logiciels : *Axiom Tweaks → Général → Mettre à jour le système*. Pour les fichiers propres à Axiom : démarrez sur la nouvelle clé et choisissez *Mettre à jour un système installé*, sans réinstaller.

**Comment installer des logiciels ?**
*Axiom Tweaks → Logiciels* (Flatpak/Flathub : recherche, catégories, mises à jour), ou `sudo apt install nom-du-paquet` dans un terminal.

**Pourquoi n'y a-t-il pas de partition de swap ni d'hibernation ?**
Axiom utilise zram (swap compressé en RAM), plus rapide et qui n'use pas l'eMMC. L'hibernation nécessiterait un swap sur disque.

**Peut-on jouer ?**
Des jeux légers, oui (Steam, SuperTuxKart… via Flatpak). Le processeur graphique intégré reste modeste.

**Axiom collecte-t-il des données ?**
Non. La télémétrie de Firefox est désactivée par défaut. Les mises à jour de sécurité passent par les serveurs de Debian.

**Puis-je réutiliser ou modifier Axiom ?**
Pour un usage personnel ou non commercial, oui, en conservant la mention d'auteur (licence PolyForm Noncommercial). Voir [NOTICE.md](../NOTICE.md).

**Comment signaler un bug ou proposer une idée ?**
Ouvrez une [Issue](https://github.com/axiom-unit/Axiom-os/issues/new/choose). Pour un bug, joignez le rapport *Axiom Tweaks → Diagnostic → Copier le rapport*.
