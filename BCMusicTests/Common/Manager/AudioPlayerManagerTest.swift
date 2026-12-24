//
//  AudioPlayerManagerTest.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

import Foundation
import Testing
@testable import BCMusic

@MainActor
struct AudioPlayerManagerTest {
  
  func makeSUT() -> AudioPlayerManager {
    return AudioPlayerManager(engine: AudioPlayerEngineMock())
  }

  func makeMockData() -> [MusicTrackModel] {
    return [MusicTrackModel(artworkUrl100: "https://www.google.com", trackName: "Denny Caknan", artistName: "Denny Caknan", trackId: 123, collectionName: "Denny Caknan", previewUrl: "https://www.google.com"), MusicTrackModel(artworkUrl100: "https://www.google.com", trackName: "Denny Caknan", artistName: "Denny Caknan", trackId: 124, collectionName: "Denny Caknan", previewUrl: "https://www.google.com")]
  }

  @Test("Test success play")
  func testPlaySuccess() {
    let sut = makeSUT()
    let playlist = makeMockData()
    let track = playlist[0]
    sut.play(track: track, in: playlist)
    #expect(sut.tracks.isEmpty == false)
    #expect(sut.currentState != .error)
    #expect(sut.currentTrack == track)
    #expect(sut.currentState == .playing)
  }

  @Test("Test failed play with invalid url")
  func testPlayFailedURLInvalid() {
    let sut = makeSUT()
    let playlist = makeMockData()
    var track = playlist[0]
    track.previewUrl = nil
    sut.play(track: track, in: playlist)
    #expect(sut.tracks.isEmpty == false)
    #expect(sut.currentState == .error)
    #expect(sut.currentTrack == nil)
  }

  @Test("Test toggle play pause success")
  func testTogglePlayPauseSuccess() {
    let sut = makeSUT()
    sut.currentState = .pause
    sut.togglePlayPause()
    #expect(sut.currentState == .playing)
    sut.currentState = .playing
    sut.togglePlayPause()
    #expect(sut.currentState == .pause)
  }

  @Test("Test next success")
  func testNextSuccess() {
    let sut = makeSUT()
    let playlist = makeMockData()
    let track = playlist[0]
    sut.play(track: track, in: playlist)
    sut.next()
    #expect(sut.currentTrack == playlist[1])
  }

  @Test("Test next failed")
  func testNextFailed() {
    let sut = makeSUT()
    let playlist = makeMockData()
    let track = playlist[1]
    sut.play(track: track, in: playlist)
    sut.next()
    #expect(sut.currentTrack == playlist[1])
  }
  
  @Test("Test prev success")
  func testPrevSuccess() {
    let sut = makeSUT()
    let playlist = makeMockData()
    let track = playlist[1]
    sut.play(track: track, in: playlist)
    sut.previous()
    #expect(sut.currentTrack == playlist[0])
  }

  @Test("Test prev failed")
  func testPrevFailed() {
    let sut = makeSUT()
    let playlist = makeMockData()
    let track = playlist[0]
    sut.play(track: track, in: playlist)
    sut.previous()
    #expect(sut.currentTrack == playlist[0])
  }

  @Test("Test seek to")
  func testSeekTo() {
    let sut = makeSUT()
    sut.seek(to: 20)
    #expect(sut.currentTime == 20)
  }

  @Test("Test stop success")
  func testStopSuccess() {
    let sut = makeSUT()
    sut.currentTrack = makeMockData()[0]
    sut.currentTime = 20.0
    sut.duration = 30.0
    sut.currentState = .playing
    sut.stop()
    #expect(sut.currentTime == 0)
    #expect(sut.currentTrack == nil)
    #expect(sut.duration == 1)
    #expect(sut.currentState == .pause)
  }
}
