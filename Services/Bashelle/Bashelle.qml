pragma Singleton
import Quickshell
import QtQuick
import Quickshell.Io

import qs.Services.Config
import qs.Services
import qs.Services.Awww
import qs.Services.Matugen
import qs.Services.Notifications
import qs.Services.Pipewire
import qs.Services.UPower
import qs.Services.Hyprland
import qs.Services.Nightlight

Service {
  id: service
  name: "Bashelle"
  onStart: Config.start() 

  readonly property bool debug: true
  // wich services and singletons loads just on start
  readonly property var bootstrapServices: [
    Notifications,
    Nightlight,
    UPower, 
    Pw, 
    Hypr,
    Awww, 
    Matugen
  ]
  
  property var paths: QtObject {
    readonly property string home: Quickshell.env("HOME")
    readonly property string state: Quickshell.env("XDG_STATE_HOME")   || `${home}/.local/state`
    readonly property string config: Quickshell.env("XDG_CONFIG_HOME") || `${home}/.config`
    readonly property string scripts: `${Quickshell.shellDir}/Scripts`
    readonly property string shell: `${config}/bashelle`
  }
  
  readonly property string currentDesktop: Quickshell.env("XDG_CURRENT_DESKTOP")
  readonly property string sessionType:    Quickshell.env("XDG_SESSION_TYPE")
  readonly property string user:           Quickshell.env("USER")
  readonly property string backend:        Quickshell.env("XDG_BACKEND")

  property alias uptimeProcess: _uptimeProcess
  property string uptime: ""
  
  property var overlay: PersistentProperties {
    property real opacity: 0.4
    property bool active: false

    function toggle() { active = !active }
  }
  
  function setDefaultBrowser(desktopFile: string) {
    Quickshell.execDetached(["xdg-mime", "default", desktopFile, "text/html"])
    Quickshell.execDetached(["xdg-mime", "default", desktopFile, "x-scheme-handler/https"])
    Quickshell.execDetached(["xdg-mime", "default", desktopFile, "x-scheme-handler/https"])
    service.log(`Default browser changed to: ${desktopFile}`)
  }

  function open(path = paths.home) {
    Quickshell.execDetached(["sh","-c", `xdg-open ${path}`])
    service.log(`Open: ${path}`)
  }

  function openUserDir(path) {
    let cmd = ["sh", "-c", "xdg-open $(xdg-user-dir " + path + ")"]
    Quickshell.execDetached(cmd)
    service.log(...cmd)
  }
  
  function openTerminal() {
    let cmd = ["xdg-terminal-exec"]
    Quickshell.execDetached(cmd)
    service.log(...cmd)
  }
  
  function reload(force: bool) {
    Quickshell.reload(force)

    if (currentDesktop === "Hyprland") {
      Quickshell.execDetached("hyprctl reload")
    }
  }

  // process
  Process {
    id: _uptimeProcess
    command: [`${service.paths.scripts}/uptime.sh`]
    onStarted: service.log("uptime script requested")
    onExited: (code) =>   {
      service.uptime = ""
      service.log("uptime script exited with code", code) 
    }
    stdout: SplitParser {
      onRead: (text) => {
        let ups = Number(text)
        let h = Math.floor(ups/3600)
        let m = Math.floor(ups % 3600 / 60)
        service.uptime = h > 0 ? `${h}h ${m}m` : `${m}m`
      }
    }
  }
  

  // event connections
  Connections {
    target: Quickshell

    function onReloadCompleted() {
      if (!service.debug) {
        Quickshell.inhibitReloadPopup()
      }
    }
  }

  Connections { 
    target: Config

    function onReadyChanged() {
      if (Config.ready) {
        for (let s of service.bootstrapServices) {
          s.start()
        }
        service.ready = true
      }
    }
  }


  // ipc calls
  IpcHandler {
    target: "bashelle"
    enabled: service.ready

    function reload() {
      service.reload()
    }

    function forceReload() {
      service.reload(true)
    }
  }

  IpcHandler {
    target: "panel"
    enabled: Config.ready

    function move(position: string): string {
      if (Config.panel.position !== position) {
        Config.panel.setPosition(position)
        return "panel moved to " + position
      }
      return "is already on " + position 
    }
  }
  
  IpcHandler {
    target: "config"
    enabled: Config.ready

    function writeAdapter() { 
      Config.file.writeAdapter() 
      Config.file.reload()
    }
  }
}
