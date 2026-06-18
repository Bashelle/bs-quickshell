pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import QtQuick.Layouts

import qs.Components.Controllers
import qs.Widgets.ControlCenter
import qs.Services.Nightlight
import qs.Theme
import qs.Services.Config
import qs.Components.Controls
import qs.Components
import qs.Services.Pipewire
import qs.Services.UPower
import qs.Utils

DelegateChoice {
    id: module
    property ShellScreen screen
    property real iconSize: 15 * screen.devicePixelRatio
    roleValue: "control_center"

    SButton {
        id: button

        Loader {
            WidgetController { id: controller }
            sourceComponent: CCWidget {}
            active: controller.active
            onLoaded: {
                item.controller = controller;
                item.anchor.item = button;
                controller.show();
            }
        }

        Behavior on implicitWidth {
            NumberAnimation {
                duration: 100
            }
        }

        Behavior on implicitHeight {
            NumberAnimation {
                duration: 100
            }
        }

        highlighted: controller.active
        onClicked: controller.toggle()

        Layout.fillWidth: Config.panel.isVertical()
        Layout.fillHeight: Config.panel.isHorizontal()

        contentItem: GridLayout {
            id: wrapper
            columnSpacing: 12
            rowSpacing: 12
            flow: Config.panel.getFlow()

            // Mic
            Loader {
                Layout.alignment: Qt.AlignCenter
                active: Pw.source

                visible: Pw.source.inUse
                sourceComponent: NerdIcon {
                    text: Pw.source.icon
                    opacity: Pw.source.muted ? 0.8 : 1
                    color: button.foregroundColor
                    size: module.iconSize
                }

                Rectangle {
                    implicitWidth: 6
                    implicitHeight: 6
                    radius: 6
                    border.width: 1
                    color: Pw.source.muted ? Theme.colors.error : "#4ade80"
                    border.color: Theme.colors.surface
                    anchors.bottom: parent.bottom
                    anchors.right: parent.right
                    anchors.margins: -1.5
                    z: 1
                }
            }

            // Nightlight
            NerdIcon {
                text: NerdIcons.eye
                color: button.foregroundColor
                visible: Nightlight.ready && Nightlight.active
                size: module.iconSize
                Layout.alignment: Qt.AlignCenter
            }

            // Battery
            Loader {
                Layout.alignment: Qt.AlignCenter
                active: UPower.battery.device.ready && UPower.battery.device.isLaptopBattery
                visible: active
                sourceComponent: NerdIcon {
                    text: UPower.battery.icon
                    size: module.iconSize
                    color: button.foregroundColor
                }
            }

            // Sound
            Loader {
                Layout.alignment: Qt.AlignCenter
                active: Pw.sink
                sourceComponent: NerdIcon {
                    text: Pw.sink.icon
                    opacity: Pw.sink.muted ? 0.6 : 1
                    size: module.iconSize
                    color: button.foregroundColor
                }

                SRectangle {
                    implicitWidth: 6
                    implicitHeight: 6
                    radius: 6
                    border.width: 1
                    animated: true
                    color: Theme.colors.error
                    border.color: Theme.colors.surface
                    anchors.bottom: parent.bottom
                    anchors.right: parent.right
                    anchors.margins: 0
                    scale: Pw.sink.muted ? 1 : 0
                    z: 1
                }
            }

            NerdIcon {
                text: NerdIcons.power
                color: button.foregroundColor
                size: module.iconSize
                Layout.alignment: Qt.AlignCenter
            }
        }
    }
}
