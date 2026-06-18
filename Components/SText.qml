import QtQuick
import qs.Theme
import qs.Services.Config

Text {
  property real pixelRatio: 1.0
  property real scaleFactor: Config.appearance.fontScale
  property real size: 12

  color: Theme.colors.on_surface_variant
  font.family: Config.appearance.fontFamily
  font.pixelSize: (pixelRatio * size) * scaleFactor
}
