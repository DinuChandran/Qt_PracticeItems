import QtQuick
import QtQuick.Controls

ApplicationWindow {
    visible: true
    width: 400
    height: 300
    title: "Image App (Requires QRC)"

    Column {
        anchors.centerIn: parent
        spacing: 20

        Label {
            text: "App with mandatory QRC image"
            font.pixelSize: 18
        }

        Image {
            source: "qrc:/images/logo.png"   // This requires .qrc!
            width: 150
            height: 150
            fillMode: Image.PreserveAspectFit
        }
    }
}
