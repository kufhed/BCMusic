//
//  SearchMusicRepositoryProtocol.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

protocol SearchMusicRepositoryProtocol {
  func searchMusic(term: String) async throws -> SearchMusicResponseEntity
}
