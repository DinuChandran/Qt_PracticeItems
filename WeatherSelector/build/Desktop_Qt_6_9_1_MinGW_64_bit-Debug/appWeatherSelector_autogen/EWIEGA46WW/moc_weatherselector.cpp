/****************************************************************************
** Meta object code from reading C++ file 'weatherselector.h'
**
** Created by: The Qt Meta Object Compiler version 69 (Qt 6.9.1)
**
** WARNING! All changes made in this file will be lost!
*****************************************************************************/

#include "../../../../weatherselector.h"
#include <QtNetwork/QSslError>
#include <QtCore/qmetatype.h>

#include <QtCore/qtmochelpers.h>

#include <memory>


#include <QtCore/qxptype_traits.h>
#if !defined(Q_MOC_OUTPUT_REVISION)
#error "The header file 'weatherselector.h' doesn't include <QObject>."
#elif Q_MOC_OUTPUT_REVISION != 69
#error "This file was generated using the moc from 6.9.1. It"
#error "cannot be used with the include files from this version of Qt."
#error "(The moc has changed too much.)"
#endif

#ifndef Q_CONSTINIT
#define Q_CONSTINIT
#endif

QT_WARNING_PUSH
QT_WARNING_DISABLE_DEPRECATED
QT_WARNING_DISABLE_GCC("-Wuseless-cast")
namespace {
struct qt_meta_tag_ZN7ForcastE_t {};
} // unnamed namespace

template <> constexpr inline auto Forcast::qt_create_metaobjectdata<qt_meta_tag_ZN7ForcastE_t>()
{
    namespace QMC = QtMocConstants;
    QtMocHelpers::StringRefStorage qt_stringData {
        "Forcast",
        "longitude",
        "latitude",
        "description",
        "temparature",
        "feelsLike",
        "tempMin",
        "tempMax",
        "pressure",
        "humidity",
        "seaLevel",
        "grndLevel",
        "windSpeed",
        "windDeg",
        "windGust",
        "sunrise",
        "sunset",
        "timezone"
    };

    QtMocHelpers::UintData qt_methods {
    };
    QtMocHelpers::UintData qt_properties {
        // property 'longitude'
        QtMocHelpers::PropertyData<long>(1, QMetaType::Long, QMC::DefaultPropertyFlags | QMC::Writable),
        // property 'latitude'
        QtMocHelpers::PropertyData<long>(2, QMetaType::Long, QMC::DefaultPropertyFlags | QMC::Writable),
        // property 'description'
        QtMocHelpers::PropertyData<QString>(3, QMetaType::QString, QMC::DefaultPropertyFlags | QMC::Writable),
        // property 'temparature'
        QtMocHelpers::PropertyData<long>(4, QMetaType::Long, QMC::DefaultPropertyFlags | QMC::Writable),
        // property 'feelsLike'
        QtMocHelpers::PropertyData<long>(5, QMetaType::Long, QMC::DefaultPropertyFlags | QMC::Writable),
        // property 'tempMin'
        QtMocHelpers::PropertyData<long>(6, QMetaType::Long, QMC::DefaultPropertyFlags | QMC::Writable),
        // property 'tempMax'
        QtMocHelpers::PropertyData<long>(7, QMetaType::Long, QMC::DefaultPropertyFlags | QMC::Writable),
        // property 'pressure'
        QtMocHelpers::PropertyData<long>(8, QMetaType::Long, QMC::DefaultPropertyFlags | QMC::Writable),
        // property 'humidity'
        QtMocHelpers::PropertyData<long>(9, QMetaType::Long, QMC::DefaultPropertyFlags | QMC::Writable),
        // property 'seaLevel'
        QtMocHelpers::PropertyData<long>(10, QMetaType::Long, QMC::DefaultPropertyFlags | QMC::Writable),
        // property 'grndLevel'
        QtMocHelpers::PropertyData<long>(11, QMetaType::Long, QMC::DefaultPropertyFlags | QMC::Writable),
        // property 'windSpeed'
        QtMocHelpers::PropertyData<long>(12, QMetaType::Long, QMC::DefaultPropertyFlags | QMC::Writable),
        // property 'windDeg'
        QtMocHelpers::PropertyData<long>(13, QMetaType::Long, QMC::DefaultPropertyFlags | QMC::Writable),
        // property 'windGust'
        QtMocHelpers::PropertyData<long>(14, QMetaType::Long, QMC::DefaultPropertyFlags | QMC::Writable),
        // property 'sunrise'
        QtMocHelpers::PropertyData<long>(15, QMetaType::Long, QMC::DefaultPropertyFlags | QMC::Writable),
        // property 'sunset'
        QtMocHelpers::PropertyData<long>(16, QMetaType::Long, QMC::DefaultPropertyFlags | QMC::Writable),
        // property 'timezone'
        QtMocHelpers::PropertyData<long>(17, QMetaType::Long, QMC::DefaultPropertyFlags | QMC::Writable),
    };
    QtMocHelpers::UintData qt_enums {
    };
    return QtMocHelpers::metaObjectData<Forcast, qt_meta_tag_ZN7ForcastE_t>(QMC::PropertyAccessInStaticMetaCall, qt_stringData,
            qt_methods, qt_properties, qt_enums);
}
Q_CONSTINIT const QMetaObject Forcast::staticMetaObject = { {
    nullptr,
    qt_staticMetaObjectStaticContent<qt_meta_tag_ZN7ForcastE_t>.stringdata,
    qt_staticMetaObjectStaticContent<qt_meta_tag_ZN7ForcastE_t>.data,
    qt_static_metacall,
    nullptr,
    qt_staticMetaObjectRelocatingContent<qt_meta_tag_ZN7ForcastE_t>.metaTypes,
    nullptr
} };

