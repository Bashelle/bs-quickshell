pragma Singleton
import Quickshell.Services.UPower as Qs
import QtQuick

import qs.Services
import qs.Services.Notifications
import qs.Utils

Service {
  id: service
  name: "UPower"
  onStart: ready = true


  enum BatteryLevel { Normal, Low, VeryLow, Unknown }

  component Profiles: QtObject {
    readonly property int current: Qs.PowerProfiles.profile
    property string icon: [NerdIcons.leaf, NerdIcons.balance, NerdIcons.rocket][current]
    
    property list<int> supported: {
      let profiles = [Qs.PowerProfile.PowerSaver, Qs.PowerProfile.Balanced]
 
      if (Qs.PowerProfiles.hasPerformanceProfile) {
        profiles.push(Qs.PowerProfile.Performance)
      }
      return profiles
    }

    function setProfile(profile) { Qs.PowerProfiles.profile = profile }
  }


  component Battery: QtObject {
    property Qs.UPowerDevice device: Qs.UPower.displayDevice
    property real rawPercentage: device.percentage
    property real percentage: Math.round(rawPercentage * 100)
    property bool charging: device.state == Qs.UPowerDeviceState.Charging
    
    property int level: {
      if (percentage >= 26 && percentage <= 100) {
        return UPower.BatteryLevel.Normal
      }
      if (percentage >= 16 && percentage <= 25) {
        return UPower.BatteryLevel.Low
      }
      if (percentage <= 15) {
        return UPower.BatteryLevel.VeryLow
      }
      return UPower.BatteryLevel.Unknown
    }

    property string icon: {
      if (charging) return NerdIcons.plugged
      if (percentage == 100) return NerdIcons.battery_5
      if (percentage >= 60) return NerdIcons.battery_4
      if (percentage >= 30) return NerdIcons.battery_3
      if (percentage >= 15) return NerdIcons.battery_2
      return NerdIcons.battery_1
    }

    onLevelChanged: {
      if (device.ready && device && !charging) {
        
        if (level === UPower.BatteryLevel.Low) {
          Notifications.send({
            appName:    "Power Service",
            icon:       "system-shutdown",
            summary:    `Battery low (${percentage}%)`,
            body:       "Charge your device soon.",
            attributes: `{ "image-path": <"battery-low"> }`,
            timeout:    0
          })
        }

        if (percentage === UPower.BatteryLevel.VeryLow) {
          Notifications.send({
            appName:    "Power Service",
            icon:       "system-shutdown",
            summary:    `Battery very low (${percentage}%)`,
            body:       "Charge your device soon.",
            attributes: `{ "image-path": <"battery-empty"> }`,
            timeout:    0
          })
        }
      }
    }
  }

  // Battery
  property Battery battery: Battery {}

  // Power Profiles
  property Profiles powerProfiles: Profiles {}
}
