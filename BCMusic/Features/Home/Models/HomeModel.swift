//
//  HomeModel.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

enum HomeMusicFetchState: Equatable {
  case idle
  case loading
  case success(musicTracks: [MusicTrackModel])
  case failed(error: NetworkError)
  case empty
}
