#include "weatherselector.h"
#include <QJsonDocument>
#include <QJsonObject>
#include <QJsonArray>
#include <QDebug>

weatherselector::weatherselector(QObject *parent) : QObject(parent) {
    connect(&m_manager, &QNetworkAccessManager::finished,
            this, &weatherselector::onReplyFinished);

    // Fetch immediately at startup
    //fetchQuote();
}

void weatherselector::getWeather() {
    //QString url = "https://api.openweathermap.org/data/2.5/weather?q="+m_city+"&appid=84537705ffe70fde1b945b4254dff0c7";
    const QString part1 = "https://api.openweathermap.org/data/2.5/weather?q=";
    const QString part2 = "&appid=84537705ffe70fde1b945b4254dff0c7";
    QString cityname = m_city;

    QNetworkRequest request(QUrl(part1+cityname+part2));

    m_manager.get(request);
}

void weatherselector::onReplyFinished(QNetworkReply* reply) {
    if (reply->error() == QNetworkReply::NoError) {
        QByteArray response = reply->readAll();
        QJsonDocument doc = QJsonDocument::fromJson(response);
        if (doc.isObject()) {
            QJsonObject root = doc.object();
            QString city = root.value("name").toString();
            QJsonObject main = root.value("main").toObject();
            temparature = main.value("temp").toDouble();
            feelsLike = main.value("feels_like").toDouble();
            tempMin = main.value("temp_min").toDouble();
            tempMax = main.value("temp_max").toDouble();
            pressure = main.value("pressure").toDouble();
            humidity= main.value("humidity").toDouble();
            QJsonObject wind = root.value("wind").toObject();
            windSpeed = wind.value("speed").toDouble();
            QJsonArray weatherArr = root.value("weather").toArray();
            if (!weatherArr.isEmpty()) {
                description = weatherArr.first().toObject().value("description").toString();
            }
            //qDebug() << "City:" << m_city << "Temp:" << m_temp << "Desc:" << m_desc;
            //emit weatherChanged();

            emit cityWeather(description, temparature);
        }
    } else {
        qWarning() << "API Error:" << reply->errorString();
    }
    reply->deleteLater();
}

void weatherselector::receiveCityname(const QString &city)
{
    m_city = city;
}
