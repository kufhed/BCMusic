//
//  SearchMusicUseCaseMock.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

import Testing
import Foundation
@testable import BCMusic

@MainActor
struct SearchMusicUseCaseMock: SearchMusicUseCaseProtocol {
  func searchMusic(term: String) async throws -> SearchMusicResponseEntity {
    if term == "empty" {
      let response = SearchMusicResponseEntity(resultCount: 0, results: [])
      return response
    } else if term == "unknown" {
      throw NetworkError.unknownError
    } else if  term == "validError" {
      throw NetworkError.errorDecodeJSON
    }

    let response = SearchMusicResponseEntity(resultCount: 1, results: [MusicTrackModel(artworkUrl100: "", trackName: "Negoro Angin", artistName: "Denny caknan", trackId: 123, collectionName: "Negoro Angin", previewUrl: "")])
    return response
  }
}
