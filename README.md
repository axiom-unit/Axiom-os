# Axiom OS

🇫🇷 Français · 🇬🇧 [English](README.en.md) · **Version 2.0** · [Journal des modifications](CHANGELOG.md)

**Un système Linux léger et rapide, réglé pour les petites configurations.**
Basé sur Debian 13 « Trixie » avec le bureau XFCE, et optimisé pour le **Lenovo IdeaPad 1 15IGL7** (Celeron N4120, 4 Go de RAM, eMMC). Il s'adapte aussi à d'autres machines grâce à la détection automatique du matériel.

🌐 **Site** : https://axiom-unit.github.io/Axiom-os/
⬇️ **Télécharger** : [dernière release](https://github.com/axiom-unit/Axiom-os/releases/latest)

---

## Aperçu

Quatre fonds d'écran sont fournis avec le système, choisissables dans Axiom Tweaks :

<table>
  <tr>
    <td><img src="config/includes.chroot/usr/share/backgrounds/axiom/axiom-orbit.jpg" alt="Fond d'écran Orbit" width="100%"><br><sub>Orbit</sub></td>
    <td><img src="config/includes.chroot/usr/share/backgrounds/axiom/axiom-aurora.jpg" alt="Fond d'écran Aurora" width="100%"><br><sub>Aurora</sub></td>
  </tr>
  <tr>
    <td><img src="config/includes.chroot/usr/share/backgrounds/axiom/axiom-dusk.jpg" alt="Fond d'écran Dusk" width="100%"><br><sub>Dusk</sub></td>
    <td><img src="config/includes.chroot/usr/share/backgrounds/axiom/axiom-graphite.jpg" alt="Fond d'écran Graphite" width="100%"><br><sub>Graphite</sub></td>
  </tr>
</table>

<!--
CAPTURES D'ÉCRAN (bloc masqué) : une fois vos images envoyées dans docs/screenshots/,
retirez les marqueurs de commentaire qui entourent ce bloc (première et dernière ligne).

## Captures d'écran

| Menu de démarrage | Bureau |
|---|---|
| ![Menu de démarrage](docs/screenshots/boot-menu.png) | ![Bureau Axiom OS](docs/screenshots/desktop.png) |

| Menu Applications | Axiom Tweaks |
|---|---|
| ![Menu Applications](docs/screenshots/menu.png) | ![Axiom Tweaks](docs/screenshots/tweaks.png) |

| Page d'accueil | Installateur |
|---|---|
| ![Page d'accueil](docs/screenshots/welcome.png) | ![Installateur](docs/screenshots/installer.png) |
-->

---

## Points forts

| | |
|---|---|
| **Mémoire** | zram (swap compressé en zstd), EarlyOOM, bureau allégé : fluide avec 4 Go |
| **Profils matériels** | détection de la RAM, du stockage et du type de machine, réglages adaptés automatiquement |
| **Stockage eMMC** | journal en RAM, écritures différées, TRIM hebdomadaire |
| **Optimisations** | zram, BBR, pages géantes à la demande, `noatime`, arrêt rapide, démarrage sans attente réseau |
| **Autonomie** | TLP, thermald, profils d'énergie en un clic |
| **Graphismes** | Intel UHD 600, accélération vidéo VA-API |
| **Wi-Fi** | Realtek RTL8822CE (pilote `rtw88` du noyau) |
| **Sécurité** | pare-feu `ufw` actif, mises à jour de sécurité automatiques |
| **Navigateur** | Firefox ESR préréglé (vidéo matérielle, uBlock Origin, réglages mémoire) |
| **Outils** | archives (zip, 7z, rar) par clic droit, lecteur PDF, calculatrice, capture d'écran, NTFS/exFAT, téléphones Android |
| **Bureau** | disposition moderne (barre du haut + dock centré en bas), couleurs d'accent au choix, sons discrets |
| **Identité** | menu de démarrage, écran Plymouth, installateur et thème aux couleurs d'Axiom |
| **Langues** | interface en français et en anglais selon la langue du système |

### Axiom Tweaks

Un outil intégré avec 6 onglets :

- **Général** : état en direct, profil d'énergie, compositeur, nettoyage, mise à jour du système.
- **Apparence** : mode clair/sombre, **couleur d'accent**, fonds d'écran, disposition du bureau, sons.
- **Avancé** : swappiness, programmes au démarrage, compte utilisateur (photo, nom, mot de passe, nouvel utilisateur).
- **Diagnostic** : version, profil matériel, Wi-Fi, santé de l'eMMC, GPU, temps de démarrage, rapport copiable.
- **Benchmark** : démarrage, RAM, processeur et disque, avec historique et comparaison avant/après.
- **Logiciels** : magasin Flatpak (recherche Flathub, catégories, mises à jour).

### Variantes

| Variante | Pour qui | Différences |
|---|---|---|
| **Standard** | la plupart des usages | version complète |
| **Lite** | 4 Go de RAM justes | sans Flatpak, Bluetooth ni polices d'émojis ; réglages mémoire plus stricts |
| **Dev** | programmation | ajoute git, compilateurs, Python, Geany, tmux, etc. |

---

## Installer Axiom OS

1. Téléchargez l'ISO depuis la [page des Releases](https://github.com/axiom-unit/Axiom-os/releases/latest) et vérifiez son empreinte avec le fichier `SHA256SUMS-….txt`.
2. Créez une clé USB avec **Rufus** (GPT, UEFI) ou **balenaEtcher**. Sous Linux : `sudo dd if=axiom-os-2.0-amd64.hybrid.iso of=/dev/sdX bs=4M status=progress conv=fsync`.
3. Démarrez dessus (**F12** sur l'IdeaPad) et choisissez *Axiom OS – Démarrer*. En cas d'écran noir, utilisez *Graphismes sûrs*. Désactivez Secure Boot si la clé n'est pas reconnue.
4. Essayez le système en mode live (mot de passe : `live`), puis lancez **Installer Axiom OS**.

> ⚠️ **Sauvegardez vos données.** L'option « disque entier » efface tout, Windows compris. Si votre Windows est chiffré avec BitLocker, notez votre clé de récupération avant de modifier le BIOS.

**Système de fichiers conseillé : ext4**, sans partition de swap (Axiom utilise déjà zram).

**L'option « Effacer le disque » n'apparaît pas ?** Dans le mode live, la page d'accueil propose **« Préparer le disque »** : l'outil crée une table de partitions neuve (⚠ efface tout le disque choisi), après quoi l'installateur propose « Effacer le disque ».

Un guide détaillé pour Windows est disponible dans [README-WINDOWS.md](README-WINDOWS.md).

---

## Mettre à jour Axiom OS

### 1. Debian et vos logiciels (sans clé USB)

Les mises à jour de sécurité s'installent automatiquement. Pour tout mettre à jour à la main : **Axiom Tweaks → Général → Mettre à jour le système**, ou :

```bash
sudo apt update && sudo apt full-upgrade
```

### 2. Les fichiers propres à Axiom (sans réinstaller)

Quand une nouvelle version d'Axiom OS sort, vous n'avez **pas** besoin de réinstaller :

1. Créez une clé USB avec la nouvelle ISO.
2. Démarrez dessus et choisissez **« Axiom OS – Mettre à jour un système installé »** (ou le bouton du même nom dans la page d'accueil).
3. L'outil trouve votre Axiom OS installé, sauvegarde les fichiers qu'il remplace dans `/var/backups`, applique ceux de la nouvelle version, installe les nouveaux paquets (internet requis) et régénère GRUB et l'écran de démarrage.
4. Redémarrez en retirant la clé.

Vos fichiers personnels et vos logiciels ne sont pas touchés. **Limites** : seuls les systèmes ext4, xfs et f2fs sont pris en charge ; les disques chiffrés (LUKS) et btrfs ne le sont pas.

---

## Construire l'ISO soi-même

### Avec GitHub Actions (aucune installation)
1. Forkez ou copiez le dépôt.
2. **Actions → Build Axiom OS → Run workflow**, choisissez la **variante** (standard, lite, dev).
3. Cochez *Publier l'ISO dans une Release GitHub* pour créer une release publique avec son empreinte SHA256 et ses notes de version (extraites du `CHANGELOG.md`). Sinon, l'ISO est dans les **Artifacts** de l'exécution.

Le numéro de version est dans le fichier `VERSION`.

### Sur Debian / Ubuntu
```bash
git clone https://github.com/axiom-unit/Axiom-os.git
cd Axiom-os
chmod +x build.sh config/hooks/live/* config/includes.chroot/usr/local/bin/*
sudo bash ./build.sh            # ou : sudo bash ./build.sh lite   /   dev
```
Prévoir environ 15 Go libres. L'ISO est générée dans le dossier courant.

### Tester sans risque (QEMU)
```bash
qemu-img create -f qcow2 axiom-test.qcow2 20G
qemu-system-x86_64 -enable-kvm -cpu host -m 3G -smp 2 \
  -bios /usr/share/ovmf/OVMF.fd -vga virtio \
  -cdrom axiom-os-2.0-amd64.hybrid.iso \
  -drive file=axiom-test.qcow2,format=qcow2
```

---

## Documentation

- [FAQ](help/FAQ.md) · [Dépannage](help/TROUBLESHOOTING.md)
- [Contribuer](CONTRIBUTING.md) · [Journal des modifications](CHANGELOG.md)
- [English documentation](README.en.md)

## Structure du projet

```
VERSION                          Numéro de version
CHANGELOG.md                     Journal des modifications
build.sh                         Script de build (live-build) : ./build.sh [standard|lite|dev]
variants/                        Différences des variantes Lite et Dev
help/                            FAQ et dépannage (français et anglais)
.github/                         Workflow de build, modèles de tickets et de Pull Requests
docs/                            Site GitHub Pages (français et anglais) et captures d'écran
config/
├── package-lists/               Paquets inclus dans l'ISO
├── hooks/live/                  Scripts exécutés pendant le build
├── axiom-boot/                  Thème du menu de démarrage de l'ISO
└── includes.chroot/             Fichiers copiés tels quels dans le système
    ├── etc/                     Réglages (sysctl, zram, TLP, Firefox, LightDM, Calamares…)
    └── usr/
        ├── local/bin/           axiom-tweaks, axiom-welcome, axiom-upgrade, axiom-hwdetect…
        ├── local/lib/axiom/     Traductions (axiom_i18n.py)
        └── share/               Fonds d'écran, thèmes d'accent, sons, icônes
```

## Personnaliser

- **Ajouter un logiciel** : ajoutez son nom dans `config/package-lists/axiom.list.chroot`.
- **Changer un réglage système** : ajoutez ou modifiez un fichier sous `config/includes.chroot/etc/`. Pour qu'il soit aussi appliqué par l'outil de mise à jour, ajoutez son chemin à la liste `PAYLOAD` de `axiom-upgrade-core`.
- **Traduire une chaîne de l'interface** : ajoutez-la à `axiom_i18n.py`.
- **Adapter à une autre machine** : la détection du matériel est dans `axiom-hwdetect` ; les réglages d'énergie dans `config/includes.chroot/etc/tlp.d/`.

> 💡 Si vous envoyez des fichiers via l'interface web de GitHub, les dossiers cachés (commençant par un point) peuvent être ignorés. Préférez `git` pour les gros changements.

---

## État du projet

Axiom OS est un projet communautaire et expérimental, **testé en priorité sur l'IdeaPad 1 15IGL7**. D'autres machines Intel peuvent fonctionner mais ne sont pas validées. Les retours sont bienvenus via les [Issues](https://github.com/axiom-unit/Axiom-os/issues/new/choose).

## Crédits et mentions

Axiom OS repose sur [Debian GNU/Linux](https://www.debian.org/), [live-build](https://wiki.debian.org/DebianLive), [XFCE](https://xfce.org/), [Calamares](https://calamares.io/), [Plymouth](https://www.freedesktop.org/wiki/Software/Plymouth/), [Arc](https://github.com/jnsh/arc-theme) et [Papirus](https://github.com/PapirusDevelopmentTeam/papirus-icon-theme). Ce projet n'est ni affilié à Debian ni approuvé par le projet Debian. « Debian » est une marque déposée de Software in the Public Interest, Inc.

---

## Licence

Les fichiers propres à Axiom OS (scripts, réglages, thèmes, fonds d'écran, logo, site) sont distribués sous la **[PolyForm Noncommercial License 1.0.0](LICENSE)**.

- ✅ **Autorisé** : copier ou forker le projet, l'adapter à votre appareil, le modifier pour un usage personnel ou non commercial, à condition de conserver la mention d'auteur.
- ❌ **Interdit sans autorisation** : tout usage commercial, et le fait de se faire passer pour le créateur ou de distribuer une version modifiée sous le nom et le logo « Axiom OS ».

Les règles d'utilisation du nom et du logo sont détaillées dans [NOTICE.md](NOTICE.md). Les logiciels tiers inclus dans l'ISO (Debian, Firefox, XFCE…) gardent leurs propres licences.

## Contribuer

Les modifications se proposent par **Pull Request** et sont validées par l'auteur avant fusion. Lisez le [guide de contribution](CONTRIBUTING.md). En contribuant, vous acceptez que votre travail soit placé sous la même licence.
