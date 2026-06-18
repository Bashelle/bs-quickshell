pragma ComponentBehavior: Bound
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick

import qs.Theme
import qs.Services.Config

RowLayout {
    id: control
    property alias slider: _slider
    property Component leftItem
    property Component rightItem

    Loader {
        sourceComponent: control.leftItem
        active: control.leftItem
        visible: active
        Layout.minimumWidth: 24
    }

    Slider {
        id: _slider
        property bool highlighted: hovered || pressed
        Layout.fillWidth: true

        background: Item {
            Rectangle {
                id: bg
                implicitHeight: 4
                radius: Config.appearance.radius
                implicitWidth: _slider.width
                anchors.verticalCenter: parent.verticalCenter
                color: Theme.colors.surface_container_high
            }

            Rectangle {
                id: fill
                implicitHeight: bg.height
                implicitWidth: _slider.width * _slider.visualPosition
                anchors.verticalCenter: parent.verticalCenter
                color: Theme.colors.primary
                radius: bg.radius
            }
        }
        
        handle: Rectangle {
            x: _slider.leftPadding + _slider.visualPosition * (_slider.availableWidth - width)
            y: _slider.topPadding + _slider.availableHeight / 2 - height / 2
            scale: _slider.highlighted ? 1.12 : 1
            radius: Config.appearance.radius
            implicitWidth: 12
            implicitHeight: 12
            border.width: 2
            border.color: Theme.colors.primary
            color: Theme.colors.surface

            Behavior on scale {
                NumberAnimation {
                    easing.type: Easing.OutQuad
                    duration: 149
                }
            }
        }
        
    }

    Loader {
        sourceComponent: control.rightItem
        active: control.rightItem
        visible: active
        Layout.minimumWidth: 24
    }
}
