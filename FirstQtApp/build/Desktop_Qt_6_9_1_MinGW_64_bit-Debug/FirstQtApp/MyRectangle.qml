import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import "callables.js" as Callables

Window {
    width: 455
    height: 500
    visible: true
    title: "Absolute Path Slideshow"
    Grid {
        columns: 3
        rows: 3
        spacing: 2

        Rectangle {
            id: rct1
            color: "red"; width: 150; height: 150
        }
        Rectangle {
            id: rct2
            color: "green"; width: 150; height: 150
        }
        Rectangle {
            id: rct3
            color: "blue"; width: 150; height: 150
        }
        Rectangle {
            id: rct4
            color: "cyan"; width: 150; height: 150
        }
        Rectangle {
            id: rct5
            color: "coral"; width: 150; height: 150
        }
        Rectangle {
            id: rct6
            color: "magenta"; width: 150; height: 150
        }
        Rectangle {
            id: rct7
            color: "teal"; width: 150; height: 150
        }
        Rectangle {
            id: rct8
            color: "yellow"; width: 150; height: 150
        }
        Rectangle {
            id: rct9
            color: "purple"; width: 150; height: 150
        }
    }

    RoundButton {
        id: btn1
        width: 100
        height: 40
        radius: 40
        text: "Shuffle"
        anchors.bottom: parent.bottom


        onClicked: {
            //rct1.color = Callables.getRandomColor()
            //rct2.color = Callables.getRandomColor()
            //rct3.color = Callables.getRandomColor()
            //rct4.color = Callables.getRandomColor()
            //rct5.color = Callables.getRandomColor()
            //rct6.color = Callables.getRandomColor()
            //rct7.color = Callables.getRandomColor()
            //rct8.color = Callables.getRandomColor()
            //rct9.color = Callables.getRandomColor()

            var rcolor = rct1.color
            rct1.color = rct2.color
            rct2.color = rct3.color
            rct3.color = rct4.color
            rct4.color = rct5.color
            rct5.color = rct6.color
            rct6.color = rct7.color
            rct7.color = rct8.color
            rct8.color = rct9.color
            rct9.color = rcolor
        }
    }
}
