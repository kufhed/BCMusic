//
//  SearchMusicUseCase.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

protocol SearchMusicUseCaseProtocol {
  func searchMusic(term: String) async throws -> SearchMusicResponseEntity
}

final class SearchMusicUseCase: SearchMusicUseCaseProtocol {

  private let repository: SearchMusicRepositoryProtocol

  init(repository: SearchMusicRepositoryProtocol = SearchMusicRepository(networkManager: NetworkManager())) {
    self.repository = repository
  }
  
  func searchMusic(term: String) async throws -> SearchMusicResponseEntity {
    do {
      return try await repository.searchMusic(term: term)
    } catch {
      throw error
    }
  }
}
