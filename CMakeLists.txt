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

# Linux: "cmake --install" puts the program in the application menu with its
# icon, and packaging/build-rpm.sh wraps the same files in an RPM.
if(UNIX AND NOT APPLE)
    include(GNUInstallDirs)
    set(FREQSTRATSTAT_VERSION "0.1.0" CACHE STRING "Version written into packages")
    set(FREQSTRATSTAT_RELEASE "1" CACHE STRING "Package release, raised for a new package of the same version")

    install(TARGETS freqStratStat RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})
    install(FILES packaging/linux/freqStratStat.desktop
            DESTINATION ${CMAKE_INSTALL_DATADIR}/applications)
    install(FILES README.md DESTINATION ${CMAKE_INSTALL_DOCDIR})
    # The same drawings as s_black.ico, one PNG per size.
    set(icon_dirs "")
    foreach(size 16 24 32 48 64 128 256)
        install(FILES packaging/linux/icons/${size}.png
                DESTINATION ${CMAKE_INSTALL_DATADIR}/icons/hicolor/${size}x${size}/apps
                RENAME freqStratStat.png)
        list(APPEND icon_dirs
             /usr/share/icons/hicolor/${size}x${size}
             /usr/share/icons/hicolor/${size}x${size}/apps)
    endforeach()

    set(CPACK_PACKAGE_NAME "freqStratStat")
    set(CPACK_PACKAGE_VERSION "${FREQSTRATSTAT_VERSION}")
    set(CPACK_PACKAGE_VENDOR "QTinman")
    set(CPACK_PACKAGE_CONTACT "QTinman <https://github.com/QTinman/freqStratStat>")
    set(CPACK_PACKAGE_DESCRIPTION_SUMMARY "Freqtrade strategy statistics viewer")
    set(CPACK_PACKAGE_DESCRIPTION "Reads the Freqtrade bots' API and shows every strategy in a table with its trades and performance, set against how the market moved over the same time.")
    set(CPACK_PACKAGING_INSTALL_PREFIX "/usr")
    set(CPACK_STRIP_FILES ON)
    # CPack would lowercase it; the released package is freqStratStat.
    set(CPACK_RPM_PACKAGE_NAME "freqStratStat")
    set(CPACK_RPM_PACKAGE_URL "https://github.com/QTinman/freqStratStat")
    set(CPACK_RPM_PACKAGE_RELEASE "${FREQSTRATSTAT_RELEASE}")
    set(CPACK_RPM_FILE_NAME "RPM-DEFAULT")
    set(CPACK_RPM_PACKAGE_RELEASE_DIST ON)
    # These folders belong to the system; the package only owns its own files in them.
    set(CPACK_RPM_EXCLUDE_FROM_AUTO_FILELIST_ADDITION
        /usr/share/applications /usr/share/icons /usr/share/icons/hicolor ${icon_dirs})
    include(CPack)
endif()