void Forcast::qt_static_metacall(QObject *_o, QMetaObject::Call _c, int _id, void **_a)
{
    auto *_t = reinterpret_cast<Forcast *>(_o);
    if (_c == QMetaObject::ReadProperty) {
        void *_v = _a[0];
        switch (_id) {
        case 0: *reinterpret_cast<long*>(_v) = _t->longitude; break;
        case 1: *reinterpret_cast<long*>(_v) = _t->latitude; break;
        case 2: *reinterpret_cast<QString*>(_v) = _t->description; break;
        case 3: *reinterpret_cast<long*>(_v) = _t->temparature; break;
        case 4: *reinterpret_cast<long*>(_v) = _t->feelsLike; break;
        case 5: *reinterpret_cast<long*>(_v) = _t->tempMin; break;
        case 6: *reinterpret_cast<long*>(_v) = _t->tempMax; break;
        case 7: *reinterpret_cast<long*>(_v) = _t->pressure; break;
        case 8: *reinterpret_cast<long*>(_v) = _t->humidity; break;
        case 9: *reinterpret_cast<long*>(_v) = _t->seaLevel; break;
        case 10: *reinterpret_cast<long*>(_v) = _t->grndLevel; break;
        case 11: *reinterpret_cast<long*>(_v) = _t->windSpeed; break;
        case 12: *reinterpret_cast<long*>(_v) = _t->windDeg; break;
        case 13: *reinterpret_cast<long*>(_v) = _t->windGust; break;
        case 14: *reinterpret_cast<long*>(_v) = _t->sunrise; break;
        case 15: *reinterpret_cast<long*>(_v) = _t->sunset; break;
        case 16: *reinterpret_cast<long*>(_v) = _t->timezone; break;
        default: break;
        }
    }
    if (_c == QMetaObject::WriteProperty) {
        void *_v = _a[0];
        switch (_id) {
        case 0: QtMocHelpers::setProperty(_t->longitude, *reinterpret_cast<long*>(_v)); break;
        case 1: QtMocHelpers::setProperty(_t->latitude, *reinterpret_cast<long*>(_v)); break;
        case 2: QtMocHelpers::setProperty(_t->description, *reinterpret_cast<QString*>(_v)); break;
        case 3: QtMocHelpers::setProperty(_t->temparature, *reinterpret_cast<long*>(_v)); break;
        case 4: QtMocHelpers::setProperty(_t->feelsLike, *reinterpret_cast<long*>(_v)); break;
        case 5: QtMocHelpers::setProperty(_t->tempMin, *reinterpret_cast<long*>(_v)); break;
        case 6: QtMocHelpers::setProperty(_t->tempMax, *reinterpret_cast<long*>(_v)); break;
        case 7: QtMocHelpers::setProperty(_t->pressure, *reinterpret_cast<long*>(_v)); break;
        case 8: QtMocHelpers::setProperty(_t->humidity, *reinterpret_cast<long*>(_v)); break;
        case 9: QtMocHelpers::setProperty(_t->seaLevel, *reinterpret_cast<long*>(_v)); break;
        case 10: QtMocHelpers::setProperty(_t->grndLevel, *reinterpret_cast<long*>(_v)); break;
        case 11: QtMocHelpers::setProperty(_t->windSpeed, *reinterpret_cast<long*>(_v)); break;
        case 12: QtMocHelpers::setProperty(_t->windDeg, *reinterpret_cast<long*>(_v)); break;
        case 13: QtMocHelpers::setProperty(_t->windGust, *reinterpret_cast<long*>(_v)); break;
        case 14: QtMocHelpers::setProperty(_t->sunrise, *reinterpret_cast<long*>(_v)); break;
        case 15: QtMocHelpers::setProperty(_t->sunset, *reinterpret_cast<long*>(_v)); break;
        case 16: QtMocHelpers::setProperty(_t->timezone, *reinterpret_cast<long*>(_v)); break;
        default: break;
        }
    }
}
namespace {
struct qt_meta_tag_ZN15weatherselectorE_t {};
} // unnamed namespace

