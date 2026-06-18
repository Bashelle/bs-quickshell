pragma ComponentBehavior:  Bound
import QtQuick.Layouts
import Quickshell
import QtQuick
import QtQuick.Effects
import QtQml.Models
import Quickshell.Wayland

import qs.Modules.Panel.Workspaces
import qs.Modules.Panel.ControlCenter
import qs.Modules.Panel.Clock
import qs.Modules.Panel.Separator
import qs.Components
import qs.Services.Config

Variants {
    component ModuleChooser: DelegateChooser {
        id: chooser
        property ShellScreen screen

        role: "modelData"

        Clock { screen: chooser.screen }
        Workspaces {}
        Separator {}
        ControlCenter { screen: chooser.screen }
    }

    model: Quickshell.screens

    delegate: PanelWindow {
        id: panel
        required property ShellScreen modelData

        screen: modelData

        anchors: {
            switch (Config.panel.position) {
            case "top":
                return ({
                        top: true,
                        left: true,
                        right: true
                    });
            case "bottom":
                return ({
                        left: true,
                        bottom: true,
                        right: true
                    });
            case "left":
                return ({
                        top: true,
                        bottom: true,
                        left: true
                    });
            case "right":
                return ({
                        top: true,
                        bottom: true,
                        right: true
                    });
            // top panel if string is empty
            default:
                return ({
                        top: true,
                        left: true,
                        right: true
                    });
            }
        }

        WlrLayershell.namespace: "bs:panel"

        implicitHeight: Config.panel.size + background.anchors.margins * 2
        implicitWidth: Config.panel.size + background.anchors.margins * 2
        color: "transparent"

        // to prevent some ugly stuff. Nobody would wanna see it. So ugly.
        onAnchorsChanged: {
            visible = false;
            panelLoader.active = false;

            Qt.callLater(() => {
                visible = true;
                panelLoader.active = true;
            });
        }

        // horizontal panel modules
        Component {
            id: hModules
            
            Item {
                anchors.fill: parent

                RowLayout {
                    id: start
                    property string position: "start"
                    spacing: Config.panel.moduleSpacing

                    anchors.verticalCenter: parent.verticalCenter
                    anchors.left: parent.left
                    anchors.leftMargin: 16

                    Repeater {
                        model: Config.panel.modules[start.position]
                        ModuleChooser { screen: panel.modelData }
                    }
                }

                RowLayout {
                    id: center
                    property string position: "center"
                    spacing: Config.panel.moduleSpacing

                    anchors.centerIn: parent

                    Repeater {
                        model: Config.panel.modules[center.position]
                        ModuleChooser { screen: panel.modelData }
                    }
                }

                RowLayout {
                    id: end
                    property string position: "end"
                    spacing: Config.panel.moduleSpacing

                    anchors.verticalCenter: parent.verticalCenter
                    anchors.right: parent.right
                    anchors.rightMargin: 16

                    Repeater {
                        model: Config.panel.modules[end.position]
                        ModuleChooser { screen: panel.modelData }
                    }
                }
            }
        }

        // vertical panel modules
        Component {
            id: vModules

            Item {
                anchors.fill: parent

                ColumnLayout {
                    id: start
                    property string position: "start"
                    spacing: Config.panel.moduleSpacing

                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.top: parent.top
                    anchors.topMargin: 16

                    Repeater {
                        model: Config.panel.modules[start.position]
                        ModuleChooser { screen: panel.modelData }
                    }
                }

                ColumnLayout {
                    id: center
                    property string position: "center"
                    spacing: Config.panel.moduleSpacing

                    anchors.centerIn: parent

                    Repeater {
                        model: Config.panel.modules[center.position]
                        ModuleChooser { screen: panel.modelData }
                    }
                }

                ColumnLayout {
                    id: end
                    property string position: "end"
                    spacing: Config.panel.moduleSpacing

                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.bottom: parent.bottom
                    anchors.bottomMargin: 16

                    Repeater {
                        model: Config.panel.modules[end.position]
                        ModuleChooser { screen: panel.modelData }
                    }
                }
            }
        }

        SRectangle {
            id: background
            radius: Config.panel.radius
            backgroundOpacity: Config.panel.backgroundOpacity
            anchors.margins: Config.panel.margins
            anchors.fill: parent
            
            Loader {
                id: panelLoader
                anchors.fill: parent
                sourceComponent: Config.panel.isHorizontal() ? hModules : vModules
            }
        }
    }
}
