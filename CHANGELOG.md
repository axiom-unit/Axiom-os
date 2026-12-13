# Journal des modifications

Format inspiré de [Keep a Changelog](https://keepachangelog.com/fr/1.1.0/). Le numéro de version courant est dans le fichier `VERSION` ; les notes de chaque Release sont extraites de ce fichier.

## [2.0] - 2026-12-12

### Ajouté
- **Version unique** (`VERSION`) reprise dans le système, l'installateur, le menu de démarrage et le nom de l'ISO (`axiom-os-2.0-…`).
- **Variantes** : *Axiom Lite* (encore plus léger : sans Flatpak, Bluetooth ni émojis, réglages mémoire plus stricts) et *Axiom Dev* (outils de programmation). Choix dans le workflow ou avec `./build.sh lite`.
- **Profils matériels** : détection de la RAM, du stockage (eMMC, SSD, HDD) et du type de machine, avec réglage automatique de zram et de la swappiness.
- **Axiom Tweaks** : onglet *Benchmark* (démarrage, RAM, processeur, disque, historique et comparaison avant/après), **couleurs d'accent**, sons, magasin d'applications amélioré (recherche Flathub, catégories, mises à jour Flatpak), version, variante et profil matériel dans le diagnostic.
- **Verrouillage d'écran** via l'écran de connexion Axiom.
- **Sons discrets** (connexion, notifications, batterie), désactivés par défaut.
- **Interface en anglais** (Axiom Tweaks, accueil, mise à jour, installateur) selon la langue du système, **README et site en anglais**.
- **Documentation** : FAQ, dépannage, guide de contribution, modèles de tickets et de Pull Requests.
- **Releases** : notes de version générées depuis ce fichier, empreinte SHA256 par variante.

### Modifié
- `os-release` est protégé contre l'écrasement par les mises à jour Debian (`dpkg-divert`).
- La page d'accueil n'est plus propre à l'IdeaPad (message et bouton d'installation génériques).

### Déjà livré depuis la 1.0
- Outil de **mise à jour sans réinstaller** depuis la clé live, et outil **Préparer le disque**.
- **Outils de base** : archives (zip, 7z, rar) par clic droit, lecteur PDF, calculatrice, capture d'écran, NTFS/exFAT, téléphones Android, polices d'émojis.
- **Optimisations** : BBR, pages géantes à la demande, `noatime`, arrêt rapide, démarrage sans attente réseau.
- Menu de démarrage et écran Plymouth Axiom, thème GRUB du système installé, bureau moderne (dock centré), bip désactivé, liste des utilisateurs à la connexion.

## [1.0] - 2026-12-10

### Ajouté
- Première version : Debian 13 « Trixie » avec XFCE, optimisée pour le Lenovo IdeaPad 1 15IGL7.
- zram, EarlyOOM, journal en RAM, TLP, thermald, TRIM hebdomadaire, accélération vidéo VA-API.
- Installateur Calamares aux couleurs d'Axiom, Axiom Tweaks (énergie, compositeur, nettoyage), page d'accueil.
- Pare-feu `ufw`, mises à jour de sécurité automatiques, Firefox préréglé.
- Build automatique via GitHub Actions, site GitHub Pages, licence PolyForm Noncommercial.
