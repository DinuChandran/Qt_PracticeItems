#include "ExcelReader.h"
#include <xlsxdocument.h>
#include <QFile> // from QXlsx

ExcelReader::ExcelReader(QObject *parent) : QObject(parent) {}

void ExcelReader::loadExcel(const QString &filePath) {
    qInfo() << "This function is called";
    if (!QFile::exists(filePath)) {
        qWarning() << "Excel file not found at:" << filePath;
        return;
    }
    QXlsx::Document xlsx(filePath);
    if (!xlsx.isLoadPackage()) {
        qWarning() << "Failed to open Excel file:" << filePath;
        return;
    }
    m_xData.clear();
    m_yData.clear();

    int row = 2; // assuming row 1 has headers
    while (!xlsx.read(row, 1).isNull()) {
        m_xData << xlsx.read(row, 1);  // first column
        m_yData << xlsx.read(row, 2);  // second column
        row++;
        qInfo() << m_xData<< " " << m_yData;
    }

    emit dataChanged();
}
