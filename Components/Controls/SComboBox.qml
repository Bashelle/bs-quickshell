pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

import qs.Components
import qs.Theme
import qs.Utils

ComboBox {
  id: combobox
  property real menuWidth: width
  property bool showBorder: false
  property string iconRole
  property alias text: _text
  property color backgroundColor: combobox.hovered || combobox.popup.opened ? Styles.button.surface_container_low.backgroundHighlight : Styles.button.surface_container_low.background

  padding: 6
  
  popup: SMenu {
    implicitWidth: combobox.menuWidth
    y: combobox.height

    Repeater {
      model: combobox.delegateModel
    }
  }
  
  background: SRectangle {
    color: combobox.backgroundColor     
    showBorder: combobox.showBorder
  }

  delegate: SMenuItem {
    required property var modelData
    text: modelData[combobox.textRole]
    nerdIcon.text: modelData[combobox.iconRole] || ""
  }

  indicator: NerdIcon {
    text: NerdIcons.chevron_down
    color: Styles.button.surface_container.foreground
    anchors.right: parent.right
    anchors.bottom: parent.bottom
    anchors.margins: combobox.padding
    leftPadding: 8
    rightPadding: 2
  }

  contentItem: Row {
    spacing: 8

    NerdIcon { 
      text: combobox.model?.[combobox.currentIndex][combobox.iconRole] || ""
      anchors.verticalCenter: parent.verticalCenter
    }
    
    SText {
      id: _text
      text: combobox.displayText
    }
  }

  HoverHandler { cursorShape: Qt.PointingHandCursor  }
}
