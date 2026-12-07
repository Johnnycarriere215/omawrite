QT += core gui concurrent widgets printsupport qml quick quickcontrols2 quickdialogs2

# QtDBus is a Unix-only module; Omawrite's Windows build uses a fixed dark theme.
unix:!macx: QT += dbus

CONFIG += c++17 release
TARGET = omawrite
TEMPLATE = app

win32 {
    RC_FILE = windows/omawrite.rc
    RC_INCLUDEPATH += $$PWD/windows
    LIBS += -ldwmapi
}

HEADERS += \
    src/backend.h \
    src/cli.h \
    src/markdownhighlighter.h \
    src/systemtheme.h

SOURCES += \
    src/main.cpp \
    src/backend.cpp \
    src/cli.cpp \
    src/markdownhighlighter.cpp \
    src/systemtheme.cpp

RESOURCES += src/resources.qrc