template <> constexpr inline auto weatherselector::qt_create_metaobjectdata<qt_meta_tag_ZN15weatherselectorE_t>()
{
    namespace QMC = QtMocConstants;
    QtMocHelpers::StringRefStorage qt_stringData {
        "weatherselector",
        "cityWeather",
        "",
        "desc",
        "temp",
        "feelsLike",
        "tempMin",
        "tempMax",
        "pressure",
        "humidity",
        "windSpeed",
        "getWeather",
        "onReplyFinished",
        "QNetworkReply*",
        "reply",
        "receiveCityname",
        "city"
    };

    QtMocHelpers::UintData qt_methods {
        // Signal 'cityWeather'
        QtMocHelpers::SignalData<void(QString, double, double, double, double, double, double, double)>(1, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::QString, 3 }, { QMetaType::Double, 4 }, { QMetaType::Double, 5 }, { QMetaType::Double, 6 },
            { QMetaType::Double, 7 }, { QMetaType::Double, 8 }, { QMetaType::Double, 9 }, { QMetaType::Double, 10 },
        }}),
        // Slot 'getWeather'
        QtMocHelpers::SlotData<void()>(11, 2, QMC::AccessPublic, QMetaType::Void),
        // Slot 'onReplyFinished'
        QtMocHelpers::SlotData<void(QNetworkReply *)>(12, 2, QMC::AccessPrivate, QMetaType::Void, {{
            { 0x80000000 | 13, 14 },
        }}),
        // Method 'receiveCityname'
        QtMocHelpers::MethodData<void(const QString &)>(15, 2, QMC::AccessPublic, QMetaType::Void, {{
            { QMetaType::QString, 16 },
        }}),
    };
    QtMocHelpers::UintData qt_properties {
    };
    QtMocHelpers::UintData qt_enums {
    };
    return QtMocHelpers::metaObjectData<weatherselector, qt_meta_tag_ZN15weatherselectorE_t>(QMC::MetaObjectFlag{}, qt_stringData,
            qt_methods, qt_properties, qt_enums);
}
Q_CONSTINIT const QMetaObject weatherselector::staticMetaObject = { {
    QMetaObject::SuperData::link<QObject::staticMetaObject>(),
    qt_staticMetaObjectStaticContent<qt_meta_tag_ZN15weatherselectorE_t>.stringdata,
    qt_staticMetaObjectStaticContent<qt_meta_tag_ZN15weatherselectorE_t>.data,
    qt_static_metacall,
    nullptr,
    qt_staticMetaObjectRelocatingContent<qt_meta_tag_ZN15weatherselectorE_t>.metaTypes,
    nullptr
} };

