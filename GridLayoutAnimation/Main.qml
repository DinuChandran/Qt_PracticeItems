import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

ApplicationWindow {
    id: window
    visible: true
    width: 1000
    height: 600
    title: "Glossy Peculiar Dashboard"
    color: "#0d1b2a" // dark navy background

    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#1e3c72" }
            GradientStop { position: 1.0; color: "#2a5298" }
        }
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 20

        // Custom glossy title bar
        Rectangle {
            Layout.fillWidth: true
            height: 60
            radius: 15
            gradient: Gradient {
                GradientStop { position: 0.0; color: "#4facfe" }
                GradientStop { position: 1.0; color: "#00f2fe" }
            }
            border.color: "#ffffff44"
            border.width: 1

            Text {
                anchors.centerIn: parent
                text: "Blue Glossy Dashboard"
                font.pixelSize: 22
                font.bold: true
                color: "white"
            }
        }

        // Dashboard body
        GridLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            columns: 3
            rowSpacing: 20
            columnSpacing: 20

            Repeater {
                model: 9
                delegate: Rectangle {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    radius: 20
                    border.color: "#ffffff44"
                    border.width: 1
                    gradient: Gradient {
                        GradientStop { position: 0.0; color: "#6dd5ed" }
                        GradientStop { position: 1.0; color: "#2193b0" }
                    }
                    opacity: 0.9

                    MouseArea {
                        anchors.fill: parent
                        onPressed: tileAnim.running = true
                    }

                    Column {
                        anchors.centerIn: parent
                        spacing: 6
                        Text {
                            text: "Metric " + (index+1)
                            font.bold: true
                            font.pixelSize: 18
                            color: "white"
                        }
                        Text {
                            text: Math.round(Math.random()*100)
                            font.pixelSize: 26
                            color: "yellow"
                        }
                    }

                    // Animation effect
                    SequentialAnimation {
                        id: tileAnim
                        running: false
                        PropertyAnimation { target: parent; property: "scale"; to: 0.9; duration: 120; easing.type: Easing.InOutQuad }
                        PropertyAnimation { target: parent; property: "scale"; to: 1.0; duration: 120; easing.type: Easing.InOutQuad }
                    }
                }
            }
        }

        // Footer bar
        RowLayout {
            Layout.fillWidth: true
            Layout.preferredHeight: 40

            Rectangle {
                Layout.fillWidth: true
                Layout.fillHeight: true
                radius: 10
                gradient: Gradient {
                    GradientStop { position: 0.0; color: "#1CB5E0" }
                    GradientStop { position: 1.0; color: "#000851" }
                }

                Text {
                    anchors.centerIn: parent
                    text: "Footer Information - © 2025"
                    color: "white"
                }
            }
        }
    }
}
