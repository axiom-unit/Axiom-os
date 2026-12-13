import QtQuick 2.0;
import calamares.slideshow 1.0;

Presentation {
    id: presentation
    property bool fr: Qt.locale().name.indexOf("fr") === 0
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
        Text { text: presentation.fr ? "Bienvenue dans Axiom OS" : "Welcome to Axiom OS"; color: "#FFFFFF"; font.pixelSize: 28; font.bold: true
                anchors.horizontalCenter: parent.horizontalCenter; y: parent.height * 0.50 }
        Text { text: presentation.fr ? "Votre système est en cours d'installation. Prenez un café, ça ne prend que quelques minutes." : "Your system is being installed. Grab a coffee, it only takes a few minutes."; color: "#94A3B8"; font.pixelSize: 16; horizontalAlignment: Text.AlignHCenter
                width: parent.width * 0.85; wrapMode: Text.WordWrap
                anchors.horizontalCenter: parent.horizontalCenter; y: parent.height * 0.62 }
    }
    Slide {
        Rectangle { anchors.fill: parent; color: "#0B1020" }
        Image { source: "logo.png"; width: 110; height: 110; fillMode: Image.PreserveAspectFit
                 anchors.horizontalCenter: parent.horizontalCenter; y: parent.height * 0.12 }
        Text { text: presentation.fr ? "Léger et rapide" : "Light and fast"; color: "#FFFFFF"; font.pixelSize: 28; font.bold: true
                anchors.horizontalCenter: parent.horizontalCenter; y: parent.height * 0.50 }
        Text { text: presentation.fr ? "Pensé pour 4 Go de RAM : zram, démarrage allégé, réglages adaptés à votre matériel." : "Designed for 4 GB of RAM: zram, lean startup, settings tuned to your hardware."; color: "#94A3B8"; font.pixelSize: 16; horizontalAlignment: Text.AlignHCenter
                width: parent.width * 0.85; wrapMode: Text.WordWrap
                anchors.horizontalCenter: parent.horizontalCenter; y: parent.height * 0.62 }
    }
    Slide {
        Rectangle { anchors.fill: parent; color: "#0B1020" }
        Image { source: "logo.png"; width: 110; height: 110; fillMode: Image.PreserveAspectFit
                 anchors.horizontalCenter: parent.horizontalCenter; y: parent.height * 0.12 }
        Text { text: presentation.fr ? "Autonomie et eMMC préservés" : "Battery life and eMMC protected"; color: "#FFFFFF"; font.pixelSize: 28; font.bold: true
                anchors.horizontalCenter: parent.horizontalCenter; y: parent.height * 0.50 }
        Text { text: presentation.fr ? "Gestion d'énergie TLP, journal en mémoire et moins d'écritures pour ménager votre stockage." : "TLP power management, in-memory logs and fewer writes to spare your storage."; color: "#94A3B8"; font.pixelSize: 16; horizontalAlignment: Text.AlignHCenter
                width: parent.width * 0.85; wrapMode: Text.WordWrap
                anchors.horizontalCenter: parent.horizontalCenter; y: parent.height * 0.62 }
    }
    Slide {
        Rectangle { anchors.fill: parent; color: "#0B1020" }
        Image { source: "logo.png"; width: 110; height: 110; fillMode: Image.PreserveAspectFit
                 anchors.horizontalCenter: parent.horizontalCenter; y: parent.height * 0.12 }
        Text { text: presentation.fr ? "Axiom Tweaks" : "Axiom Tweaks"; color: "#FFFFFF"; font.pixelSize: 28; font.bold: true
                anchors.horizontalCenter: parent.horizontalCenter; y: parent.height * 0.50 }
        Text { text: presentation.fr ? "Après l'installation, ouvrez Axiom Tweaks : énergie, thème, benchmark, diagnostic et applications." : "After installing, open Axiom Tweaks: power, theme, benchmark, diagnostics and apps."; color: "#94A3B8"; font.pixelSize: 16; horizontalAlignment: Text.AlignHCenter
                width: parent.width * 0.85; wrapMode: Text.WordWrap
                anchors.horizontalCenter: parent.horizontalCenter; y: parent.height * 0.62 }
    }
    function onActivate() { }
    function onLeave() { }
}
