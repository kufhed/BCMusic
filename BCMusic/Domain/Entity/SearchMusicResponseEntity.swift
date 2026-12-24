//
//  SearchMusicEntity.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

struct SearchMusicResponseEntity: Codable, Equatable {
  var resultCount: Int?
  var results: [MusicTrackModel]?
}
