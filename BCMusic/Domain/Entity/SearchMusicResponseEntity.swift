//
//  SearchMusicEntity.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

struct SearchMusicResponseEntity: Codable {
  var resultCount: Int?
  var results: [MusicTrackModel]?
}
