//
//  AudioPlayerManager.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

import Foundation
import AVFoundation

@MainActor
@Observable
final class AudioPlayerManager {
  static let shared = AudioPlayerManager()
  var tracks: [MusicTrackModel] = []
  var currentTrack: MusicTrackModel?
  var currentTime: Double = 0
  var duration: Double = 1
  var currentState: CurrentPlayViewState = .idle
  
  private var engine: AudioPlayerEngineProtocol?
  private var timeObserver: Any?
  private var endObserver: NSObjectProtocol?
  private var statusObserver: NSKeyValueObservation?

  init(engine: AudioPlayerEngineProtocol) {
    self.engine = engine
    configureAudioSession()
  }
  
  convenience init() {
    self.init(engine: AVAudioPlayerEngine())
  }

  private func configureAudioSession() {
    Task.detached(priority: .userInitiated) {
      do {
          try AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
          try AVAudioSession.sharedInstance().setActive(true)
      } catch { print("Gagal setup audio session: \(error.localizedDescription)")}
    }
  }

  func play(track: MusicTrackModel, in playlist: [MusicTrackModel]? = nil) {
    if let playlist {
      self.tracks = playlist
    }

    if currentTrack?.id == track.id, engine != nil {
      togglePlayPause()
      return
    }

    guard let urlString = track.previewUrl,
          let url = URL(string: urlString) else {
      self.stop()
      currentState = .error
      return
    }

    currentTrack = track
    setupPlayer(with: url)
    engine?.play()
    currentState = .playing
  }

  func togglePlayPause() {
    guard let engine else { return }
    if currentState == .playing {
      engine.pause()
      currentState = .pause
      return
    }

    engine.play()
    currentState = .playing
  }

  func next() {
    guard let currentTrack,
          let index = tracks.firstIndex(where: { $0.trackId == currentTrack.id }),
          index + 1 < tracks.count else { return }
    play(track: tracks[index + 1])
  }

  func previous() {
    guard let currentTrack,
          let index = tracks.firstIndex(where: { $0.trackId == currentTrack.id }),
          index - 1 >= 0 else { return }
    play(track: tracks[index - 1])
  }

  func seek(to second: Double) {
    guard let engine else { return }
    engine.seek(to: second)
    currentTime = second
  }

  func stop() {
    engine?.pause()
    engine = nil
    currentTrack = nil
    currentTime = 0
    duration = 1
    currentState = .pause
  }

  private func setupPlayer(with url: URL) {
    currentTime = 0
    duration = 1
  
    observePlayerStatus()
    observeTime()
    observeEndPlayback()
    engine?.load(url: url)
  }

  private func observeTime() {
    engine?.onTimeUpdate = { [weak self] (currentSecond, validTotal) in
      guard let self else { return }
      Task { @MainActor in
        self.currentTime = currentSecond
        self.duration = validTotal
      }
      
    }
  }
  
  private func observePlayerStatus() {
    engine?.onStatusChange = { [weak self] state in
      Task { @MainActor [weak self] in
        self?.currentState = state
      }
    }
  }
  
  private func observeEndPlayback() {
    engine?.onPlaybackEnded = { [weak self] in
      self?.next()
    }
  }
}
