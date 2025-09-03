#ifndef EXCELREADER_H
#define EXCELREADER_H

#include <QObject>
#include <QVariantList>

class ExcelReader : public QObject {
    Q_OBJECT
    Q_PROPERTY(QVariantList xData READ xData NOTIFY dataChanged)
    Q_PROPERTY(QVariantList yData READ yData NOTIFY dataChanged)

public:
    explicit ExcelReader(QObject *parent = nullptr);

    Q_INVOKABLE void loadExcel(const QString &filePath);

    QVariantList xData() const { return m_xData; }
    QVariantList yData() const { return m_yData; }

signals:
    void dataChanged();

private:
    QVariantList m_xData;
    QVariantList m_yData;
};

#endif // EXCELREADER_H
