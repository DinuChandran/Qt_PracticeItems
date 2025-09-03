import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import QtCharts 2.15

ApplicationWindow {
    visible: true
    width: 900
    height: 450
    title: "Treatment Graph"
    Rectangle {
        anchors.fill: parent
        color: "white"
        ChartView {
            id: chart
            anchors.fill: parent
            antialiasing: true
            backgroundColor: "transparent"
            legend.visible: false // hide default legend (we’ll place labels manually)
            // X-Axis
            ValueAxis {
                id: xAxis
                min: 0
                max: 4
                tickCount: 5
                labelsVisible: true
                titleText: "h"
            }
            // Y-Axis Left (mmHg + mL/min)
            ValueAxis {
                id: yAxisLeft
                min: -400
                max: 400
                tickCount: 9
                labelsVisible: true
                titleText: "mmHg mL/min"
            }
            // Y-Axis Right (UF rate)
            ValueAxis {
                id: yAxisRight
                min: 0
                max: 2.5
                tickCount: 6
                labelsVisible: true
                titleText: "L/h mL/min"
            }
            // Blue Line (Ven/Art)
            LineSeries {
                name: "Ven/Art"
                axisX: xAxis
                axisY: yAxisLeft
                color: "blue"
                width: 2
                XYPoint { x: 0; y: 100 }
                XYPoint { x: 1; y: 120 }
                XYPoint { x: 2; y: 115 }
                XYPoint { x: 3; y: 118 }
                XYPoint { x: 4; y: 116 }
            }
            // Red Line (Qb)
            LineSeries {
                name: "Qb"
                axisX: xAxis
                axisY: yAxisLeft
                color: "red"
                width: 2
                XYPoint { x: 0; y: 50 }
                XYPoint { x: 1; y: 55 }
                XYPoint { x: 2; y: 53 }
                XYPoint { x: 3; y: 54 }
                XYPoint { x: 4; y: 52 }
            }
            // Green Line (UF Rate)
            LineSeries {
                name: "UF rate"
                axisX: xAxis
                axisY: yAxisRight
                color: "green"
                width: 2
                XYPoint { x: 0; y: 0.5 }
                XYPoint { x: 1; y: 1.0 }
                XYPoint { x: 2; y: 1.1 }
                XYPoint { x: 3; y: 1.05 }
                XYPoint { x: 4; y: 1.2 }
            }
            // Black Border Lines (optional, to mimic your screenshot)
            LineSeries {
                name: "Border"
                axisX: xAxis
                axisY: yAxisLeft
                color: "black"
                width: 2
                XYPoint { x: 0; y: -400 }
                XYPoint { x: 4; y: -400 }
            }
        }
        // Custom Labels in Same Place as Screenshot
        Text {
            text: "Ven/Art"
            color: "blue"
            anchors.left: parent.left
            anchors.top: parent.top
            anchors.leftMargin: 20
            anchors.topMargin: 10
            font.pixelSize: 18
        }
        Text {
            text: "Qb"
            color: "red"
            anchors.left: parent.left
            anchors.top: parent.top
            anchors.leftMargin: 120
            anchors.topMargin: 10
            font.pixelSize: 18
        }
        Text {
            text: "UF rate"
            color: "green"
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.rightMargin: 40
            anchors.topMargin: 10
            font.pixelSize: 18
        }
    }
}
