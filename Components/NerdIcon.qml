import QtQuick
import qs.Theme

Text {
  property real size: 14
  property real pixelRatio: 1.0

  font.pixelSize: size * pixelRatio
  font.family: "Symbols Nerd Font"
  color: Theme.colors.on_surface_variant

  horizontalAlignment: Text.AlignHCenter
  verticalAlignment:   Text.AlignVCenter
  
  Behavior on rotation {
    NumberAnimation {
      easing.type: Easing.OutBack
    }
  }
}
