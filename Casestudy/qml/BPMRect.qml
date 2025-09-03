import QtQuick 2.15
import QtQuick.Window 2.15
import QtQuick.Controls 2.15
import QtQuick.Shapes 1.15
import QtQuick.Layouts 1.15

Item {
    Rectangle { // L/R Valu Rects
        height: 110
        width: 300
        y:320
        color:  "#F5F7F7"
        radius: 10

        RowLayout {
            spacing: 10
            anchors.fill: parent
            anchors.margins: 10

            Rectangle {
                radius: 10
                height: 90
                width: height


                gradient:Gradient {
                        GradientStop { position: 0.0; color: "#65CAF6" }
                        GradientStop { position: 0.25; color: "#0C8EC6" }
                    }
                Layout.alignment: Qt.AlignVCenter | Qt.AlignLeft

                Text {
                    id: txtBlue
                    text: qsTr("BPM")
                    font.pointSize: 20
                    font.bold: true
                    anchors.centerIn: parent
                    color:  "Blue"
                }
            }

            Rectangle {
                radius: 10
                height: 90
                width: 180
                color: "#f0f0f0"
                Layout.alignment: Qt.AlignVCenter|Qt.AlignLeft

                ColumnLayout {
                    anchors.margins: 10
                    spacing: 10
                    anchors.fill: parent

                    // Toolbar
                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 20

                        Text {
                            id: txtTimeBPM
                            text: "11:02"
                            font.pointSize: 12
                            Layout.alignment: Qt.AlignLeft|Qt.AlignHCenter
                            color: "black"
                            font.bold: true
                        }

                        Item {
                            Layout.fillWidth: true
                        }


                        Text {
                            id: txtBeats
                            text: "❤️82"
                            elide: Text.ElideRight
                            font.pointSize: 12
                            Layout.alignment: Qt.AlignRight|Qt.AlignHCenter
                            color: "black"
                            font.bold: true
                        }
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 20
                        Layout.alignment:Qt.AlignHCenter

                        Text {
                            id: txtBPMValue
                            text: "150/100"
                            font.pointSize: 15
                            anchors.fill: parent
                            font.bold: true
                        }

                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 20
                        Layout.alignment:Qt.AlignHCenter
                        Text {
                            id: txtBPMUnit
                            text: "mm/Hg"
                            font.pointSize: 8
                            anchors.fill: parent
                            color: "gray"
                            font.bold: true
                        }
                    }
                }
            }
        }
    }
}
