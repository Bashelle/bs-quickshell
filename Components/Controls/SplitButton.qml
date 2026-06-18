pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import qs.Components
import qs.Components.Controls
import qs.Utils
import qs.Theme

Control {
    id: splitbutton
    property alias primaryButton: _primaryButton
    property alias secondaryButton: _secondaryButton
    property bool highlighted: false
    property bool showBorder: false

    property var style: highlighted ? Styles.button.primary : Styles.button.surface_container
    padding: 0

    background: SRectangle {
        color: Theme.colors.surface_container_high
        showBorder: splitbutton.showBorder
    }

    contentItem: RowLayout {
        spacing: 1
        
        SButton {
            id: _primaryButton
            style: splitbutton.style
            columnSpacing: 8
            backgroundItem.topRightRadius: 0
            backgroundItem.bottomRightRadius: 0
            textFillWidth: true
            Layout.fillHeight: true
            Layout.fillWidth: true
        }
        
        SButton {
            id: _secondaryButton
            icon: NerdIcon {
                text: NerdIcons.menu_right
                color: splitbutton.style.foreground
                padding: 4
            }
            style: splitbutton.style
            backgroundItem.topLeftRadius: 0
            backgroundItem.bottomLeftRadius: 0
            Layout.fillHeight: true
        }
    }
}