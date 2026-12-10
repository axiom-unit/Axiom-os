# Construire et installer Axiom OS depuis Windows

## Méthode A (recommandée) : build dans le cloud avec GitHub, rien à installer
1. Créez un compte gratuit sur github.com, puis « New repository » (nom : axiom-os, Private).
2. Décompressez axiom-os-project.tar.gz (7-Zip le gère) et glissez TOUT le contenu du dossier
   `axiom-os` dans la page du dépôt (« uploading an existing file »), puis « Commit changes ».
   Vérifiez que le dossier `.github/workflows/build.yml` est bien présent (dossier caché sous Windows).
3. Onglet **Actions** → « Build Axiom OS » → **Run workflow**. Attendre 30 à 50 min.
4. Ouvrez l'exécution terminée → section **Artifacts** → téléchargez `axiom-os-iso` (zip, ~2 Go) puis extrayez l'ISO.

## Méthode B : WSL2 (build local)
Dans PowerShell (admin) : `wsl --install -d Debian`, redémarrez, puis dans Debian :
    cp -r /mnt/c/chemin/vers/axiom-os ~/axiom-os && cd ~/axiom-os && sudo ./build.sh
(Travaillez dans ~/, pas dans /mnt/c. En cas d'erreur de montage, utilisez la méthode A.)

## Tester sans risque (optionnel)
VirtualBox : nouvelle VM Linux/Debian 64 bits, 3 Go de RAM, cochez « Activer EFI », démarrez sur l'ISO.

## Créer la clé USB
- **Rufus** : choisir l'ISO, schéma de partition **GPT**, système cible **UEFI**, mode **DD** si proposé.
- ou **balenaEtcher** : ISO → clé → Flash.

## Démarrer sur la clé (IdeaPad 1)
- Éteignez, puis appuyez sur **Fn+F2** (BIOS) ou **F12** (menu de boot) au démarrage.
- Désactivez **Secure Boot** si la clé n'est pas reconnue.
- ⚠ **BitLocker** : si Windows est chiffré, sauvegardez votre clé de récupération
  (account.microsoft.com/devices/recoverykey) AVANT de toucher au BIOS.

## Essayer ou installer
Axiom démarre en mode « live » (rien n'est modifié). Cliquez sur « Installer » dans la page d'accueil
quand vous êtes sûr. L'eMMC fait 116 Go : la double installation avec Windows est possible mais serrée ;
l'option « disque entier » efface Windows.
