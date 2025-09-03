import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

ApplicationWindow {
    id: window
    visible: true
    width: 1000
    height: 600
    title: "Weather Display"
    color: "#72CDE9"

    property var items: ["London", "Germany", "Chennai", "Osaka", "Tokyo"]

    property var imageList: [
           "qrc:/images/weather.png",
           "qrc:/images/temperature.png",
           "qrc:/images/high-temperature.png",
           "qrc:/images/temp.png",
           "qrc:/images/feelslike.png",
           "qrc:/images/humidity.png",
           "qrc:/images/wind.png",
           "qrc:/images/windspeed.png",
           "qrc:/images/weather4.png"
       ]

    property var textlist: [
            "Weather",
            "Temparature",
            "Hi-Temparature",
            "Low-Temparature",
            "FeelsLike",
            "Humidity",
            "Pressure",
            "WindSpeed",
            "Weather"
    ]

    property var weekdays :[
            "Sun",
            "Mon",
            "Tue",
            "Wed",
            "Thu",
            "Fri",
            "Sat"
    ]

    property var dailyweather : [
            "qrc:/images/dailyweather.png",
            "qrc:/images/dailyweather1.png",
            "qrc:/images/dailyweather2.png",
            "qrc:/images/dailyweather3.png",
            "qrc:/images/dailyweather4.png",
            "qrc:/images/dailyweather5.png",
            "qrc:/images/weather.png",
            "qrc:/images/dailyweather7.png",
    ]



    Rectangle {
        anchors.fill: parent
        radius: 10
        gradient: Gradient {
            //GradientStop { position: 0.0; color: "#1c91B5" }#1a4f6e
            //GradientStop { position: 1.0; color: "#8cd6ed" }#3095cf
            GradientStop { position: 0.0; color: "#3095CF" }
            GradientStop { position: 1.0; color: "#1A4F6E" }
        }
    }
    // ----- Custom Titlebar -----
    Rectangle {
        id: titlebar
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        height: 45
        color: "#105165"
        radius: 10

        RowLayout {
            anchors.fill: parent
            anchors.margins: 8
            spacing: 8

            Text {
                text: "Weather Display"
                color: "White"
                font.pixelSize: 16
                Layout.fillWidth: true
                verticalAlignment: Text.AlignVCenter
                elide: Text.ElideRight
            }

            Button {
                id: minBtn
                hoverEnabled: true
                background: Rectangle {
                    implicitWidth: 30
                    implicitHeight: 28
                    radius: 1
                    color: minBtn.down ? "#535050" : (minBtn.hovered ? "#E84F4F" : "#105765")
                }
                contentItem: Text { text: "—"; color: "#d0d0d0"; anchors.centerIn: parent; font.pixelSize: 16 }
                onClicked: wind.showMinimized()
                ToolTip.visible: hovered
                ToolTip.text: "Minimize"
            }

            Button {
                id: closeBtn
                hoverEnabled: true
                background: Rectangle {
                    implicitWidth: 30
                    implicitHeight: 28
                    radius: 1
                    color: closeBtn.down ? "#535050" : (closeBtn.hovered ? "#E84F4F" : "#105765")
                }
                contentItem: Text { text: "✕"; color: "white"; anchors.centerIn: parent; font.pixelSize: 14 }
                onClicked: Qt.quit()
                ToolTip.visible: hovered
                ToolTip.text: "Close"
            }
        }

        DragHandler {
            onActiveChanged: if(active) win.startSystemMove
        }
    }
    Rectangle {
        anchors.top: titlebar.bottom
        height: 50
        width: 300
        color: "transparent"

        Image {
            //anchors.fill: parent
            id: loc
            anchors.margins: 5
            width: 40
            height: 40
            fillMode: Image.PreserveAspectFit
            source: "qrc:/images/location.png" // Location
        }
      Text {
        x:50
        text: inputField.text
        font.pointSize: 16
        color: "#F3F3CD"
      }
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.top: titlebar.bottom
        anchors.margins: 20
        spacing: 20

        // Custom glossy title bar
        Rectangle {
            Layout.fillWidth: true
            height: 50
            radius: 15
            color: "transparent"
            //gradient: Gradient {
            //    GradientStop { position: 0.0; color: "#4facfe" }
            //    GradientStop { position: 1.0; color: "#00f2fe" }
            //}
            //border.color: "#ffffff44"
            //border.width: 1

            //Text {
            //    anchors.centerIn: parent
            //    text: "Blue Glossy Dashboard"
            //    font.pixelSize: 22
            //    font.bold: true
            //    color: "white"
            //}


               //ColumnLayout {
                   //anchors.centerIn: parent
                   //spacing: 20

                   Frame {
                       id: comboFrame
                       width: 400
                       height: 40
                       padding: 4
                       anchors.horizontalCenter: parent.horizontalCenter
                       anchors.verticalCenter: parent.verticalCenter
                       Text {
                           id: txtcombo
                           text: qsTr("Type or choose...")
                       }
                       background: Rectangle {
                           border.color: "#555"
                           border.width: 1
                           radius: 6
                           color: "#72CDE9"

                           gradient: Gradient {
                               GradientStop { position: 0.0; color: "#4facfe" }
                               GradientStop { position: 1.0; color: "#00f2fe" }
                           }
                       }

                       RowLayout {
                           anchors.fill: parent
                           spacing: 5

                           TextField {
                               id: inputField
                               Layout.fillWidth: true
                               placeholderText: "Type or choose..."
                               color: "#72CDE9"

                               onPressed: {
                                 weatherSelector.receiveCityname(inputField.text)
                                 weatherSelector.getWeather();
                                 console.log(inputField.text)
                                 tileAnim.start()
                               }
                           }

                           Button {
                               id: dropButton
                               text: "▼"
                               onClicked: popup.open()
                           }
                       }
                   }

                   Popup {
                       id: popup
                       x: comboFrame.x
                       y: comboFrame.y + comboFrame.height
                       width: comboFrame.width
                       modal: true
                       focus: true

                       ListView {
                           id: listView
                           anchors.fill: parent
                           model: items
                           delegate: ItemDelegate {
                               text: modelData
                               width: parent.width
                               onClicked: {
                                   inputField.text = modelData
                                   popup.close()
                               }
                           }
                       }
                   }

                   //Button {
                       //text: "Submit"
                       //onClicked: console.log("Selected/Entered value:", inputField.text)
                   //}
               //}
        }



        GridLayout {
            id: grids
            Layout.fillWidth: true
            Layout.fillHeight: true
            columns: 3
            rowSpacing: 20
            columnSpacing: 20

               Repeater {
                   id: repeater
                   model: 9 // number of Rectangles

                   delegate: Rectangle {
                       Layout.fillWidth: true
                       Layout.fillHeight: true
                       radius: 20
                       border.color: "#105165"
                       border.width: 1

                       property alias label: txtGrid.text

                       gradient: Gradient {
                           GradientStop { position: 0.0; color: "#6dd5ed" }
                           GradientStop { position: 1.0; color: "#c1E9F5" }
                       }


                       Column {
                           anchors.right: parent.right
                           anchors.left: parent.width/3
                           spacing: 6
                           Text {
                               text: textlist[index]
                               font.bold: true
                               //anchors.right: parent.right - 20
                               //anchors.top: parent.top - 20
                               font.pixelSize: 12
                               color: "teal"
                           }
                           Text {
                               id: txtGrid
                               text: qsTr("")
                               //anchors.right: parent.right - 20
                               font.pointSize: 12
                               color:  "Grey"
                           }
                       }
                       //opacity: 0.9

                       //Rectangle {
                           //width: parent/2
                           //anchors.left: parent.left
                           //border.color: "#ffffff44"
                           //border.width: 1

                           Image {
                               anchors.fill: parent
                               anchors.margins: 5
                               width: 150
                               height: 150
                               fillMode: Image.PreserveAspectFit
                               source: imageList[index] // set image for each rect

                               //anchors.left: parent.left
                               //anchors.verticalCenter: parent.verticalCenter

                           }

                       //}

                       MouseArea {
                           anchors.fill: parent
                           onClicked: console.log("Clicked rectangle:", index)
                           onPressed: tileAnim.running = true
                       }

                       y: parent.bottom + 100
                       opacity: 0.9

                       Component.onCompleted : SequentialAnimation {
                           id: tileAnim
                           running: true

                           //PauseAnimation {
                               //duration: index * 200
                           //}
                           ParallelAnimation{
                               PropertyAnimation { target: rect; property: "y"; to: 0; duration: 700; easing.type: Easing.OutBounce }
                               PropertyAnimation { target: parent; property: "opacity"; to: 1; duration: 400 }
                           }
                       }

                       //model: [
                       //            Easing.Linear,
                       //            Easing.InQuad,
                       //            Easing.OutQuad,
                       //            Easing.InOutQuad,
                       //            Easing.OutInQuad,
                       //            Easing.InCubic,
                       //            Easing.OutCubic,
                       //            Easing.InOutCubic,
                       //            Easing.InQuart,
                       //            Easing.OutQuart,
                       //            Easing.InExpo,
                       //            Easing.OutCirc,
                       //        ]
                       //
                       //        Slider {
                       //            //orientation: Qt.Vertical
                       //            //Layout.fillHeight: true
                       //            from: 0
                       //            to: 1
                       //            PropertyAnimation on value {
                       //                duration: 3000
                       //                from: 0
                       //                to: 1.1
                       //                loops: Animation.Infinite
                       //                easing.type: modelData
                       //            }
                       //        }
                   }
               }
           }

        // Footer bar
        //RowLayout {
        //    Layout.fillWidth: true
        //    Layout.preferredHeight: 40

        //    Rectangle {
        //        Layout.fillWidth: true
        //        Layout.fillHeight: true
        //        //height: window.height/5
        //        radius: 10
        //        gradient: Gradient {
        //            GradientStop { position: 0.0; color: "#1CB5E0" }
        //            GradientStop { position: 1.0; color: "#000851" }
        //        }

                //Text {
                //    anchors.centerIn: parent
                //    text: "Footer Information - © 2025"
                //    color: "white"
                //}

                GridLayout {
                    id: gridsbtm
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.preferredHeight: 30


                    columns: 7
                    rowSpacing: 20
                    columnSpacing: 20

                       Repeater {
                           id: repeaterbtm
                           model: 7 // number of Rectangles

                           delegate: Rectangle {
                               Layout.fillWidth: true
                               Layout.fillHeight: true
                               radius: 20
                               border.color: "black"
                               border.width: 1

                               //property alias label: txtBtmGrid.text

                               gradient: Gradient {
                                   GradientStop { position: 0.0; color: "#6dd5ed" }
                                   GradientStop { position: 1.0; color: "#c1E9F5" }
                               }

                               Image {
                                   anchors.fill: parent
                                   anchors.margins: 5
                                   width: 150
                                   height: 150
                                   fillMode: Image.PreserveAspectFit
                                   source: dailyweather[index]
                               }

                               Column {
                                   anchors.horizontalCenter: parent.horizontalCenter
                                   spacing: 6

                                   Text {
                                        text: weekdays[index]

                                        font.bold: true
                                        font.pointSize: 12
                                   }
                                   Text {
                                       text: "Hi : " + "\u00B0C"
                                       font.bold: true
                                       //anchors.right: parent.right - 20
                                       //anchors.top: parent.top - 20
                                       font.pixelSize: 11
                                       color: "Grey"
                                   }
                                   Text {
                                       text: "Low : " + "\u00B0C"
                                       //anchors.right: parent.right - 20
                                       font.pointSize: 10
                                       color:  "Grey"
                                   }
                               }
                           }
                       }
                }
            //}
        //}
    }

    Connections {
        target: weatherSelector

        function oncityWeather(description, temparature, feelsLike, tempMin, tempMax, pressure, humidity, windSpeed) {
            repeater.itemAt(0).label = description
            repeater.itemAt(1).label = convertToCelcius(temparature).toFixed(2) + "\u00B0C"
            repeater.itemAt(2).label = convertToCelcius(tempMax).toFixed(2) + "\u00B0C"
            repeater.itemAt(3).label = convertToCelcius(tempMin).toFixed(2) + "\u00B0C"
            repeater.itemAt(4).label = convertToCelcius(feelsLike).toFixed(2) + "\u00B0C"
            repeater.itemAt(5).label = humidity + "%"
            repeater.itemAt(6).label = pressure/100 + "hPa"
            repeater.itemAt(7).label = windSpeed + "km/h"
            repeater.itemAt(8).label = description
        }
    }

    function convertToCelcius(f) {
        return ((f-32) *5) / 9
    }
}
