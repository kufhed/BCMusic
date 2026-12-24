//
//  SearchMusicUseCaseTests.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

import Testing
import Foundation
@testable import BCMusic

@MainActor
struct SearchMusicUseCaseTests {
  
  private func makeSUT() -> SearchMusicRepositoryMock {
    return SearchMusicRepositoryMock()
  }

  @Test("Test Success Get Data From Repository")
  func successFromRepository() async {
    let sut = makeSUT()
    do {
      let response = try await sut.searchMusic(term: "success")
      #expect(response.resultCount == 0)
      #expect(response.results?.count == 0)
    } catch {
      Issue.record(error)
    }
  }

  @Test("Test Failed Get Data From Repository")
  func failedFromRepository() async {
    let sut = makeSUT()
    await #expect(throws: NetworkError.errorDecodeJSON) {
      _ = try await sut.searchMusic(term: "caknan")
    }
  }
}
