#ifndef WEATHERSELECTOR_H
#define WEATHERSELECTOR_H

#include <QObject>
#include <QNetworkAccessManager>
#include <QNetworkReply>
#include <QTimer>

struct Forcast
{
    Q_GADGET // Use Q_GADGET for non-QObject derived structs
    Q_PROPERTY(long longitude MEMBER longitude)
    Q_PROPERTY(long latitude MEMBER latitude)
    Q_PROPERTY(QString description MEMBER description)
    Q_PROPERTY(long temparature MEMBER temparature)
    Q_PROPERTY(long feelsLike MEMBER feelsLike)
    Q_PROPERTY(long tempMin MEMBER tempMin)
    Q_PROPERTY(long tempMax MEMBER tempMax)
    Q_PROPERTY(long pressure MEMBER pressure)
    Q_PROPERTY(long humidity MEMBER humidity)
    Q_PROPERTY(long seaLevel MEMBER seaLevel)
    Q_PROPERTY(long grndLevel MEMBER grndLevel)
    Q_PROPERTY(long windSpeed MEMBER windSpeed)
    Q_PROPERTY(long windDeg MEMBER windDeg)
    Q_PROPERTY(long windGust MEMBER windGust)
    Q_PROPERTY(long sunrise MEMBER sunrise)
    Q_PROPERTY(long sunset MEMBER sunset)
    Q_PROPERTY(long timezone MEMBER timezone)

    long longitude = 0.0;
    long latitude = 0.0;
    QString description = "";
    long temparature = 0.0;
    long feelsLike = 0.0;
    long tempMin = 0.0;
    long tempMax = 0.0;
    long pressure = 0.0;
    long humidity = 0.0;
    long seaLevel = 0.0;
    long grndLevel = 0.0;
    long windSpeed = 0.0;
    long windDeg = 0.0;
    long windGust = 0.0;
    long sunrise = 0.0;
    long sunset = 0.0;
    long timezone = 0.0;
};
Q_DECLARE_METATYPE(Forcast)

class weatherselector : public QObject
{
    Q_OBJECT
public:
    explicit weatherselector(QObject *parent = nullptr);
    Q_INVOKABLE void receiveCityname(const QString &city);
signals:
    void cityWeather(QString desc, double temp, double feelsLike, double tempMin, double tempMax, double pressure, double humidity, double windSpeed);

public slots:
    void getWeather();

private slots:
    void onReplyFinished(QNetworkReply* reply);

private:
    QNetworkAccessManager m_manager;
    QTimer m_timer;
    QString m_city;
    double longitude = 0.0;
    double latitude = 0.0;
    QString description = "";
    double temparature = 0.0;
    double feelsLike = 0.0;
    double tempMin = 0.0;
    double tempMax = 0.0;
    double pressure = 0.0;
    double humidity = 0.0;
    double seaLevel = 0.0;
    double grndLevel = 0.0;
    double windSpeed = 0.0;
    double windDeg = 0.0;
    double windGust = 0.0;
    double sunrise = 0.0;
    double sunset = 0.0;
    double timezone = 0.0;

public:
    QVector<QString> m_cities;
    Forcast forcastobj;
};

#endif // WEATHERSELECTOR_H
