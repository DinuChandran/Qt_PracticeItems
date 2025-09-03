import QtQuick
import QtQuick.Controls
import QtCharts

ApplicationWindow {
    visible: true
    width: 800
    height: 600
    title: "Excel Line Chart Example"

    Column {
        anchors.centerIn: parent
        spacing: 10

        Button {
            text: "Load Excel"
            onClicked: {
                // Use absolute path for now
                excelReader.loadExcel("C:/Users/user/Documents/ChartXlsExample/data/chart.xlsx")
            }
        }

        ChartView {
            id: chart
            width: 700
            height: 400
            title: "Excel Line Chart"
            antialiasing: true

            ValueAxis { id: axisX; titleText: "X"; }
            ValueAxis { id: axisY; titleText: "Y"; }

            LineSeries {
                id: series
                axisX: axisX
                axisY: axisY
                name: "Data"
            }

            Connections {
                target: excelReader
                function onDataChanged() {
                    series.clear()

                    var minX = Number.MAX_VALUE
                    var maxX = Number.MIN_VALUE
                    var minY = Number.MAX_VALUE
                    var maxY = Number.MIN_VALUE

                    for (var i = 0; i < excelReader.xData.length; ++i) {
                        var x = Number(excelReader.xData[i])
                        var y = Number(excelReader.yData[i])
                        series.append(x, y)
                        console.log(x,y)
                        if (x < minX) minX = x
                        if (x > maxX) maxX = x
                        if (y < minY) minY = y
                        if (y > maxY) maxY = y
                        console.log(minX,maxX,minY,maxY)
                    }

                    // Expand ranges slightly to show nicely
                    axisX.min = Number(minX) - 1
                    axisX.max = Number(maxX) + 1
                    axisY.min = Number(minY) - 1
                    axisY.max = Number(maxY) + 1
                    console.log(axisX.min,axisX.max,axisY.min,axisY.max)
                }
            }

        }
    }
}
