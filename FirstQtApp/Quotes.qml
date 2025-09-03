import QtQuick
import QtQuick.Controls

ApplicationWindow {
    visible: true
    width: 1024
    height: 740
    title: "Random Quotes"

    Rectangle {
        anchors.fill: parent
        color: "#222"

        Column {
            anchors.centerIn: parent
            spacing: 100

            Text {
                id: quoteText
                text: "Fetching quote..."
                wrapMode: Text.Wrap
                font.pixelSize: 20
                color: "white"
                horizontalAlignment: Text.AlignHCenter
                //width: parent.width * 0.9
            }

            Text {
                id: authorText
                text: ""
                font.pixelSize: 16
                color: "#ccc"
                horizontalAlignment: Text.AlignHCenter
                //width: parent.width * 0.9
                x: parent/2
                y: parent/3
            }
        }
    }

    Connections {
        target: quoteManager
        function onNewQuote(content, author) {
            quoteText.text = "\"" + content + "\""
            authorText.text = "- " + author
        }
    }
}
