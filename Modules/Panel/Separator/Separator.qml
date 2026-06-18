import QtQuick.Layouts
import QtQuick

import qs.Services.Config
import qs.Theme

DelegateChoice {
    roleValue: "separator"

    Rectangle {
        property real size: 2
        implicitWidth: size
        implicitHeight: size

        color: Theme.colors.surface_container_high

        Layout.margins: 6
        Layout.fillHeight: Config.panel.isHorizontal()
        Layout.fillWidth: Config.panel.isVertical()
    }
}
