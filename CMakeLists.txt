cmake_minimum_required(VERSION 3.5)

project(freqStratStat LANGUAGES CXX)

set(CMAKE_INCLUDE_CURRENT_DIR ON)

set(CMAKE_AUTOUIC ON)
set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)

set(CMAKE_CXX_STANDARD 11)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# QtCreator supports the following variables for Android, which are identical to qmake Android variables.
# Check https://doc.qt.io/qt/deployment-android.html for more information.
# They need to be set before the find_package( ...) calls below.

#if(ANDROID)
#    set(ANDROID_PACKAGE_SOURCE_DIR "${CMAKE_CURRENT_SOURCE_DIR}/android")
#    if (ANDROID_ABI STREQUAL "armeabi-v7a")
#        set(ANDROID_EXTRA_LIBS
#            ${CMAKE_CURRENT_SOURCE_DIR}/path/to/libcrypto.so
#            ${CMAKE_CURRENT_SOURCE_DIR}/path/to/libssl.so)
#    endif()
#endif()

find_package(QT NAMES Qt6 Qt5 COMPONENTS Widgets Network PrintSupport REQUIRED)
find_package(Qt${QT_VERSION_MAJOR} COMPONENTS Widgets REQUIRED)
find_package(Qt${QT_VERSION_MAJOR} COMPONENTS Network REQUIRED)
find_package(Qt${QT_VERSION_MAJOR} COMPONENTS PrintSupport REQUIRED)

set(PROJECT_SOURCES
        main.cpp
        mainwindow.cpp
        mainwindow.h
        mainwindow.ui
        settingsdialog.cpp
        settingsdialog.h
        settingsdialog.ui
        resources.qrc
        relationdialog.cpp
        relationdialog.h
        relationdialog.ui
        SettingsManager.h
        DateParser.h
        OHLCData.h
        Delegates.h
)

if(${QT_VERSION_MAJOR} GREATER_EQUAL 6)
    qt_add_executable(freqStratStat
        ${PROJECT_SOURCES}
    )
else()
    if(ANDROID)
        add_library(freqStratStat SHARED
            ${PROJECT_SOURCES}
        )
    else()
        add_executable(freqStratStat
            ${PROJECT_SOURCES}
        )
    endif()
endif()

# The program's icon in Explorer, on shortcuts and in the taskbar, and a
# windowed program: no console window opening beside it.
if(WIN32)
    target_sources(freqStratStat PRIVATE freqStratStat.rc)
    set_target_properties(freqStratStat PROPERTIES WIN32_EXECUTABLE TRUE)
endif()

target_link_libraries(freqStratStat PRIVATE Qt${QT_VERSION_MAJOR}::Widgets)
target_link_libraries(freqStratStat PRIVATE Qt${QT_VERSION_MAJOR}::Network)
target_link_libraries(freqStratStat PRIVATE Qt${QT_VERSION_MAJOR}::PrintSupport)
