import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Dialogs 6.3

ApplicationWindow {
    visible: true
    width: 800
    height: 600
    title: "QML Text Editor (Qt 6)"

    property string currentFile: ""
    property bool isModified: false

    menuBar: MenuBar {
        Menu {
            title: "File"
            MenuItem {
                text: "Open..."
                onTriggered: openDialog.open()
            }

            MenuItem {
                text: "Save As..."
                onTriggered: saveDialog.open()
            }
            MenuItem {
                text: "Exit"
                onTriggered: myMessageBox.open()

            }
        }


        Menu {
            title:  "Edit"
            MenuItem {
                text:  "Copy"
            }

            MenuItem {
                text:  "Cut"
            }

            MenuItem {
                text:  "Paste"
            }
        }

        MessageDialog {
                id: myMessageBox
                title: "Important Message"
                text: "This is the primary message."
                informativeText: "Do you want to proceed with this action?"
                buttons: MessageDialog.Ok | MessageDialog.Cancel
                onAccepted: {
                    console.log("OK button clicked.");
                    // Perform actions when OK is pressed
                    Qt.quit()
                }
                onRejected: {
                    console.log("Cancel button clicked.");
                    // Perform actions when Cancel is pressed
                }
            }
    }

    FileDialog {
        id: openDialog
        title: "Open Text File"
        fileMode: FileDialog.OpenFile
        nameFilters: ["Text files (*.txt)", "All files (*)"]
        onAccepted: {
            currentFile = selectedFile
            editor.text = FileHandler.readFile(currentFile)
            isModified = false
        }
    }

    FileDialog {
        id: saveDialog
        title: "Save File As"
        fileMode: FileDialog.SaveFile
        nameFilters: ["Text files (*.txt)", "All files (*)"]
        onAccepted: {
            currentFile = selectedFile
            if (FileHandler.writeFile(currentFile, editor.text)) {
                isModified = false
            }
        }
    }

    ScrollView {
        anchors.fill: parent
        anchors.margins: 10

        TextArea {
            id: editor
            wrapMode: TextArea.Wrap
            font.pixelSize: 16
            placeholderText: "Start typing here..."
            onTextChanged: isModified = true
        }
    }
}
