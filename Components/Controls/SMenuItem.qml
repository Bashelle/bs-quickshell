import QtQuick.Controls
import Quickshell.Widgets
import QtQuick

import qs.Theme
import qs.Components

MenuItem {
  id: menuitem
  topInset: 2
  bottomInset: 2

  property alias nerdIcon: _nerdIcon
  property alias textItem: _textItem

  property color backgroundColor: highlighted ? 
    Styles.button.primary.backgroundHighlight : 
    Styles.button.surface.background

  property color foregroundColor: highlighted ? 
    Styles.button.primary.foregroundHighlight : 
    Styles.button.surface.foreground


  background: SRectangle {
    layer.enabled: false
    color: menuitem.backgroundColor
    colorAnimated: false
  }

  contentItem: Row {
    spacing: 6
    opacity: menuitem.enabled ? 1 : 0.5

    IconImage {
      id: _icon
      source: menuitem.icon.source
      visible: menuitem.icon.source.toString() !== ""
      implicitSize: visible ? 14 : 0
    }

    NerdIcon { 
      id: _nerdIcon
      color: menuitem.foregroundColor
      visible: text !== ""
    }

    SText {
      id: _textItem
      text: menuitem.text 
      color: menuitem.foregroundColor
      elide: Text.ElideRight
      width: parent.width
    }
  }


  HoverHandler { cursorShape: Qt.PointingHandCursor }
}
