cmake_minimum_required(VERSION 3.16)

project(FirstQtApp VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.8)

qt_add_executable(appFirstQtApp
    main.cpp
)

qt_add_qml_module(appFirstQtApp
    URI FirstQtApp
    VERSION 1.0
    QML_FILES
        Main.qml
        QML_FILES function.js
        QML_FILES MyRectangle.qml
        QML_FILES callables.js
        SOURCES backend.h
        QML_FILES CPPbackend.qml
        SOURCES MyHandler.h
        QML_FILES MyHandler.qml
        SOURCES Notifier.h
        QML_FILES SlotSignal.qml
        QML_FILES Images.qml
        SOURCES SlideHandler.h
        QML_FILES MySlideHandler.qml
        QML_FILES DynamicShape.qml
        QML_FILES TextInput.qml
        QML_FILES Buttons.qml
        QML_FILES GlossyButton.qml
        QML_FILES GlossyBasic.qml
        QML_FILES Anchors.qml
        QML_FILES Relative.qml
        QML_FILES TenButtons.qml
        SOURCES shapechanger.h shapechanger.cpp
        QML_FILES ShapeChanger.qml
        SOURCES quotemanager.h quotemanager.cpp
        QML_FILES Quotes.qml
        QML_FILES Navigate.qml
        QML_FILES HomePage.qml
        QML_FILES SecondPage.qml
        SOURCES weatherselector.h weatherselector.cpp
        QML_FILES WeatherSelector.qml
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appFirstQtApp PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appFirstQtApp
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appFirstQtApp
    PRIVATE Qt6::Quick
)

include(GNUInstallDirs)
install(TARGETS appFirstQtApp
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
