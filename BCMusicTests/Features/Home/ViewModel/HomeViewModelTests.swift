//
//  HomeViewModelTest.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

import Testing
import Foundation
@testable import BCMusic

@MainActor
struct HomeViewModelTests {
  
  func makeSUT() -> HomeViewModel {
    return HomeViewModel(searchMusicUseCase: SearchMusicUseCaseMock())
  }
  @Test("Test success get list from mock")
  func successFetchMusic() async {
    let sut = makeSUT()
    let expectedResponse = SearchMusicResponseEntity(resultCount: 1, results: [MusicTrackModel(artworkUrl100: "", trackName: "Negoro Angin", artistName: "Denny caknan", trackId: 123, collectionName: "Negoro Angin", previewUrl: "")])
    await sut.fetchMusicList(term: "success")
    #expect(sut.tracks.isEmpty == false)
    #expect(sut.homeMusicFetchState == HomeMusicFetchState.success(musicTracks: expectedResponse.results ?? []))
  }

  @Test("Test success get empty list from mock")
  func successEmptyFetchMusic() async {
    let sut = makeSUT()
    await sut.fetchMusicList(term: "empty")
    #expect(sut.tracks.isEmpty == true)
    #expect(sut.homeMusicFetchState == HomeMusicFetchState.empty)
  }

  @Test("Test failed unknown get list from mock")
  func failedUnknownFetchMusic() async {
    let sut = makeSUT()
    await sut.fetchMusicList(term: "unknown")
    #expect(sut.tracks.isEmpty == true)
    #expect(sut.homeMusicFetchState == HomeMusicFetchState.failed(error: .unknownError))
  }

  @Test("Test failed decode json get list from mock")
  func failedDecodeJSONFetchMusic() async {
    let sut = makeSUT()
    await sut.fetchMusicList(term: "validError")
    #expect(sut.tracks.isEmpty == true)
    #expect(sut.homeMusicFetchState == HomeMusicFetchState.failed(error: .errorDecodeJSON))
  }
}
