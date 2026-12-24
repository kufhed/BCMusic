//
//  BCMusicUITests.swift
//  BCMusicUITests
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

import XCTest

final class BCMusicUITests: XCTestCase {
    private var app = XCUIApplication()
  override func setUpWithError() throws {
    continueAfterFailure = false
    app = XCUIApplication()
    app.launch()
  }

  override func tearDownWithError() throws {

  }

  @MainActor
  func testSearchAndPlay() throws {
    let searchField = app.textFields["tf_search_home"]
    XCTAssertTrue(searchField.waitForExistence(timeout: 10))
    searchField.tap()
    searchField.typeText("coldplay\n")

    let firstTrack = app.cells.firstMatch
    XCTAssertTrue(firstTrack.waitForExistence(timeout: 5))
    firstTrack.tap()

    let miniPlayer = app.otherElements["view_mini_player"]
    XCTAssertTrue(miniPlayer.waitForExistence(timeout: 3))
  }

  @MainActor
  func testLaunchPerformance() throws {
      measure(metrics: [XCTApplicationLaunchMetric()]) {
          XCUIApplication().launch()
      }
  }
}
