//
//  SearchMusicUseCase.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

protocol SearchMusicUseCaseProtocol {
  func searchMusic(meta: String) async throws -> SearchMusicResponseEntity
}

final class SearchMusicUseCase: SearchMusicUseCaseProtocol {

//  private let repository:
  
  func searchMusic(meta: String) async throws -> SearchMusicResponseEntity {
    <#code#>
  }
}
