import QtQuick 2.15
import QtQuick.Controls 2.15

ApplicationWindow {
    visible: true
    width: 400
    height: 250
    title: "Rotating Gradient Buttons"

    property int currentIndex: 0

    // Timer to change button every 5s
    Timer {
        interval: 5000
        repeat: true
        running: true
        onTriggered: currentIndex = (currentIndex + 1) % 10
    }

    // Reusable gradient button
    component GradientButton: Rectangle {
        id: btn
        property string label: "Button"
        property int buttonId: 0
        property color c1: "blue"
        property color c2: "lightblue"
        property color h1: "darkblue"
        property color h2: "skyblue"
        property bool hovered: false
        property int btnRad: 0

        width: 220; height: 60
        radius: btnRad
        border.width: 2
        border.color: "#444"

        gradient: Gradient {
            GradientStop {
                position: 0
                color: hovered ? btn.h1 : btn.c1
                Behavior on color { ColorAnimation { duration: 200 } }
            }
            GradientStop {
                position: 1
                color: hovered ? btn.h2 : btn.c2
                Behavior on color { ColorAnimation { duration: 200 } }
            }
        }

        Text {
            anchors.centerIn: parent
            text: btn.label
            color: "white"
            font.pixelSize: 18
        }

        MouseArea {
            anchors.fill: parent
            hoverEnabled: true
            onEntered: btn.hovered = true
            onExited: btn.hovered = false
            onClicked: console.log("Button clicked with id:", btn.buttonId)
        }
    }

    // Loader to display one button at a time
    Loader {
        id: buttonLoader
        anchors.centerIn: parent

        sourceComponent: GradientButton {
            label: buttonData[currentIndex].label
            buttonId: buttonData[currentIndex].id
            c1: buttonData[currentIndex].c1
            c2: buttonData[currentIndex].c2
            h1: buttonData[currentIndex].h1
            h2: buttonData[currentIndex].h2
            btnRad: buttonData[currentIndex].btnRad
        }
    }

    // Button styles (10 different)
    property var buttonData: [
        { id: 1, label: "Aqua", c1: "#43cea2", c2: "#185a9d", h1: "#00c6ff", h2: "#0072ff", btnRad: 50 },
        { id: 2, label: "Orange Fire", c1: "#ff416c", c2: "#ff4b2b", h1: "#f12711", h2: "#f5af19", btnRad: 0 },
        { id: 3, label: "Fresh Green", c1: "#56ab2f", c2: "#a8e063", h1: "#11998e", h2: "#38ef7d", btnRad: 10 },
        { id: 4, label: "Sunset", c1: "#ff7e5f", c2: "#feb47b", h1: "#f857a6", h2: "#ff5858", btnRad: 19 },
        { id: 5, label: "Night Sky", c1: "#0f2027", c2: "#2c5364", h1: "#232526", h2: "#414345", btnRad: 25 },
        { id: 6, label: "Blue Glow", c1: "#3a7bd5", c2: "#00d2ff", h1: "#2193b0", h2: "#6dd5ed", btnRad: 5 },
        { id: 7, label: "Candy", c1: "#ff9a9e", c2: "#fad0c4", h1: "#fbc2eb", h2: "#a6c1ee", btnRad: 13 },
        { id: 8, label: "Purple Mix", c1: "#6a11cb", c2: "#2575fc", h1: "#a044ff", h2: "#6a11cb", btnRad: 22 },
        { id: 9,label: "Rainbow", c1: "#ff0080", c2: "#8a2be2", h1: "#00f260", h2: "#0575e6", btnRad: 50 },
        { id: 10, label: "Steel", c1: "#bdc3c7", c2: "#2c3e50", h1: "#757f9a", h2: "#d7dde8", btnRad: 15 }
    ]
}
