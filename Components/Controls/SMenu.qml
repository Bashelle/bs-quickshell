pragma ComponentBehavior: Bound
import QtQuick.Controls
import QtQuick

import qs.Utils
import qs.Components

Menu {
  id: root
  property real pixelRatio: 1.0
  property real iconSize: 16
  
  padding: 8
  topInset:    4
  leftInset:   4
  rightInset:  4
  bottomInset: 4
  cascade: true
  implicitWidth: 150
  implicitHeight: Math.min(500, contentHeight + padding * 2)
  
  background: SRectangle {
    showBorder: true
    shadowEnabled: true
  }

  delegate: SMenuItem {
    id: menuItem
    nerdIcon.text: icon.name
    nerdIcon.size: root.iconSize * root.pixelRatio
    icon: icon
    arrow: NerdIcon {
      anchors.right: parent.right
      anchors.top: parent.top
      anchors.margins: 8
      size: 11
      text: NerdIcons.chevron_right
      color: menuItem.foregroundColor
    }
  }

  enter: Transition {
    NumberAnimation {
      property: "scale"
      from: 0.97
      to: 1
      duration: 100
    }
  }

  exit: Transition {
    NumberAnimation {
      property: "scale"
      to: 0.97
      duration: 100
    }
  }
}
