//
//  SearchMusicRepositoryTest.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

import Foundation
import Testing
import Alamofire
@testable import BCMusic

@MainActor
struct SearchMusicRepositoryTest {
  
  private func makeSUT() -> (SearchMusicRepository, NetworkManagerMock) {
    let mock = NetworkManagerMock()
    let repository = SearchMusicRepository(networkManager: mock)
    return (repository, mock)
  }
  
  @Test("Test success search music")
  func searchMusic() async {
    let (sut, mock) = makeSUT()
    let expectedResponsee = SearchMusicResponseEntity(resultCount: 0, results: [])
    mock.result = .success(expectedResponsee)

    do {
      let response = try await sut.searchMusic(term: "test")
      #expect(response.resultCount == 0)
      #expect(response.results?.count == 0)
      #expect(mock.requestCalledCount == 1)
    } catch {
      Issue.record("Test failed: \(error)")
    }
  }

  @Test("Test failed and redirecting error use case")
  func searchMusicFailure() async {
    let (sut, mock) = makeSUT()
    mock.result = .failure(NetworkError.networkDisconnected)

    await #expect(throws: NetworkError.networkDisconnected) {
        _ = try await sut.searchMusic(term: "caknan")
    }

    #expect(mock.requestCalledCount == 1)
  }
}
