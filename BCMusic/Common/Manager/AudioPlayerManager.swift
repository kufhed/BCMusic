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
  
  private var player: AVPlayer?
  private var timeObserver: Any?
  private var endObserver: NSObjectProtocol?
  private var statusObserver: NSKeyValueObservation?

  private init() {
    configureAudioSession()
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

    if currentTrack?.id == track.id, player != nil {
      togglePlayPause()
      return
    }

    guard let urlString = track.previewUrl,
          let url = URL(string: urlString) else { return }
    currentTrack = track
    setupPlayer(with: url)
    player?.play()
    currentState = .playing
  }

  func togglePlayPause() {
    guard let player else { return }
    if currentState == .playing {
      player.pause()
      currentState = .pause
      return
    }

    player.play()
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
    guard let player else { return }
    let target = CMTime(seconds: second, preferredTimescale: CMTimeScale(NSEC_PER_SEC))
    player.seek(to: target)
    currentTime = second
  }

  func stop() {
    cleanUpObserver()
    player?.pause()
    player = nil
    currentTrack = nil
    currentTime = 0
    duration = 1
    currentState = .pause
  }

  private func setupPlayer(with url: URL) {
    cleanUpObserver()
    currentTime = 0
    duration = 1
  
    let item = AVPlayerItem(url: url)
    player = AVPlayer(playerItem: item)
    let interval = CMTime(seconds: 0.5, preferredTimescale: CMTimeScale(NSEC_PER_SEC))
    observePlayerStatus()
    timeObserver = player?.addPeriodicTimeObserver(forInterval: interval, queue: .main) { [weak self] time in
      guard let self else { return }
      Task { @MainActor in
        self.currentTime = time.seconds
        if let total = self.player?.currentItem?.duration.seconds, total.isFinite, total > 0 {
          self.duration = total
        }
      }
    }

    endObserver = NotificationCenter.default.addObserver(forName: AVPlayerItem.didPlayToEndTimeNotification, object: item, queue: .main) { [weak self] _ in
      guard let self else { return }
      Task { @MainActor in
        self.next()
      }
    }
  }

  private func observePlayerStatus() {
    statusObserver = player?.observe(\.timeControlStatus, options: [.new]) { [weak self] player, _ in
            Task { @MainActor [weak self] in
                guard let self else { return }
                switch player.timeControlStatus {
                case .waitingToPlayAtSpecifiedRate:
                  self.currentState = .loading
                case .playing:
                  self.currentState = .playing
                case .paused:
                  self.currentState = .pause
                @unknown default:
                  self.currentState = .idle
                }
            }
        }
  }

  private func cleanUpObserver() {
    if let timeObserver {
      player?.removeTimeObserver(timeObserver)
      self.timeObserver = nil
    }
    if let endObserver {
      NotificationCenter.default.removeObserver(endObserver)
      self.endObserver = nil
    }
  
    statusObserver?.invalidate()
    statusObserver = nil
  }
}
