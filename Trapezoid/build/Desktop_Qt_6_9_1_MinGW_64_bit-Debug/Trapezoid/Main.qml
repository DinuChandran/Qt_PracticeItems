import QtQuick 2.15
import QtQuick.Window 2.15
import QtQuick.Controls 2.15
import QtQuick.Shapes 1.15
import QtQuick.Layouts 1.15
import Qt.labs.folderlistmodel 2.15

ApplicationWindow {
    visible: true
    width: 1024
    height: 970
    title: "Post Treatment UI"
    color: "white"

    Rectangle { // sliderback
        width: 300
        height: 150
        color: "green"
        radius: 15
        gradient: Gradient {
            orientation: Gradient.Horizontal
            GradientStop { position: 0.0; color: "red" } // Start color at the left
            GradientStop { position: 0.25; color: "red" } // Start color at the left
            GradientStop { position: 0.26; color: "green" } // End color at the right
            GradientStop { position: 0.75; color: "green" } // End color at the right
            GradientStop { position: 0.76; color: "red" } // End color at the right
            GradientStop { position: 1.0; color: "red" } // End color at the right
        }

            Slider {
                id: mySlider
                anchors.bottom: parent.bottom
                spacing: 6
                width: 300
                from: 0; to: 100
                value: 50
            }

            Label {
                text: Math.round(mySlider.value) + " mmHg"
                font.pixelSize: 18
            }

            RowLayout {
                Layout.fillWidth: parent
                anchors.bottom: mySlider.top
                Text {
                    id: txtMin
                    text: "30"
                    //elide: Text.ElideLeft
                    color: "#f0f0f0"
                    anchors.left: parent.left
                    font.bold: true
                }

                Item {
                    Layout.fillWidth: true
                }

                Text {
                    id: txtMax
                    text: "70"
                    //elide: Text.ElideRight
                    color: "#f0f0f0"
                    anchors.right: parent.right
                    font.bold: true
                }
            }
    }

    Rectangle { // repeater rects
        height: 150
        width: 300
        y:160

        radius: 15
        gradient: Gradient {
            orientation: Gradient.Vertical
            GradientStop { position: 0.0; color: "#65CAF6" }// Blue header light
            GradientStop { position: 0.25; color: "#0C8EC6" } // Blue header right
            GradientStop { position: 0.26; color: "#f0f0f0" }
            GradientStop { position: 1.0; color: "#f0f0f0" }
        }

        ColumnLayout {
            anchors.margins: 10
            spacing: 10
            anchors.fill: parent

            // Toolbar
            RowLayout {
                Layout.fillWidth: true
                spacing: 20

                Text {
                    id: txtParamter
                    text: "Parameter"
                    font.pointSize: 18
                    Layout.alignment: Qt.AlignLeft|Qt.AlignHCenter
                    color: "black"
                }

                Item {
                    Layout.fillWidth: true
                }


                Text {
                    id: txtUnit
                    text: "Unit"
                    elide: Text.ElideRight
                    font.pointSize: 18
                    Layout.alignment: Qt.AlignRight|Qt.AlignHCenter
                    color: "gray"
                }
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 20
                Layout.alignment:Qt.AlignHCenter

                Text {
                    id: txtValue
                    text: "0"
                    font.pointSize: 60
                    anchors.fill: parent
                }

                Text {
                    id: txtSubscipt
                    textFormat: Text.RichText
                    text: "H<sub>2</sub>O"
                }
            }
        }
    }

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

    Rectangle { // L/R Valu Rects
        height: 110
        width: 300
        y:440
        color:  "#F5F7F7"
        radius: 10

        RowLayout {
            spacing: 10
            anchors.fill: parent
            anchors.margins: 10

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
                            id: txtDiascanTime
                            text: "09:51"
                            font.pointSize: 12
                            Layout.alignment: Qt.AlignLeft|Qt.AlignHCenter
                            color: "black"
                            font.bold: true
                        }

                        Item {
                            Layout.fillWidth: true
                        }


                        Text {
                            id: txtDiascanHdr2
                            text: "1.0/1.3"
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
                            id: txtDiascanValue
                            text: "240"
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
                            id: txtDiascanUnit
                            text: "mL/min"
                            font.pointSize: 8
                            anchors.fill: parent
                            color: "gray"
                            font.bold: true
                        }
                    }
                }
            }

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
                    id: txtDiascan
                    text: qsTr("Diascan")
                    font.pointSize: 15
                    font.bold: true
                    anchors.centerIn: parent
                    color:  "Blue"
                }
            }
        }
    }
}
