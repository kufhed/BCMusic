//
//  Double+Ext.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

import Foundation

extension Double {
  var formattedTime: String {
    guard isFinite, !isNaN else { return "0:00" }
    let totalSeconds = Int(self)
    let minutes = totalSeconds / 60
    let remainingSeconds = totalSeconds % 60
    return String(format: "%d:%02d", minutes, remainingSeconds)
  }
}
