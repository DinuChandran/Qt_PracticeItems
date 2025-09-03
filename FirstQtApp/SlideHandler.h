#ifndef SLIDEHANDLER_H
#define SLIDEHANDLER_H

#pragma once
#include <QObject>
#include <QTimer>

class SlideHandler : public QObject
{
    Q_OBJECT
public:
    explicit SlideHandler(QObject *parent = nullptr) : QObject(parent)
    {
        // Image array for slideshow
        imageurls = {
            "file:///C:/images/chennai.jpg",
            "file:///C:/images/Hampi.jpg",
            "file:///C:/images/Indiagate.jpg",
            "file:///C:/images/mumbai.jpg",
            "file:///C:/images/Taj.jpg",
            "file:///C:/images/hyderabad.jpg",
            "file:///C:/images/Victoria.jpg",
        };

        // Setup timer
        QTimer *timer = new QTimer(this);
        connect(timer, &QTimer::timeout, this, &SlideHandler::sendMessage);
        timer->start(2000); // every 2 seconds
    }

public:

signals:
    void messageChanged(const QString &message);

public slots:
    void sendMessage() {
        index  = (index + 1) % imageurls.length();
        QString url = imageurls[index];
        emit messageChanged(url);
    }

private:
    QVector<QString> imageurls;
    int index;
};

#endif // SLIDEHANDLER_H
