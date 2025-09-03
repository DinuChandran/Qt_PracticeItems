import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

ApplicationWindow {
    visible: true
    width: 420
    height: 360
    title: "SQLite People Example"

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 12
        spacing: 8

        RowLayout {
            Layout.fillWidth: true
            spacing: 8
            TextField {
                id: nameEdit
                Layout.fillWidth: true
                placeholderText: "Enter a name"
            }
            TextField {
                id: ageEdit
                Layout.fillWidth: true
                placeholderText: "Enter age"
            }
            Button {
                text: "Add"
                onClicked: {
                    if (nameEdit.text.length > 0) {
                        dbManager.addPerson(nameEdit.text)
                        nameEdit.text = ""
                    }
                    if (ageEdit.text.length > 0) {
                        dbManager.addPerson(ageEdit.text)
                        ageEdit.text = ""
                    }
                }
            }
            Button {
                text: "Clear"
                onClicked: dbManager.clearPeople()
            }
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            color: "#101217"
            radius: 8
            border.color: "#2c2f36"

            ListView {
                anchors.fill: parent
                anchors.margins: 8
                clip: true
                model: dbManager.peopleModel
                delegate: Row {
                    spacing: 16
                    height: 28
                    Text { text: String(id); color: "#ddd"; width: 40; horizontalAlignment: Text.AlignRight }
                    Text { text: name; color: "#ddd" }
                    Text { text: age; color: "#ddd" }
                }
            }
        }
    }
}
