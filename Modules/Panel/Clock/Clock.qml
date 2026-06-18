pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
import Quickshell

import qs.Services.Time
import qs.Components.Controls
import qs.Services.Config

DelegateChoice {
    id: module
    roleValue: "clock"
    required property ShellScreen screen

    SButton {
        id: clock
        property string dateFormat: Config.panel.isVertical() ? Config.clock.verticalFormat : Config.clock.horizontalFormat
        flow: Config.panel.getFlow()
        showIcon: Config.clock.icon
        text: Qt.formatDateTime(Time.now, dateFormat)

        font.bold: Config.clock.bold
        textItem.horizontalAlignment: Text.AlignHCenter
        textItem.verticalAlignment: Text.AlignVCenter
        fontSize: Config.clock.fontSize * module.screen.devicePixelRatio

        Layout.alignment: Qt.AlignCenter
        Layout.fillWidth: Config.panel.isVertical()
    }
}