void weatherselector::qt_static_metacall(QObject *_o, QMetaObject::Call _c, int _id, void **_a)
{
    auto *_t = static_cast<weatherselector *>(_o);
    if (_c == QMetaObject::InvokeMetaMethod) {
        switch (_id) {
        case 0: _t->cityWeather((*reinterpret_cast< std::add_pointer_t<QString>>(_a[1])),(*reinterpret_cast< std::add_pointer_t<double>>(_a[2])),(*reinterpret_cast< std::add_pointer_t<double>>(_a[3])),(*reinterpret_cast< std::add_pointer_t<double>>(_a[4])),(*reinterpret_cast< std::add_pointer_t<double>>(_a[5])),(*reinterpret_cast< std::add_pointer_t<double>>(_a[6])),(*reinterpret_cast< std::add_pointer_t<double>>(_a[7])),(*reinterpret_cast< std::add_pointer_t<double>>(_a[8]))); break;
        case 1: _t->getWeather(); break;
        case 2: _t->onReplyFinished((*reinterpret_cast< std::add_pointer_t<QNetworkReply*>>(_a[1]))); break;
        case 3: _t->receiveCityname((*reinterpret_cast< std::add_pointer_t<QString>>(_a[1]))); break;
        default: ;
        }
    }
    if (_c == QMetaObject::RegisterMethodArgumentMetaType) {
        switch (_id) {
        default: *reinterpret_cast<QMetaType *>(_a[0]) = QMetaType(); break;
        case 2:
            switch (*reinterpret_cast<int*>(_a[1])) {
            default: *reinterpret_cast<QMetaType *>(_a[0]) = QMetaType(); break;
            case 0:
                *reinterpret_cast<QMetaType *>(_a[0]) = QMetaType::fromType< QNetworkReply* >(); break;
            }
            break;
        }
    }
    if (_c == QMetaObject::IndexOfMethod) {
        if (QtMocHelpers::indexOfMethod<void (weatherselector::*)(QString , double , double , double , double , double , double , double )>(_a, &weatherselector::cityWeather, 0))
            return;
    }
}

const QMetaObject *weatherselector::metaObject() const
{
    return QObject::d_ptr->metaObject ? QObject::d_ptr->dynamicMetaObject() : &staticMetaObject;
}

void *weatherselector::qt_metacast(const char *_clname)
{
    if (!_clname) return nullptr;
    if (!strcmp(_clname, qt_staticMetaObjectStaticContent<qt_meta_tag_ZN15weatherselectorE_t>.strings))
        return static_cast<void*>(this);
    return QObject::qt_metacast(_clname);
}

int weatherselector::qt_metacall(QMetaObject::Call _c, int _id, void **_a)
{
    _id = QObject::qt_metacall(_c, _id, _a);
    if (_id < 0)
        return _id;
    if (_c == QMetaObject::InvokeMetaMethod) {
        if (_id < 4)
            qt_static_metacall(this, _c, _id, _a);
        _id -= 4;
    }
    if (_c == QMetaObject::RegisterMethodArgumentMetaType) {
        if (_id < 4)
            qt_static_metacall(this, _c, _id, _a);
        _id -= 4;
    }
    return _id;
}

// SIGNAL 0
void weatherselector::cityWeather(QString _t1, double _t2, double _t3, double _t4, double _t5, double _t6, double _t7, double _t8)
{
    QMetaObject::activate<void>(this, &staticMetaObject, 0, nullptr, _t1, _t2, _t3, _t4, _t5, _t6, _t7, _t8);
}
QT_WARNING_POP
