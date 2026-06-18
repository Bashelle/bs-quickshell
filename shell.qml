//@ pragma IconTheme Papirus-Dark
import Quickshell
import QtQuick

import qs.Modules.Panel
import qs.Modules.Desktop

import qs.Services.Config
import qs.Services.Bashelle
import qs.Services.Hyprland

ShellRoot {
  Component.onCompleted: Bashelle.start()

  Loader {
    sourceComponent: Panel {}
    active: Config.ready
  }

  Loader {
    sourceComponent: Desktop {}
    active: (Config.ready && Hypr.ready) && Hypr.focusedWorkspace.toplevels.values.length === 0 && !Hypr.special.enabled
  }
}
