import QtQuick

Window {
    minimumWidth: 260
    minimumHeight: 380
    maximumWidth: minimumWidth
    maximumHeight: minimumHeight
    visible: true
    title: qsTr("Guitar Pedal")

    Image {
        id: pedalBackground
        source: "assets/Guitar-Pedal-Background.png"
        anchors.fill: parent
    }

    Item{
        anchors.fill: parent
        anchors.leftMargin: 15
        anchors.rightMargin: 15
        anchors.topMargin: 17
        anchors.bottomMargin: 17

        component ScrewImage: Image {
            source: "assets/Screw.png"
        }

        ScrewImage {
            anchors.top: parent.top
            anchors.left: parent.left
        }
        ScrewImage {
            anchors.top: parent.top
            anchors.right: parent.right
        }
        ScrewImage {
            anchors.bottom: parent.bottom
            anchors.left: parent.left
        }
        ScrewImage {
            anchors.bottom: parent.bottom
            anchors.right: parent.right
        }

        FontLoader {
            id: russoFontLoader
            source: "fonts/RussoOne-Regular.ttf"
        }

        FontLoader {
            id: prismaFontLoader
            source: "fonts/Prisma.ttf"
        }

        component InfoText: Column {
            id: infoLabel
            spacing: 5

            property alias text: label.text
            property alias font: label.font
            property int lineWidth: 200
            property int lineHeight: 2
            property color lineColor: "#191919"

            anchors.top: parent.verticalCenter
            anchors.topMargin: 16
            anchors.horizontalCenter: parent.horizontalCenter

            Rectangle {
                width: infoLabel.lineWidth
                height: infoLabel.lineHeight
                color: infoLabel.lineColor
            }

            Text {
                id: label
                text: qsTr("TIME BLENDER")
                font.pixelSize: 18
                anchors.horizontalCenter: parent.horizontalCenter
            }

            Rectangle {
                width: infoLabel.lineWidth
                height: infoLabel.lineHeight
                color: infoLabel.lineColor
            }
        }
    }
}
