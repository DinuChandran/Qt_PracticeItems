import QtQuick
import QtQuick.Controls
import "callables.js" as Callables

ApplicationWindow {
    visible: true
    width: 700
    height: 600
    title: "Weather Forcast"

    property var cities: Callables.getCityNames();
    property var rcolor: options.length>0? options[0]:""
    Image {
        anchors.fill: parent
        source: "file:///C:/images/weatherBack.jpg"
        fillMode: Image.PreserveAspectFit
    }



    Grid {
        rows:4
        columns: 4
        spacing: 5
        ComboBox{
              id: combo
              model: cities
              onCurrentTextChanged:  {
                weatherSelector.receiveCityname(combo.currentText)
                weatherSelector.getWeather();
                console.log(combo.currentText)
              }
            }
            //Rectangle{
            //    width:100
            //    height:100
            //    Image {
            //            anchors.fill: parent
            //            source: "file:///C:/images/tempminmax.png"
            //            fillMode: Image.PreserveAspectFit
            //        }
            //}

            Text {
                id: temparatureText
                text: "Getting weather forcast..."
                wrapMode: Text.Wrap
                font.pixelSize: 20
                color: "black"
                horizontalAlignment: Text.AlignHCenter
                visible: true
                x:100
                y:100
            }

            Text {
                id: descriptionText
                text: ""
                font.pixelSize: 16
                color: "black"
                horizontalAlignment: Text.AlignHCenter
                visible: true
                x: 100
                y: 200
            }
        Connections {
            target: weatherSelector

            function onCityWeather(description, temparature) {
                descriptionText.text = description
                temparatureText.text = temparature

            }
        }
    }
}
