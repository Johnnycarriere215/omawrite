import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
    id: root

    property var files: []
    property real textScale: 1
    property color textColor: "#E8F8F5"
    property color mutedColor: "#8FB3AF"
    property color panelColor: "#081012"
    property color borderColor: "#163A37"
    property color accentColor: "#00E0CF"

    signal fileActivated(url fileUrl)
    signal openRequested()

    function scaledSize(pixels) {
        return Math.max(1, Math.round(pixels * textScale));
    }

    function countLabel() {
        return files.length === 1 ? "1 FILE" : files.length + " FILES";
    }

    color: panelColor
    clip: true

    Rectangle {
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.bottom: parent.bottom
        width: 1
        color: root.borderColor
        opacity: 0.9
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.leftMargin: 12
        anchors.rightMargin: 12
        anchors.topMargin: 16
        anchors.bottomMargin: 10
        spacing: 6

        RowLayout {
            Layout.fillWidth: true
            spacing: 6

            Label {
                Layout.fillWidth: true
                text: "SAVED"
                color: root.accentColor
                font.family: "IBM Plex Mono"
                font.pixelSize: root.scaledSize(11)
                font.bold: true
                font.letterSpacing: 1.7
            }

            Button {
                id: openButton
                Layout.preferredWidth: root.scaledSize(46)
                Layout.preferredHeight: root.scaledSize(24)
                text: "Open"
                padding: 0
                Accessible.name: "Open a saved file"
                onClicked: root.openRequested()

                background: Rectangle {
                    radius: 3
                    color: openButton.hovered ? Qt.alpha(accentColor, 0.12) : "transparent"
                    border.width: 1
                    border.color: openButton.hovered ? root.borderColor : "transparent"
                }

                contentItem: Label {
                    text: openButton.text
                    color: root.mutedColor
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    font.family: "IBM Plex Mono"
                    font.pixelSize: root.scaledSize(10)
                }
            }
        }

        Label {
            Layout.fillWidth: true
            text: root.countLabel()
            color: root.mutedColor
            opacity: 0.7
            font.family: "IBM Plex Mono"
            font.pixelSize: root.scaledSize(9)
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 1
            color: root.borderColor
            opacity: 0.8
        }

        Label {
            Layout.fillWidth: true
            visible: root.files.length === 0
            text: "Files you save or open appear here."
            color: root.mutedColor
            opacity: 0.75
            wrapMode: Text.Wrap
            font.family: "IBM Plex Mono"
            font.pixelSize: root.scaledSize(10)
        }

        ListView {
            id: fileList
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true
            spacing: 2
            model: root.files
            boundsBehavior: Flickable.StopAtBounds
            ScrollBar.vertical: ScrollBar { policy: ScrollBar.AsNeeded }

            delegate: ItemDelegate {
                id: fileRow
                required property var modelData

                width: fileList.width
                height: root.scaledSize(48)
                leftPadding: 8
                rightPadding: 8
                topPadding: 0
                bottomPadding: 0
                onClicked: root.fileActivated(modelData.url)
                Accessible.name: modelData.name
                Accessible.description: modelData.path

                background: Rectangle {
                    radius: 4
                    color: modelData.current ? Qt.alpha(accentColor, 0.16)
                         : fileRow.hovered ? Qt.alpha(accentColor, 0.1) : "transparent"

                    Rectangle {
                        visible: modelData.current
                        anchors.left: parent.left
                        anchors.verticalCenter: parent.verticalCenter
                        width: 2
                        height: parent.height - 12
                        color: root.accentColor
                    }
                }

                contentItem: Column {
                    spacing: 2

                    Label {
                        width: fileRow.availableWidth
                        text: modelData.name
                        color: modelData.current ? root.accentColor : root.textColor
                        elide: Text.ElideMiddle
                        font.family: "IBM Plex Mono"
                        font.pixelSize: root.scaledSize(12)
                        font.bold: modelData.current
                    }

                    Label {
                        width: fileRow.availableWidth
                        text: modelData.folder
                        color: root.mutedColor
                        elide: Text.ElideMiddle
                        font.family: "IBM Plex Mono"
                        font.pixelSize: root.scaledSize(9)
                    }
                }

                ToolTip.visible: fileRow.hovered
                ToolTip.delay: 500
                ToolTip.text: modelData.path
            }
        }

        Label {
            Layout.fillWidth: true
            text: "Ctrl+O adds another"
            color: root.mutedColor
            opacity: 0.5
            font.family: "IBM Plex Mono"
            font.pixelSize: root.scaledSize(9)
        }
    }
}
