//
//  MusicTrackModel.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//


struct MusicTrackModel: Identifiable, Codable, Equatable {
  var artworkUrl100: String?
  var trackName: String?
  var artistName: String?
  var trackId: Int?
  var collectionName: String?
  var previewUrl: String?
  var id: Int { (trackId ?? 0) }
}
