pragma Singleton
import QtQuick
import Quickshell.Io
import Quickshell

import qs.Services.Config
import qs.Services
import qs.Services.Time

Service {
    id: service
    name: "Nightlight"
    ready: Config.ready && Config.nightlight.enabled   
    onStart: Quickshell.execDetached(["wl-gammarelay-rs"])

    readonly property string dayTime: Config.nightlight.dayTime
    readonly property string nightTime: Config.nightlight.nightTime
    readonly property real gamma: Config.nightlight.gamma
    readonly property int temperature: Config.nightlight.temperature
    readonly property string scheduleMode: Config.nightlight.scheduleMode
    readonly property int temperatureDefaults: Config.nightlight.temperatureDefaults

    readonly property string mode: {
        if (!service.ready) return "Disabled"
        if (service.scheduleMode == "manual") return "Manual"
        if (service.scheduleMode == "scheduled") return `${dayTime} - ${nightTime}`
    }
    
    property bool active: {
        if (!service.ready) return false

        if (service.scheduleMode === "scheduled") {
            let dayTime = Time.createTime(service.dayTime)        
            let nightTime = Time.createTime(service.nightTime)    

            return Time.gteTime(nightTime, dayTime) ? 
                (Time.gteTime(Time.now, nightTime) || !Time.gteTime(Time.now, dayTime)) : 
                (Time.gteTime(Time.now, nightTime) && !Time.gteTime(Time.now, dayTime))
        }

        if (service.scheduleMode === "manual") return true
        return false
    }

    function disable() {
        Config.nightlight.enabled = false
    }

    function enable() {
        Config.nightlight.enabled = true
    }

    function toggle() {
        Config.nightlight.enabled && Config.ready ? disable() : enable()        
    }

    function setTemperature(temperature: int) {
        busctl.command = [
            "busctl", "--user",
            "set-property", "rs.wl-gammarelay", "/", "rs.wl.gammarelay",
            "Temperature", "q", temperature 
        ]
        busctl.running = true
        service.log("temperature:",temperature)
    }

    function setGamma(gamma: real) {
        busctl.command = [
            "busctl", "--user",
            "set-property", "rs.wl-gammarelay", "/", "rs.wl.gammarelay",
            "Gamma", "d", gamma
        ]
        busctl.running = true
        service.log("gamma:",gamma)
    }

    onActiveChanged: {
        if (active) {
            setTemperature(service.temperature)
        } else setTemperature(service.temperatureDefaults)
    }

    onTemperatureChanged: if (service.ready) setTemperature(temperature)
    onGammaChanged:       if (service.ready) setGamma(Math.min(gamma, 2.0))

    Process { id: busctl }
}