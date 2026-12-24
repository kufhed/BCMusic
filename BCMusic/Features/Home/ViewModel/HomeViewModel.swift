//
//  HomeViewModel.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

import SwiftUI

@Observable
final class HomeViewModel {
  var tracks: [MusicTrackModel] = []
  private let searchMusicUseCase: SearchMusicUseCaseProtocol
  var homeMusicFetchState: HomeMusicFetchState = .idle
  
  init(searchMusicUseCase: SearchMusicUseCaseProtocol = SearchMusicUseCase()) {
    self.searchMusicUseCase = searchMusicUseCase
  }

  func fetchMusicList(term: String) async {
    homeMusicFetchState = .loading
    do {
      let response = try await searchMusicUseCase.searchMusic(term: term)
      if (response.resultCount ?? 0) > 0 {
        tracks = response.results ?? []
        homeMusicFetchState = .success(musicTracks: tracks)
      } else {
        homeMusicFetchState = .empty
      }
    } catch {
      guard let error = error as? NetworkError else {
        homeMusicFetchState = .failed(error: .unknownError)
        return
      }

      homeMusicFetchState = .failed(error: error)
    }
  }

}
