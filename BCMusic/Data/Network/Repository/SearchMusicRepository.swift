//
//  SearchMusicRepository.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

final class SearchMusicRepository: SearchMusicRepositoryProtocol {

  private let networkManager: NetworkManagerProtocol

  init(networkManager: NetworkManagerProtocol) {
    self.networkManager = networkManager
  }
  
  func searchMusic(term: String) async throws -> SearchMusicResponseEntity {
    do {
      return try await networkManager.request(Endpoint.searchMusic(term: term))
    } catch {
      throw error
    }
  }
}
