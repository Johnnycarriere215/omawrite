import QtQuick
import QtQuick.Controls

Button {
    id: control

    property bool primary: false
    property bool darkMode: true
    property color labelColor: primary ? "#04100F" : "#E8F8F5"
    property color activeColor: "#00E0CF"
    property real textScale: 1
    property string formattedText: ""

    leftPadding: 16
    rightPadding: 16
    topPadding: 7
    bottomPadding: 7

    Keys.onReturnPressed: clicked()
    Keys.onEnterPressed: clicked()

    contentItem: Label {
        text: control.formattedText.length > 0 ? control.formattedText : control.text
        textFormat: control.formattedText.length > 0 ? Text.StyledText : Text.PlainText
        color: control.labelColor
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        font.family: "IBM Plex Mono"
        font.pixelSize: Math.round(12 * control.textScale)
    }

    background: Rectangle {
        implicitWidth: 88
        implicitHeight: 34
        radius: 0
        color: control.primary
            ? (control.down ? Qt.darker(control.activeColor, 1.18)
                            : control.hovered ? Qt.lighter(control.activeColor, 1.12)
                                              : control.activeColor)
            : control.down
                ? "#081012"
                : control.hovered
                    ? "#122427"
                    : "#0D1A1C"
        border.color: control.activeFocus
            ? control.activeColor
            : control.primary
                ? Qt.darker(control.activeColor, 1.25)
                : "#163A37"
    }
}
