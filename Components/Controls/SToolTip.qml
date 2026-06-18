import QtQuick
import QtQuick.Controls

import qs.Components

ToolTip {
  id: tooltip
  property alias textItem: text

  rightInset: 6
  topInset: 6
  bottomInset: 6
  leftInset: 6
  padding: 12

  popupType: Popup.Window
  delay: 500
  
  width: Math.min(implicitWidth, 300)
  
  background: SRectangle {
    showBorder: true
    shadowEnabled: true
  }

  contentItem: SText {
    id: text
    text: tooltip.text
    wrapMode: Text.WordWrap
  }
}
