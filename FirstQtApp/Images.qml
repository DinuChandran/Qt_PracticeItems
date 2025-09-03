import QtQuick
import QtQuick.Window
import QtQuick.Controls

Window {
    width: 640
    height: 480
    visible: true
    title: "Absolute Path Slideshow"

    // List of absolute paths
    property var images: [
         "file:///C:/images/chennai.jpg",
         "file:///C:/images/branding.jpg",
         "file:///C:/images/ecommerce.jpg",
         "file:///C:/images/films.jpg",
         "file:///C:/images/mumbai.jpg",
         "file:///C:/images/Hyderabad.jpg",

    ]
    property int index: 0

    Image {
        id: img
        anchors.fill: parent
        fillMode: Image.PreserveAspectFit
        source: images[index]
    }

    Timer {
        interval: 2000   // 2 seconds
        running: true
        repeat: true
        onTriggered: {
            index = (index + 1) % images.length
            img.source = images[index]
        }
    }
}
