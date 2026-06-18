pragma Singleton
import Quickshell
import QtQuick

import qs.Services


Service {
  id: service
  name: "Time"
  
  readonly property date now: sysClock.date
  property alias systemClock: sysClock

  // compare time by 'greater than or equal'
  function gteTime(a: date, b: date): bool {
    let am = (a.getHours() * 60) + a.getMinutes()
    let bm = (b.getHours() * 60) + b.getMinutes()    
    return am >= bm
  }

  function format(date: date, format: string): string { 
    return Qt.formatDateTime(date, format) 
  }

  function createTime(t: string): date {
    let date = new Date()
    let time = t.split(":")
    let h  = Number(time[0] ?? 0)
    let m  = Number(time[1] ?? 0)
    let s  = Number(time[2] ?? 0)
    let ms = Number(time[3] ?? 0)
    date.setHours(h,m,s,ms)
    return date
  }

  SystemClock { 
    id: sysClock 
    precision: SystemClock.Seconds
  }

}
