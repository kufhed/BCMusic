//
//  Double+ExtTest.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 25/12/26.
//

import Testing
import Foundation
@testable import BCMusic

struct DoubleExtTest {
  
  @Test("Test convert double to time")
  func testDoubleToTime() {
    let secondDouble = 60.0
    let resultTime = secondDouble.formattedTime
    #expect(resultTime == "1:00")
  }

  @Test("Test failed convert to time")
  func testFailedDoubleToTime() {
    let secondDouble: Double = .infinity
    let resultTime = secondDouble.formattedTime
    #expect(resultTime == "0:00")
  }
}
