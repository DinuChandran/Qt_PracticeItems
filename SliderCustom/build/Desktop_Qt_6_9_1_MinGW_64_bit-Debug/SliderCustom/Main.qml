import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Window {
    width: 640
    height: 480
    visible: true
    title: qsTr("Hello World")

    Item {
        width: 400
        height: 200

        property int minValue: 30
        property int maxValue: 70
        property int value: 52

        Rectangle {
            id: sliderBackground
            anchors.centerIn: parent
            width: parent.width * 0.9
            height: 80
            radius: 12
            border.color: "gray"
            border.width: 1

            //Row {
            //    anchors.fill: parent
            //    spacing: 0

            //    Rectangle { width: parent.width * 0.25; color: "red" }
            //    Rectangle { width: parent.width * 0.5; color: "green" }
            //    Rectangle { width: parent.width * 0.25; color: "red" }
            //}

            // Pointer indicator
            Rectangle {
                id: pointer
                width: 6
                height: parent.height
                color: "black"
                anchors.bottom: parent.bottom
                x: (value - minValue) / (maxValue - minValue) * parent.width - width/2
            }

            // Min label
            Text {
                text: minValue
                anchors.left: parent.left
                anchors.verticalCenter: parent.verticalCenter
                font.bold: true
                color: "white"
                anchors.margins: 8
            }

            // Max label
            Text {
                text: maxValue
                anchors.right: parent.right
                anchors.verticalCenter: parent.verticalCenter
                font.bold: true
                color: "white"
                anchors.margins: 8
            }
        }

        // Value display at top
        Column {
            anchors.bottom: sliderBackground.top
            anchors.bottomMargin: 8
            anchors.horizontalCenter: sliderBackground.horizontalCenter

            Rectangle {
                width: 120
                height: 40
                radius: 8
                color: "skyblue"
                anchors.horizontalCenter: parent.horizontalCenter

                Text {
                    text: "Venous"
                    anchors.centerIn: parent
                    font.bold: true
                    font.pixelSize: 18
                    color: "black"
                }
            }

            Text {
                text: value
                font.pixelSize: 40
                font.bold: true
                color: "black"
                horizontalAlignment: Text.AlignHCenter
                anchors.horizontalCenter: parent.horizontalCenter
            }

            Text {
                text: "mmHg"
                font.pixelSize: 16
                color: "gray"
                horizontalAlignment: Text.AlignHCenter
                anchors.horizontalCenter: parent.horizontalCenter
            }
        }
    }
}
