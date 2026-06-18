import QtQuick
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland

import qs.Components.Controllers
import qs.Components
import qs.Services.Config

PopupWindow {
  id: popup
  default property alias content: _content.data
  property WidgetController controller: null
  property alias backgroundItem: _content
  property alias focusGrab: _focusGrab
  property alias itemWrapper: wrapper
  
  property real defaultWidth:  100
  property real defaultHeight: 100
  property real margin: 8

  implicitWidth:  (defaultWidth  + margin * 2)
  implicitHeight: (defaultHeight + margin * 3)

  visible: controller.active

  mask: Region { item: _content }

  HyprlandFocusGrab {
    id: _focusGrab
    active: true
    windows: popup
    onCleared: popup.controller.hide()
  }
  
  anchor.edges:   Config.panel.getEdges()
  anchor.gravity: Config.panel.getGravity()
  color: "transparent"
  
  NumberAnimation {
    id: openAnimation
    target: _content
    easing.type: Easing.OutQuad
    duration: 300
  }

  NumberAnimation {
    id: hideAnimation
    target: _content

    duration: 300
    easing.type: Easing.InQuad
    onFinished: popup.controller.active = false
  }

  Connections {
    target: popup.controller

    function onShow() {
     if (popup.controller == null) return
      switch (Config.panel.position) {
        case "top":
          openAnimation.property = "y"
          openAnimation.from = -popup.height
          openAnimation.to = 0
          openAnimation.start()
          break;


        case "bottom":
          openAnimation.property = "y"
          openAnimation.from = popup.height
          openAnimation.to = 0
          openAnimation.start()
          break;

        case "left":
          openAnimation.property = "x"
          openAnimation.from = -popup.width
          openAnimation.to = 0
          openAnimation.start()
          break;

        case "right":
          openAnimation.property = "x"
          openAnimation.from = popup.width
          openAnimation.to = 0
          openAnimation.start()
          break;
      }
    }

    function onHide() {
      if (popup.controller == null) return

      switch (Config.panel.position) {
        case "top":   
          hideAnimation.property = "y"
          hideAnimation.to = -popup.height
          hideAnimation.start()
          break;

        case "bottom":   
          hideAnimation.property = "y"
          hideAnimation.to = popup.height
          hideAnimation.start()
          break;

        case "left":   
          hideAnimation.property = "x"
          hideAnimation.to = -popup.width
          hideAnimation.start()
          break;
        
        case "right":   
          hideAnimation.property = "x"
          hideAnimation.to = popup.width
          hideAnimation.start()
          break;
      }
    }
  }

  Item {
    id: wrapper
    anchors.fill: parent
    anchors.margins: popup.margin
    
    SRectangle {
      id: _content
      Keys.onEscapePressed: popup.controller.hide()
      
      focus: true
      implicitWidth:  parent.width
      implicitHeight: parent.height
      showBorder:     true
      shadowEnabled:  true
    }
  }
}
