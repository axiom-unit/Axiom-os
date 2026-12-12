# Axiom OS

**Un système Linux léger et rapide, réglé pour les petites configurations.**
Basé sur Debian 13 « Trixie » avec le bureau XFCE, et optimisé pour le **Lenovo IdeaPad 1 15IGL7** (Celeron N4120, 4 Go de RAM, eMMC).

🌐 **Site** : https://axiom-unit.github.io/Axiom-os/
⬇️ **Télécharger** : [dernière release](https://github.com/axiom-unit/Axiom-os/releases/latest)

---

## Points forts

| | |
|---|---|
| **Mémoire** | zram (swap compressé en zstd), EarlyOOM, bureau allégé : fluide avec 4 Go |
| **Stockage eMMC** | journal en RAM, écritures différées, TRIM hebdomadaire |
| **Autonomie** | TLP, thermald, profils d'énergie en un clic |
| **Graphismes** | Intel UHD 600, accélération vidéo VA-API |
| **Wi-Fi** | Realtek RTL8822CE (pilote `rtw88` du noyau) |
| **Sécurité** | pare-feu `ufw` actif, mises à jour de sécurité automatiques |
| **Navigateur** | Firefox ESR préréglé (vidéo matérielle, uBlock Origin, réglages mémoire) |
| **Identité** | menu de démarrage, écran Plymouth, installateur et thème Axiom |

### Axiom Tweaks

Un outil intégré avec 5 onglets : **Général** (énergie, compositeur, nettoyage, mises à jour), **Apparence** (mode sombre, fonds d'écran, disposition du bureau), **Avancé** (swappiness, programmes au démarrage), **Diagnostic** (Wi-Fi, santé de l'eMMC, GPU, temps de démarrage, rapport copiable) et **Logiciels** (applications Flatpak en un clic).

---

## Installer Axiom OS

1. Téléchargez l'ISO depuis la [page des Releases](https://github.com/axiom-unit/Axiom-os/releases/latest) et vérifiez son empreinte avec `SHA256SUMS.txt`.
2. Créez une clé USB avec **Rufus** (GPT, UEFI) ou **balenaEtcher**. Sous Linux : `sudo dd if=axiom-os-amd64.hybrid.iso of=/dev/sdX bs=4M status=progress conv=fsync`.
3. Démarrez dessus (**F12** sur l'IdeaPad) et choisissez *Axiom OS – Démarrer*. En cas d'écran noir, utilisez *Graphismes sûrs*. Désactivez Secure Boot si la clé n'est pas reconnue.
4. Essayez le système en mode live (mot de passe : `live`), puis lancez **Installer Axiom OS**.

> ⚠️ **Sauvegardez vos données.** L'option « disque entier » efface tout, Windows compris. Si votre Windows est chiffré avec BitLocker, notez votre clé de récupération avant de modifier le BIOS.

Un guide détaillé pour Windows est disponible dans [README-WINDOWS.md](README-WINDOWS.md).

---

## Construire l'ISO soi-même

### Avec GitHub Actions (aucune installation)
1. Forkez ou copiez le dépôt.
2. **Actions → Build Axiom OS → Run workflow**.
3. Cochez *Publier l'ISO dans une Release GitHub* pour créer une release publique avec son empreinte SHA256. Sinon, l'ISO est dans les **Artifacts** de l'exécution.

### Sur Debian / Ubuntu
```bash
git clone https://github.com/axiom-unit/Axiom-os.git
cd Axiom-os
chmod +x build.sh config/hooks/live/* config/includes.chroot/usr/local/bin/*
sudo bash ./build.sh
```
Prévoir environ 15 Go libres. L'ISO est générée dans le dossier courant.

### Tester sans risque (QEMU)
```bash
qemu-img create -f qcow2 axiom-test.qcow2 20G
qemu-system-x86_64 -enable-kvm -cpu host -m 3G -smp 2 \
  -bios /usr/share/ovmf/OVMF.fd -vga virtio \
  -cdrom axiom-os-amd64.hybrid.iso \
  -drive file=axiom-test.qcow2,format=qcow2
```

---

## Structure du projet

```
build.sh                         Script de build (live-build)
.github/workflows/build.yml      Build automatique + Release
docs/                            Site GitHub Pages
config/
├── package-lists/               Paquets inclus dans l'ISO
├── hooks/live/                  Scripts exécutés pendant le build
│                                (identité, Plymouth, GRUB, pare-feu, menu de boot)
├── axiom-boot/                  Thème du menu de démarrage de l'ISO
└── includes.chroot/             Fichiers copiés tels quels dans le système
    ├── etc/                     Réglages (sysctl, zram, TLP, Firefox, Calamares…)
    └── usr/
        ├── local/bin/           axiom-tweaks, axiom-welcome…
        └── share/               Fonds d'écran, thèmes, disposition du bureau
```

## Personnaliser

- **Ajouter un logiciel** : ajoutez son nom dans `config/package-lists/axiom.list.chroot`.
- **Changer un réglage système** : ajoutez ou modifiez un fichier sous `config/includes.chroot/etc/`.
- **Adapter à une autre machine** : les réglages propres à l'IdeaPad (TLP, modprobe Wi-Fi, profils d'énergie) sont dans `config/includes.chroot/etc/` et `axiom-tweaks`.

> 💡 Si vous envoyez des fichiers via l'interface web de GitHub, les dossiers cachés (commençant par un point) peuvent être ignorés. Le projet évite ce cas, mais préférez `git` pour les gros changements.

---

## État du projet

Axiom OS est un projet communautaire et expérimental, **testé en priorité sur l'IdeaPad 1 15IGL7**. D'autres machines Intel peuvent fonctionner mais ne sont pas validées. Les retours sont bienvenus via les [Issues](https://github.com/axiom-unit/Axiom-os/issues).

## Crédits et mentions

Axiom OS repose sur [Debian GNU/Linux](https://www.debian.org/), [live-build](https://wiki.debian.org/DebianLive), [XFCE](https://xfce.org/), [Calamares](https://calamares.io/), [Plymouth](https://www.freedesktop.org/wiki/Software/Plymouth/), [Arc](https://github.com/jnsh/arc-theme) et [Papirus](https://github.com/PapirusDevelopmentTeam/papirus-icon-theme). Ce projet n'est ni affilié à Debian ni approuvé par le projet Debian. « Debian » est une marque déposée de Software in the Public Interest, Inc.

---

## Licence

Les fichiers propres à Axiom OS (scripts, réglages, thèmes, fonds d'écran, logo, site) sont distribués sous la **[PolyForm Noncommercial License 1.0.0](LICENSE)**.

- ✅ **Autorisé** : copier ou forker le projet, l'adapter à votre appareil, le modifier pour un usage personnel ou non commercial, à condition de conserver la mention d'auteur.
- ❌ **Interdit sans autorisation** : tout usage commercial, et le fait de se faire passer pour le créateur ou de distribuer une version modifiée sous le nom et le logo « Axiom OS ».

Les règles d'utilisation du nom et du logo sont détaillées dans [NOTICE.md](NOTICE.md). Les logiciels tiers inclus dans l'ISO (Debian, Firefox, XFCE…) gardent leurs propres licences.

## Contribuer

Les modifications se proposent par **Pull Request** et sont validées par l'auteur avant fusion. En contribuant, vous acceptez que votre travail soit placé sous la même licence.
