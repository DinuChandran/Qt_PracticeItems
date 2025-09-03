import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Shapes 1.15

Item {
    id: trapezoidItem
    visible: true
    width: 420
    height: 280

    Shape {
        id: trapezoid
        anchors.centerIn: parent
        width: 360
        height: 200

        ShapePath {
            strokeWidth: 2
            strokeColor: "#cccccc"
            fillColor: "#f0f0f0"

            startX: 0; startY: 0
            PathLine { x: 0; y: 0 }
            PathLine { x: trapezoid.width; y: 0 }
            PathLine { x: trapezoid.width - 40; y: trapezoid.height }
            PathLine { x: 40; y: trapezoid.height }
            PathLine { x: 0; y: 0 }
            PathLine { x: 35; y: trapezoid.height-25 }
            PathLine { x: trapezoid.width-35; y: trapezoid.height-25 }
        }

        //Blue Header
        Shape {
            id: trapezoidHeader
            anchors.top: parent.top
            anchors.horizontalCenter: parent.horizontalCenter
            width: parent.width
            height: 35

            ShapePath {
                strokeWidth: 0
                fillGradient: LinearGradient {
                    x1: 0; y1: 0
                    x2: trapezoid.width; y2: 0
                    GradientStop { position: 0.0; color: "#65CAF6" }
                    GradientStop { position: 1.0; color: "#0C8EC6" }
                }

                startX: 0; startY: trapezoidHeader.height
                PathLine {x: 0; y: 0}
                PathLine {x: trapezoidHeader.width; y: 0}
                PathLine {x: trapezoidHeader.width - 30; y: trapezoidHeader.height}
                PathLine {x: 30; y: trapezoidHeader.height}
                PathLine {x: 0; y: 0}
            }

            Text {
                id: txtHeader
                anchors.centerIn: parent
                text: "Post treatment"
                font.pixelSize: 16
                color: "white"
                font.bold: true
            }
        }

        // Timer text
        Text {
            id: txtTime
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.verticalCenter: parent.verticalCenter
            text: "1:00"
            font.pixelSize: 72
            font.bold: true
            color: "black"
        }

        // Bottom label
        Text {
            id: txtBottom
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            //anchors.bottomMargin: 20
            text: "AK 98"
            font.pixelSize: 22
            color: "gray"
        }
    }
}
