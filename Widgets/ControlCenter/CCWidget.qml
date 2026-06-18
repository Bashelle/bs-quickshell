pragma ComponentBehavior: Bound
import Quickshell.Widgets
import QtQuick
import Quickshell.Services.Pipewire
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell

import qs.Theme
import qs.Modules.Panel
import qs.Services.Nightlight
import qs.Components
import qs.Services.Pipewire
import qs.Services.Config
import qs.Components.Controls
import qs.Utils
import qs.Services.Bashelle
import qs.Services.UPower

// Control Center Widget
PanelWidget {
    id: widget
    defaultWidth: 300 * screen.devicePixelRatio
    defaultHeight: (UPower.battery.device.isLaptopBattery ? 350 : 285) * screen.devicePixelRatio
    focusGrab.active: false

    Item {
        id: wrapper
        anchors.fill: parent
        anchors.margins: 16

        StackView {
            id: stackview
            clip: true
            initialItem: mainView
            implicitWidth: parent.width
            implicitHeight: currentItem?.implicitHeight ?? 0
        }
    }

    Component {
        id: secondary

        ColumnLayout {
            width: parent?.width ?? 0
            height: parent?.height ?? 0

            SButton {
                icon: NerdIcon {
                    text: NerdIcons.chevron_left
                }
                text: "Audio Mixer"
                textFillWidth: true
                alignment: Qt.AlignLeft
                onClicked: stackview.pop()
            }

            SRectangle {
                color: Theme.colors.surface_container_low
                Layout.fillWidth: true
                Layout.fillHeight: true
            }
        }
    }

    Component {
        id: mainView

        ColumnLayout {
            width: parent.width

            // Header
            WrapperItem {
                Header {
                    screen: widget.screen
                    width: parent.width
                }
                Layout.fillWidth: true
            }

            // Sliders
            WrapperRectangle {
                margin: 4
                radius: Config.appearance.radius
                color: Theme.colors.surface_container_low

                SlidersSection {
                    width: parent.width
                }
                Layout.fillWidth: true
            }

            // Tile Section
            WrapperItem {
                TileSection {
                    screen: widget.screen
                    width: parent.width
                }
                Layout.fillWidth: true
            }

            // Footer
            WrapperRectangle {
                margin: 10
                radius: Config.appearance.radius
                color: Theme.colors.surface_container_low

                FooterSection {
                    screen: widget.screen
                    width: parent.width
                }
                Layout.fillWidth: true
            }
        }
    }

    component Header: RowLayout {
        id: header
        required property ShellScreen screen
        spacing: 2

        SButton {
            id: sessionButton
            icon: NerdIcon {
                text: NerdIcons.power
                pixelRatio: header.screen.devicePixelRatio
            }

            columnSpacing: 6
            text: Bashelle.user
            textItem.pixelRatio: header.screen.devicePixelRatio
        }

        Item {
            Layout.fillWidth: true
        }

        SComboBox {
            id: combobox
            model: UPower.powerProfiles.supported.map(p => {
                return {
                    text: ["Power Saver", "Balanced", "Performance"][p],
                    icon: [NerdIcons.leaf, NerdIcons.balance, NerdIcons.rocket][p],
                    value: p
                };
            })
            textRole: "text"
            iconRole: "icon"

            text.pixelRatio: header.screen.devicePixelRatio
            text.visible: false
            menuWidth: 150
            onCurrentValueChanged: UPower.powerProfiles.setProfile(currentValue.value)
            currentIndex: UPower.powerProfiles.current
        }

        SButton {
            icon: NerdIcon {
                text: NerdIcons.gear
                pixelRatio: header.screen.devicePixelRatio
            }
            textItem.pixelRatio: header.screen.devicePixelRatio
        }
    }

    component SlidersSection: ColumnLayout {
        id: sliders

        SComboBox {
            model: Pw.outputDevices.map(d => {
                return {
                    device: d,
                    name: d.nickname || d.description
                };
            })

            text.pixelRatio: widget.screen.devicePixelRatio
            valueRole: "device"
            textRole: "name"
            iconRole: "icon"

            currentIndex: model.findIndex(d => d.device.id === Pw.sink.device.id)
            onActivated: Pw.sink.setNode(currentValue)
            Layout.fillWidth: true
        }

        SliderControl {
            leftItem: SButton {
                icon: NerdIcon {
                    text: Pw.sink.icon
                    opacity: Pw.sink.muted ? 0.6 : 1
                    size: 16
                    pixelRatio: widget.screen.devicePixelRatio
                }
                onClicked: Pw.sink.toggleMute()
                textItem.pixelRatio: widget.screen.devicePixelRatio
            }
            rightItem: SButton {
                icon: NerdIcon {
                    text: NerdIcons.settings
                    pixelRatio: widget.screen.devicePixelRatio
                }
                onClicked: stackview.push(secondary)
                textItem.pixelRatio: widget.screen.devicePixelRatio
            }
            slider.value: Pw.sink.rawVolume
            slider.onMoved: Pw.sink.setVolume(slider.value)
            Layout.fillWidth: true
        }

        SliderControl {
            leftItem: NerdIcon {
                text: NerdIcons.sun
                padding: 6
            }
            visible: false
            slider.value: 1
            Layout.rightMargin: 8
            Layout.fillWidth: true
        }
    }

    component TileSection: GridLayout {
        id: tileSection
        required property ShellScreen screen
        columns: 2

        SplitButton {
            id: network
            primaryButton.text: "Network <br> <font size='2'>WIP</font>"
            primaryButton.onClicked: highlighted = !highlighted
            primaryButton.icon: NerdIcon {
                text: NerdIcons.marx
                color: network.style.foreground
                pixelRatio: tileSection.screen.devicePixelRatio
            }

            Layout.minimumWidth: 126
            Layout.fillWidth: true
        }

        SButton {
            id: nightlightButton
            icon: NerdIcon {
                text: NerdIcons.eye
                color: nightlightButton.style.foreground
            }

            text: `Night Light <br> <font size='2'>${Nightlight.mode}</font>`
            onClicked: Nightlight.toggle()
            style: highlighted ? Styles.button.primary : Styles.button.surface_container
            highlighted: Nightlight.ready
            textFillWidth: true
            columnSpacing: 7
            Layout.fillWidth: true
            padding: 4
        }

        SButton {
            id: themeButton
            icon: NerdIcon {
                text: NerdIcons.moon
                color: themeButton.foregroundColor
            }
            style: highlighted ? Styles.button.primary : Styles.button.surface_container
            text: "Dark Mode"
            textFillWidth: true
            onClicked: Config.appearance.toggleTheme()
            highlighted: Config.appearance.isDark()
            Layout.fillWidth: true
        }

        SplitButton {
            id: bt
            primaryButton.text: "Bluetooth WIP"
            primaryButton.onClicked: highlighted = !highlighted
            primaryButton.icon: NerdIcon {
                text: NerdIcons.marx
                color: bt.style.foreground
            }
            Layout.fillWidth: true
        }
    }

    component FooterSection: ColumnLayout {
        id: footer
        required property ShellScreen screen
        spacing: 8

        RowLayout {
            NerdIcon {
                text: NerdIcons.monitor
            }
            SText {
                text: Bashelle.currentDesktop
                pixelRatio: footer.screen.devicePixelRatio
                Layout.fillWidth: true
            }
            SText {
                text: Bashelle.currentDesktop
                pixelRatio: footer.screen.devicePixelRatio
            }
            Layout.fillWidth: true
        }

        RowLayout {
            NerdIcon {
                text: NerdIcons.clock
            }
            SText {
                text: "Uptime"
                Layout.fillWidth: true
            }
            SText {
                text: Bashelle.uptime
            }

            Component.onCompleted: Bashelle.uptimeProcess.running = true
            Component.onDestruction: Bashelle.uptimeProcess.running = false

            Layout.fillWidth: true
        }

        Separator {
            Layout.fillWidth: true
            visible: battery.visible
            topInset: 0
            bottomInset: 0
        }

        RowLayout {
            id: battery
            visible: UPower.battery.device.isLaptopBattery && UPower.ready
            NerdIcon {
                text: UPower.battery.icon
            }
            SText {
                text: UPower.battery.charging ? "Charging" : "Discharging"
                Layout.fillWidth: true
            }
            SText {
                text: UPower.battery.percentage + "%"
            }
            Layout.fillWidth: true
        }
    }
}
