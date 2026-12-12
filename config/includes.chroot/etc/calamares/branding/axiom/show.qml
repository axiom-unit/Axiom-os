import QtQuick 2.0;
import calamares.slideshow 1.0;

Presentation {
    id: presentation
    Timer {
        interval: 6000
        running: presentation.activatedInCalamares
        repeat: true
        onTriggered: presentation.goToNextSlide()
    }
    Slide {
        Rectangle { anchors.fill: parent; color: "#0B1020" }
        Image { source: "logo.png"; width: 110; height: 110; fillMode: Image.PreserveAspectFit
                 anchors.horizontalCenter: parent.horizontalCenter; y: parent.height * 0.12 }
        Text { text: "Bienvenue dans Axiom OS"; color: "#FFFFFF"; font.pixelSize: 28; font.bold: true
                anchors.horizontalCenter: parent.horizontalCenter; y: parent.height * 0.50 }
        Text { text: "Votre système est en cours d'installation.
Prenez un café, ça ne prend que quelques minutes."; color: "#94A3B8"; font.pixelSize: 16; horizontalAlignment: Text.AlignHCenter
                width: parent.width * 0.85; wrapMode: Text.WordWrap
                anchors.horizontalCenter: parent.horizontalCenter; y: parent.height * 0.62 }
    }
    Slide {
        Rectangle { anchors.fill: parent; color: "#0B1020" }
        Image { source: "logo.png"; width: 110; height: 110; fillMode: Image.PreserveAspectFit
                 anchors.horizontalCenter: parent.horizontalCenter; y: parent.height * 0.12 }
        Text { text: "Léger et rapide"; color: "#FFFFFF"; font.pixelSize: 28; font.bold: true
                anchors.horizontalCenter: parent.horizontalCenter; y: parent.height * 0.50 }
        Text { text: "Pensé pour 4 Go de RAM : zram, démarrage allégé,
tout est réglé pour votre processeur."; color: "#94A3B8"; font.pixelSize: 16; horizontalAlignment: Text.AlignHCenter
                width: parent.width * 0.85; wrapMode: Text.WordWrap
                anchors.horizontalCenter: parent.horizontalCenter; y: parent.height * 0.62 }
    }
    Slide {
        Rectangle { anchors.fill: parent; color: "#0B1020" }
        Image { source: "logo.png"; width: 110; height: 110; fillMode: Image.PreserveAspectFit
                 anchors.horizontalCenter: parent.horizontalCenter; y: parent.height * 0.12 }
        Text { text: "Autonomie et eMMC préservés"; color: "#FFFFFF"; font.pixelSize: 28; font.bold: true
                anchors.horizontalCenter: parent.horizontalCenter; y: parent.height * 0.50 }
        Text { text: "Gestion d'énergie TLP, journal en mémoire
et moins d'écritures pour ménager votre stockage."; color: "#94A3B8"; font.pixelSize: 16; horizontalAlignment: Text.AlignHCenter
                width: parent.width * 0.85; wrapMode: Text.WordWrap
                anchors.horizontalCenter: parent.horizontalCenter; y: parent.height * 0.62 }
    }
    Slide {
        Rectangle { anchors.fill: parent; color: "#0B1020" }
        Image { source: "logo.png"; width: 110; height: 110; fillMode: Image.PreserveAspectFit
                 anchors.horizontalCenter: parent.horizontalCenter; y: parent.height * 0.12 }
        Text { text: "Axiom Tweaks"; color: "#FFFFFF"; font.pixelSize: 28; font.bold: true
                anchors.horizontalCenter: parent.horizontalCenter; y: parent.height * 0.50 }
        Text { text: "Après l'installation, ouvrez Axiom Tweaks pour changer
le profil d'énergie ou nettoyer le système en un clic."; color: "#94A3B8"; font.pixelSize: 16; horizontalAlignment: Text.AlignHCenter
                width: parent.width * 0.85; wrapMode: Text.WordWrap
                anchors.horizontalCenter: parent.horizontalCenter; y: parent.height * 0.62 }
    }
    function onActivate() { }
    function onLeave() { }
}
