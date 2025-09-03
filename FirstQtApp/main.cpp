#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include "QQmlContext"
#include "backend.h"
#include "MyHandler.h"
#include "Notifier.h"
#include "SlideHandler.h"
#include "Shapechanger.h"
#include "quotemanager.h"
#include "weatherselector.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;
    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);

    Backend backend;
    MyHandler myHandler;
    Notifier notifier;
    SlideHandler slideHandler;
    ShapeChanger shapeChanger;
    QuoteManager quoteManager;
    weatherselector weatherSelector;
    qmlRegisterType<Forcast>("com.example.data", 1, 0, "Forcast");
    Forcast forcaststruct;
    engine.rootContext()->setContextProperty("weatherSelector", QVariant::fromValue(forcaststruct));
    engine.rootContext()->setContextProperty("weatherSelector", &weatherSelector);

    engine.rootContext()->setContextProperty("backend", &backend);
    engine.rootContext()->setContextProperty("myHandler", &myHandler);
    engine.rootContext()->setContextProperty("notifier", &notifier);
    engine.rootContext()->setContextProperty("slideHandler", &slideHandler);
    engine.rootContext()->setContextProperty("shapeChanger", &shapeChanger);
    engine.rootContext()->setContextProperty("quoteManager", &quoteManager);
    //engine.loadFromModule("FirstQtApp", "MyRectangle");
    //engine.loadFromModule("FirstQtApp", "MySlideHandler");
    //engine.loadFromModule("FirstQtApp", "DynamicShape");
    engine.loadFromModule("FirstQtApp", "WeatherSelector");

    return app.exec();
}
