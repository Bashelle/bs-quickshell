import Quickshell
import Quickshell.Wayland
import QtQuick
import QtQuick.Controls

Variants {
  id: root
  model: Quickshell.screens
  delegate: PanelWindow {
    id: delegate
    required property ShellScreen modelData
    WlrLayershell.layer: WlrLayer.Bottom
    focusable: true
    anchors { top: true; left: true; right: true; bottom: true}
    color: "transparent"

    Item {
      anchors.fill: parent
      focus: true
      ContextMenu.menu: DesktopMenu { screen: delegate.modelData }   
    }
  }
}
