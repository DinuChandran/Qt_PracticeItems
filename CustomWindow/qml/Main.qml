import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import Qt.labs.folderlistmodel 2.15
import Qt.labs.platform 1.1 as Platform

ApplicationWindow {
    id: wind
    width: 1024
    height:700
    visible: true
    flags: Qt.FramelessWindowHint | Qt.Window
    color: "transparent"
    title: "Custom Text\\Image Viewer Window"

    property int currentIndex: 0
    property var files: [] // List of files from open folder

    // Backplate
    Rectangle {
        anchors.fill: parent
        radius: 10
        color: "#757f9a"
        border.color: "#535050"
        border.width: 4
    }

    // ----- Custom Titlebar -----
    Rectangle {
        id: titlebar
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        height: 45
        color: "#3B4068"
        radius: 10

        RowLayout {
            anchors.fill: parent
            anchors.margins: 8
            spacing: 8

            Text {
                text: "Custom Text\\Image Viewer Window"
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
                    color: minBtn.down ? "#535050" : (minBtn.hovered ? "#E84F4F" : "#6B6666")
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
                    color: closeBtn.down ? "#535050" : (closeBtn.hovered ? "#E84F4F" : "#6B6666")
                }
                contentItem: Text { text: "✕"; color: "white"; anchors.centerIn: parent; font.pixelSize: 14 }
                onClicked: Qt.quit()
                ToolTip.visible: hovered
                ToolTip.text: "Close"
            }
        }

        MouseArea {
            anchors.fill: parent
            onPressed: wind.startSystemMove()
        }
    }

    // ----- Main Layout -----
    ColumnLayout {
        anchors.top: titlebar.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.margins: 10
        spacing: 10

        // Toolbar
        RowLayout {
            Layout.fillWidth: true
            spacing: 12

            Button {
                id: openBtn
                text: "📂 Open Folder"
                hoverEnabled: true
                background: Rectangle {
                    implicitWidth: 120
                    implicitHeight: 40
                    radius: 10
                    color: openBtn.down ? "#757f9a" : (openBtn.hovered ? "#757f9a" : "#2c3e50")
                }
                contentItem: Text { text: openBtn.text; color: "White"; anchors.centerIn: parent; font.pixelSize: 14; font.bold: true }
                onClicked: folderDlg.open()
            }

            Button {
                id: prevBtn
                text: "◀ Prev"
                hoverEnabled: true
                enabled: folderModel.count > 0 && currentIndex > 0
                background: Rectangle {
                    implicitWidth: 90
                    implicitHeight: 40
                    radius: 10
                    border.width: 2
                    border.color: "#444"
                    color: prevBtn.enabled ? (prevBtn.down ? "#757f9a" : (prevBtn.hovered ? "#bdc3c7" : "#2c3e50")) : "#2c3e50"
                    //gradient: Gradient {
                    //    GradientStop {
                    //        position: 0
                    //        color: hovered ? "#757f9a" : "#bdc3c7"
                    //        Behavior on color { ColorAnimation { duration: 200 } }
                    //    }
                    //    GradientStop {
                    //        position: 1
                    //        color: hovered ? "#d7dde8" : "#2c3e50"
                    //        Behavior on color { ColorAnimation { duration: 200 } }
                    //    }
                    //}

                    //MouseArea {
                    //    anchors.fill: parent
                    //    hoverEnabled: true
                    //    onEntered: prevBtn.hovered = true
                    //    onExited: prevBtn.hovered = false
                    //    //onClicked: console.log("Button clicked with id:", btn.buttonId)
                    //}
                }
                contentItem: Text { text: prevBtn.text; color: prevBtn.enabled ? "#d7dde8" : "#2c3e50"; anchors.centerIn: parent; font.pixelSize: 14; font.bold: true }
                onClicked: if (currentIndex > 0) currentIndex--
            }

            Button {
                id: nextBtn
                text: "Next ▶"
                hoverEnabled: true
                enabled: folderModel.count > 0 && currentIndex < folderModel.count - 1
                background: Rectangle {
                    implicitWidth: 90
                    implicitHeight: 40
                    radius: 10
                    border.width: 2
                    border.color: "#444"
                    //color: nextBtn.enabled ? (nextBtn.down ? "#757f9a" : (nextBtn.hovered ? "#757f9a" : "#bdc3c7")) : "#2c3e50"
                    color: nextBtn.enabled ? (nextBtn.down ? "#757f9a" : (nextBtn.hovered ? "#bdc3c7" : "#2c3e50")) : "#2c3e50"
                    //gradient: Gradient {
                    //    GradientStop {
                    //        position: 0
                    //        color: hovered ? "#757f9a" : "#bdc3c7"
                    //        Behavior on color { ColorAnimation { duration: 200 } }
                    //    }
                    //    GradientStop {
                    //        position: 1
                    //        color: hovered ? "#d7dde8" : "#2c3e50"
                    //        Behavior on color { ColorAnimation { duration: 200 } }
                    //    }
                    //}
                }
                contentItem: Text { text: nextBtn.text; color: nextBtn.enabled ? "#e6e6e6" : "#666"; anchors.centerIn: parent; font.pixelSize: 14; font.bold: true }
                onClicked: if (currentIndex < files.length - 1) currentIndex++
            }

            Item { Layout.fillWidth: true }

            //Text {
            //    text: folderModel.count > 0 ? (currentIndex + 1) + " / " + folderModel.count : "No images"
            //    color: "#a9b0b8"
            //    verticalAlignment: Text.AlignVCenter
            //}
        }

        RowLayout {
            Layout.fillWidth: true
            spacing: 10
            anchors.horizontalCenter: parent.horizontalCenter

            //ImageContainer
            Rectangle{
                implicitWidth: wind.width / 2

                anchors.top: titlebar.bottom
                anchors.left: parent.left
                anchors.right: parent.width / 2
                anchors.bottom: parent.bottom
                height: 550
                border.width: 2
                border.color: "black"
                color: "gray"
                Layout.fillWidth: true
                Layout.fillHeight: true
                visible: true

                Image{
                    //anchors.fill: parent
                    anchors.margins: 10
                    fillMode: Image.PreserveAspectFit
                    source: files.length > 0 && /\.(png|jpg|jpeg|bmp)$/i.test(files[currentIndex])? files[currentIndex] : ""
                    asynchronous: true
                    cache: false
                    smooth: true
                }
            }

            //Text Container
            //Rectangle{
            //    width: parent.width/2
            //    height: 550
            //    border.width: 2
            //    border.color: "black"
            //    color: "white"
            //    visible: true

                ScrollView {
                    anchors.top: titlebar.bottom
                    anchors.left: wind.width / 2
                    anchors.right: parent.right
                    anchors.bottom: parent.bottom
                    implicitWidth: parent.width / 2

                    TextArea {
                        id: textArea
                        width: wind.width / 2
                        wrapMode: TextArea.Wrap
                        font.pixelSize: 16
                        placeholderText: "Start typing here..."
                        //onTextChanged: isModified = true
                        text:{

                            if(files.length > 0 && /\.(txt)$/i.test(files[currentIndex])){
                                var xhr = new XMLHttpRequest()
                                xhr.open("GET", files[currentIndex], false)
                                xhr.send()
                                return xhr.responseText
                            }
                            return ""
                        }
                    }
                }
            //}
        }
    }

    // ----- Folder Dialog (Qt.labs.platform) -----
    Platform.FolderDialog {
        id: folderDlg
        onAccepted: {
            folderModel.folder = folderDlg.folder      // both are QUrls
            currentIndex = 0
            var folderPath = folderDlg.folder.toString().replace("file:///", "")
            //console.log("Selected Folder:", folderPath )
            files = FileManager.listFiles(folderPath)
        }
    }

    // ----- Folder Model -----
    FolderListModel {
        id: folderModel
        nameFilters: ["*.png", "*.jpg", "*.jpeg", "*.txt"]
        showDirs: false
        sortField: FolderListModel.Name
        sortReversed: false
    }
}
