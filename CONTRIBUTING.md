# Contribuer à Axiom OS / Contributing to Axiom OS

[Français](#français) · [English](#english)

---

## Français

Merci de votre intérêt ! Axiom OS est un petit projet : toute aide est la bienvenue (bugs, idées, tests sur d'autres machines, traductions, documentation).

### Signaler un problème
1. Regardez d'abord la [FAQ](help/FAQ.md) et le [dépannage](help/TROUBLESHOOTING.md).
2. Ouvrez une [Issue](https://github.com/axiom-unit/Axiom-os/issues/new/choose) avec le modèle « Bug ».
3. Joignez le rapport **Axiom Tweaks → Diagnostic → Copier le rapport** et décrivez votre matériel.

### Proposer une modification
1. Forkez le dépôt et créez une branche.
2. Modifiez les fichiers sous `config/` (voir la structure dans le [README](README.md)).
3. **Testez dans QEMU** : construisez l'ISO (GitHub Actions ou `sudo ./build.sh`), démarrez-la, installez-la sur un disque virtuel et vérifiez que tout fonctionne. Si votre changement touche la mise à jour, testez aussi *Mettre à jour un système installé*.
4. Mettez à jour `CHANGELOG.md` (section de la version en cours).
5. Si vous ajoutez un fichier propre à Axiom, ajoutez son chemin à la liste `PAYLOAD` de `config/includes.chroot/usr/local/bin/axiom-upgrade-core`, pour que la mise à jour hors réinstallation l'applique.
6. Pour une nouvelle chaîne de l'interface, utilisez `_("texte français")` et ajoutez sa traduction dans `config/includes.chroot/usr/local/lib/axiom/axiom_i18n.py`.
7. Ouvrez une Pull Request avec le modèle fourni.

### Conventions
- Le français est la langue d'origine du code et de l'interface ; l'anglais passe par le dictionnaire de traduction.
- Scripts shell : `bash -n` doit passer ; Python : pas de dépendance hors paquets Debian.
- Un paquet ajouté à l'ISO doit exister dans Debian 13 (testez son nom avec `apt-cache policy`).
- Les nouveautés visibles de l'extérieur sont notées dans le `CHANGELOG`.

### Licence
En contribuant, vous acceptez que votre travail soit placé sous la [PolyForm Noncommercial License 1.0.0](LICENSE) du projet. Les règles d'usage du nom et du logo sont dans [NOTICE.md](NOTICE.md).

### Comportement
Soyez respectueux et constructif. Les critiques portent sur le code, jamais sur les personnes.

---

## English

Thanks for your interest! Axiom OS is a small project: all help is welcome (bugs, ideas, testing on other machines, translations, documentation).

### Reporting a problem
1. Check the [FAQ](help/FAQ.en.md) and the [troubleshooting guide](help/TROUBLESHOOTING.en.md) first.
2. Open an [Issue](https://github.com/axiom-unit/Axiom-os/issues/new/choose) with the "Bug" template.
3. Attach the report from **Axiom Tweaks → Diagnostics → Copy report** and describe your hardware.

### Proposing a change
1. Fork the repository and create a branch.
2. Edit the files under `config/` (see the structure in the [README](README.en.md)).
3. **Test in QEMU**: build the ISO (GitHub Actions or `sudo ./build.sh`), boot it, install it to a virtual disk and check that everything works. If your change touches the updater, also test *Update an installed system*.
4. Update `CHANGELOG.md` (current version section).
5. If you add an Axiom-specific file, add its path to the `PAYLOAD` list in `config/includes.chroot/usr/local/bin/axiom-upgrade-core` so the no-reinstall updater applies it.
6. For a new interface string, use `_("French text")` and add its translation to `config/includes.chroot/usr/local/lib/axiom/axiom_i18n.py`.
7. Open a Pull Request using the provided template.

### Conventions
- French is the original language of the code and interface; English goes through the translation dictionary.
- Shell scripts must pass `bash -n`; Python must not depend on anything outside Debian packages.
- A package added to the ISO must exist in Debian 13 (check its name with `apt-cache policy`).
- User-visible changes go in the `CHANGELOG`.

### License
By contributing, you agree that your work is placed under the project's [PolyForm Noncommercial License 1.0.0](LICENSE). Rules for using the name and logo are in [NOTICE.md](NOTICE.md).

### Conduct
Be respectful and constructive. Criticize code, never people.
