//
//  SearchMusicRepositoryMock.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

import Foundation
import Testing
@testable import BCMusic

struct SearchMusicRepositoryMock: SearchMusicRepositoryProtocol {
  
  func searchMusic(term: String) async throws -> SearchMusicResponseEntity {
    if term == "success" {
      return SearchMusicResponseEntity(resultCount: 0, results: [])
    } else {
      throw NetworkError.errorDecodeJSON
    }
  }

}
