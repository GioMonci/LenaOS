import QtQuick
import QtQuick.Controls.Basic

Window {
    id: root

    required property var smoker
    required property int displayRotation

    title: "LeñaOS"
    minimumWidth: 800
    minimumHeight: 480
    maximumWidth: minimumWidth
    maximumHeight: minimumHeight
    color: "#171819"
    contentItem.rotation: displayRotation
    visibility: Qt.platform.pluginName === "eglfs" ? Window.FullScreen : Window.Windowed

    Item {
        id: header
        x: 32
        width: parent.width - 64
        height: 76

        Image {
            id: flame
            anchors.verticalCenter: parent.verticalCenter
            source: "icons/flame.svg"
        }

        Text {
            anchors.left: flame.right
            anchors.leftMargin: 10
            anchors.verticalCenter: parent.verticalCenter
            text: "Leña<font color='#ff792e'>OS</font>"
            color: "#faf8f4"
            font.pixelSize: 32
            font.bold: true
            font.letterSpacing: -1
        }

        Rectangle {
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            width: status.width + 32
            height: 34
            radius: 17
            color: "#35251d"
            border.color: "#724127"

            Row {
                id: status
                anchors.centerIn: parent
                spacing: 9

                Rectangle {
                    anchors.verticalCenter: parent.verticalCenter
                    width: 8
                    height: 8
                    radius: 4
                    color: "#ff792e"
                }

                Text {
                    text: "SIMULATED"
                    font.pixelSize: 14
                    font.bold: true
                    font.letterSpacing: 1.5
                    color: "#ff984f"
                }
            }
        }

        Rectangle {
            anchors.bottom: parent.bottom
            width: parent.width
            height: 1
            color: "#393a3b"
        }
    }

    Row {
        anchors.centerIn: parent
        anchors.verticalCenterOffset: -10
        spacing: 76

        TemperatureGauge {
            label: "PIT"
            icon: "icons/grill.svg"
            temperature: root.smoker.pitTemperature
            maximum: 500
        }

        TemperatureGauge {
            label: "MEAT"
            icon: "icons/steak.svg"
            temperature: root.smoker.meatTemperature
            maximum: 250
        }
    }

    component TouchButton: Button {
        id: control

        height: 72
        font.pixelSize: 23
        font.bold: true
        icon.width: 26
        icon.height: 26
        spacing: 12
        palette.brightText: "#21150d"
        palette.buttonText: "#faf8f4"

        background: Rectangle {
            radius: 14
            color: control.highlighted
                   ? (control.down ? "#d95613" : "#f9772b")
                   : (control.down ? "#424446" : "#282a2c")
            border.width: control.visualFocus ? 3 : 1
            border.color: control.visualFocus ? "white"
                          : control.highlighted ? "#ff904e" : "#515355"
        }
    }

    Row {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 24
        spacing: 16

        TouchButton {
            objectName: "testButton"
            width: 460
            highlighted: true
            text: "Test +5°F"
            icon.source: "icons/thermometer.svg"
            onClicked: root.smoker.increasePit()
        }

        TouchButton {
            objectName: "resetButton"
            width: 260
            text: "Reset"
            icon.source: "icons/reset.svg"
            onClicked: root.smoker.resetPit()
        }
    }
}
