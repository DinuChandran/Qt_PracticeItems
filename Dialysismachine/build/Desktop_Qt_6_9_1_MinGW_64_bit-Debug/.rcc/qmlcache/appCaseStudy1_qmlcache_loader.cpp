#include <QtQml/qqmlprivate.h>
#include <QtCore/qdir.h>
#include <QtCore/qurl.h>
#include <QtCore/qhash.h>
#include <QtCore/qstring.h>

namespace QmlCacheGeneratedCode {
namespace _qt_qml_CaseStudy1_Main_qml { 
    extern const unsigned char qmlData[];
    extern const QQmlPrivate::AOTCompiledFunction aotBuiltFunctions[];
    const QQmlPrivate::CachedQmlUnit unit = {
        reinterpret_cast<const QV4::CompiledData::Unit*>(&qmlData), &aotBuiltFunctions[0], nullptr
    };
}
namespace _qt_qml_CaseStudy1_PostTreatmentUI_qml { 
    extern const unsigned char qmlData[];
    extern const QQmlPrivate::AOTCompiledFunction aotBuiltFunctions[];
    const QQmlPrivate::CachedQmlUnit unit = {
        reinterpret_cast<const QV4::CompiledData::Unit*>(&qmlData), &aotBuiltFunctions[0], nullptr
    };
}
namespace _qt_qml_CaseStudy1_Redrectangle_qml { 
    extern const unsigned char qmlData[];
    extern const QQmlPrivate::AOTCompiledFunction aotBuiltFunctions[];
    const QQmlPrivate::CachedQmlUnit unit = {
        reinterpret_cast<const QV4::CompiledData::Unit*>(&qmlData), &aotBuiltFunctions[0], nullptr
    };
}
namespace _qt_qml_CaseStudy1_Layeredbutton_qml { 
    extern const unsigned char qmlData[];
    extern const QQmlPrivate::AOTCompiledFunction aotBuiltFunctions[];
    const QQmlPrivate::CachedQmlUnit unit = {
        reinterpret_cast<const QV4::CompiledData::Unit*>(&qmlData), &aotBuiltFunctions[0], nullptr
    };
}
namespace _qt_qml_CaseStudy1_MeasurementRect_qml { 
    extern const unsigned char qmlData[];
    extern const QQmlPrivate::AOTCompiledFunction aotBuiltFunctions[];
    const QQmlPrivate::CachedQmlUnit unit = {
        reinterpret_cast<const QV4::CompiledData::Unit*>(&qmlData), &aotBuiltFunctions[0], nullptr
    };
}
namespace _qt_qml_CaseStudy1_DisplayTabView_qml { 
    extern const unsigned char qmlData[];
    extern const QQmlPrivate::AOTCompiledFunction aotBuiltFunctions[];
    const QQmlPrivate::CachedQmlUnit unit = {
        reinterpret_cast<const QV4::CompiledData::Unit*>(&qmlData), &aotBuiltFunctions[0], nullptr
    };
}
namespace _qt_qml_CaseStudy1_Footer_qml { 
    extern const unsigned char qmlData[];
    extern const QQmlPrivate::AOTCompiledFunction aotBuiltFunctions[];
    const QQmlPrivate::CachedQmlUnit unit = {
        reinterpret_cast<const QV4::CompiledData::Unit*>(&qmlData), &aotBuiltFunctions[0], nullptr
    };
}
namespace _qt_qml_CaseStudy1_ActionBar_qml { 
    extern const unsigned char qmlData[];
    extern const QQmlPrivate::AOTCompiledFunction aotBuiltFunctions[];
    const QQmlPrivate::CachedQmlUnit unit = {
        reinterpret_cast<const QV4::CompiledData::Unit*>(&qmlData), &aotBuiltFunctions[0], nullptr
    };
}
namespace _qt_qml_CaseStudy1_BlueButton_qml { 
    extern const unsigned char qmlData[];
    extern const QQmlPrivate::AOTCompiledFunction aotBuiltFunctions[];
    const QQmlPrivate::CachedQmlUnit unit = {
        reinterpret_cast<const QV4::CompiledData::Unit*>(&qmlData), &aotBuiltFunctions[0], nullptr
    };
}

}
namespace {
struct Registry {
    Registry();
    ~Registry();
    QHash<QString, const QQmlPrivate::CachedQmlUnit*> resourcePathToCachedUnit;
    static const QQmlPrivate::CachedQmlUnit *lookupCachedUnit(const QUrl &url);
};

Q_GLOBAL_STATIC(Registry, unitRegistry)


Registry::Registry() {
    resourcePathToCachedUnit.insert(QStringLiteral("/qt/qml/CaseStudy1/Main.qml"), &QmlCacheGeneratedCode::_qt_qml_CaseStudy1_Main_qml::unit);
    resourcePathToCachedUnit.insert(QStringLiteral("/qt/qml/CaseStudy1/PostTreatmentUI.qml"), &QmlCacheGeneratedCode::_qt_qml_CaseStudy1_PostTreatmentUI_qml::unit);
    resourcePathToCachedUnit.insert(QStringLiteral("/qt/qml/CaseStudy1/Redrectangle.qml"), &QmlCacheGeneratedCode::_qt_qml_CaseStudy1_Redrectangle_qml::unit);
    resourcePathToCachedUnit.insert(QStringLiteral("/qt/qml/CaseStudy1/Layeredbutton.qml"), &QmlCacheGeneratedCode::_qt_qml_CaseStudy1_Layeredbutton_qml::unit);
    resourcePathToCachedUnit.insert(QStringLiteral("/qt/qml/CaseStudy1/MeasurementRect.qml"), &QmlCacheGeneratedCode::_qt_qml_CaseStudy1_MeasurementRect_qml::unit);
    resourcePathToCachedUnit.insert(QStringLiteral("/qt/qml/CaseStudy1/DisplayTabView.qml"), &QmlCacheGeneratedCode::_qt_qml_CaseStudy1_DisplayTabView_qml::unit);
    resourcePathToCachedUnit.insert(QStringLiteral("/qt/qml/CaseStudy1/Footer.qml"), &QmlCacheGeneratedCode::_qt_qml_CaseStudy1_Footer_qml::unit);
    resourcePathToCachedUnit.insert(QStringLiteral("/qt/qml/CaseStudy1/ActionBar.qml"), &QmlCacheGeneratedCode::_qt_qml_CaseStudy1_ActionBar_qml::unit);
    resourcePathToCachedUnit.insert(QStringLiteral("/qt/qml/CaseStudy1/BlueButton.qml"), &QmlCacheGeneratedCode::_qt_qml_CaseStudy1_BlueButton_qml::unit);
    QQmlPrivate::RegisterQmlUnitCacheHook registration;
    registration.structVersion = 0;
    registration.lookupCachedQmlUnit = &lookupCachedUnit;
    QQmlPrivate::qmlregister(QQmlPrivate::QmlUnitCacheHookRegistration, &registration);
}

Registry::~Registry() {
    QQmlPrivate::qmlunregister(QQmlPrivate::QmlUnitCacheHookRegistration, quintptr(&lookupCachedUnit));
}

const QQmlPrivate::CachedQmlUnit *Registry::lookupCachedUnit(const QUrl &url) {
    if (url.scheme() != QLatin1String("qrc"))
        return nullptr;
    QString resourcePath = QDir::cleanPath(url.path());
    if (resourcePath.isEmpty())
        return nullptr;
    if (!resourcePath.startsWith(QLatin1Char('/')))
        resourcePath.prepend(QLatin1Char('/'));
    return unitRegistry()->resourcePathToCachedUnit.value(resourcePath, nullptr);
}
}
int QT_MANGLE_NAMESPACE(qInitResources_qmlcache_appCaseStudy1)() {
    ::unitRegistry();
    return 1;
}
Q_CONSTRUCTOR_FUNCTION(QT_MANGLE_NAMESPACE(qInitResources_qmlcache_appCaseStudy1))
int QT_MANGLE_NAMESPACE(qCleanupResources_qmlcache_appCaseStudy1)() {
    return 1;
}
