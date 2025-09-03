import QtQuick
import QtQuick.Window
import QtQuick.Controls

Window {
    width: 1280
    height: 720
    visible: true
    title: "Image Slideshow"

    Image {
        id: img
        anchors.fill: parent
        fillMode: Image.PreserveAspectFit
    }

    Connections {
        target: slideHandler
        onMessageChanged: img.source = message
    }
}
