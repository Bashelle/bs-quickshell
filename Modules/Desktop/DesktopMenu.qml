pragma ComponentBehavior: Bound
import QtQuick
import Quickshell

import qs.Components.Controls
import qs.Services.Bashelle
import qs.Utils
import qs.Services.Config

SMenu {
  id: menu
  required property ShellScreen screen

  SMenuItem {
    text: "Reload"
    nerdIcon.text: NerdIcons.reload
    nerdIcon.size: 16
    nerdIcon.pixelRatio: menu.screen.devicePixelRatio
    
    onClicked: Bashelle.reload()
  }

  SMenuItem {
    text: "Files"
    nerdIcon.text: NerdIcons.folder
    nerdIcon.size: 16
    nerdIcon.pixelRatio: menu.screen.devicePixelRatio
    onClicked: Bashelle.open()
  }

  SMenuItem {
    text: "Terminal"
    nerdIcon.size: 14
    nerdIcon.text: NerdIcons.terminal
    nerdIcon.pixelRatio: menu.screen.devicePixelRatio
    onClicked: Bashelle.openTerminal()
  }

  SMenu {
    title: "Panel"
    icon.name: NerdIcons.layout
    iconSize: 16
    pixelRatio: menu.screen.devicePixelRatio
    implicitWidth: 150

    Repeater {
      model: ["top", "right", "left", "bottom"]
      delegate: SMenuItem {
        required property string modelData
        text: `Move ${modelData}`
        nerdIcon.size: 16
        onClicked: Config.panel.setPosition(modelData)
        nerdIcon.pixelRatio: menu.screen.devicePixelRatio
      }
    }
  }
}

