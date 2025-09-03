import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Shapes 1.15

ApplicationWindow {
    visible: true
    width: 420
    height: 280
    title: "Treatment Panel"

    Shape {
        id: trapezoid
        anchors.centerIn: parent
        width: 360
        height: 200

        ShapePath {
            strokeWidth: 2
            strokeColor: "#cccccc"
            fillColor: "#f0f0f0"

            // Trapezoid path (slanted sides)
            //startX: 40; startY: 0
            //PathLine { x: trapezoid.width - 40; y: 0 }
            //PathLine { x: trapezoid.width; y: trapezoid.height }
            //PathLine { x: 0; y: trapezoid.height }
            //PathLine { x: 40; y: 0 }
            startX: 0; startY: 0
            PathLine { x: 0; y: 0 }
            PathLine { x: trapezoid.width; y: 0 }
            PathLine { x: trapezoid.width - 40; y: trapezoid.height }
            PathLine { x: 40; y: trapezoid.height }
            PathLine { x: 0; y: 0 }
            PathLine { x: 35; y: trapezoid.height-25 }
            PathLine { x: trapezoid.width-35; y: trapezoid.height-25 }
        }

        // Blue header bar
        //Rectangle {
        //    id: header
        //    width: parent.width - 80
        //    height: 35
        //    anchors.top: parent.top
        //    anchors.horizontalCenter: parent.horizontalCenter
        //    radius: 6
        //    color: "#2196f3"

        //    Text {
        //        anchors.centerIn: parent
        //        text: "Treatment"
        //        color: "white"
        //        font.bold: true
        //        font.pointSize: 16
        //    }
        //}

        //Header
        Shape {
                   id: trapezoidinner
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

                       startX: 0; startY: trapezoidinner.height
                       PathLine {x: 0; y: 0}
                       PathLine {x: trapezoidinner.width; y: 0}
                       PathLine {x: trapezoidinner.width - 30; y: trapezoidinner.height}
                       PathLine {x: 30; y: trapezoidinner.height}
                       PathLine {x: 0; y: 0}
                   }

                   Text {
                       anchors.centerIn: parent
                       text: "Post treatment"
                       font.pixelSize: 16
                       color: "white"
                       font.bold: true
                   }
               }

        // Timer text
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.verticalCenter: parent.verticalCenter
            text: "1:00"
            font.pixelSize: 72
            font.bold: true
            color: "black"
        }

        // Bottom label
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            //anchors.bottomMargin: 20
            text: "AK 98"
            font.pixelSize: 22
            color: "gray"
        }
    }
}
