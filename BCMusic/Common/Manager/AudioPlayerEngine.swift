//
//  AudioPlayerEngine.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

import Foundation
import AVFoundation

@MainActor
protocol AudioPlayerEngineProtocol {
  var onTimeUpdate: ((Double, Double) -> Void)? { get set }
  var onStatusChange: ((CurrentPlayViewState) -> Void)? { get set }
  var onPlaybackEnded: (() -> Void)? { get set }
  
  func load(url: URL)
  func play()
  func pause()
  func stop()
  func seek(to seconds: Double)
}

@MainActor
final class AVAudioPlayerEngine: AudioPlayerEngineProtocol {
  var onPlaybackEnded: (() -> Void)?
  var onTimeUpdate: ((Double, Double) -> Void)?
  var onStatusChange: ((CurrentPlayViewState) -> Void)?

  private var player: AVPlayer?
  private var timeObserver: Any?
  private var statusObserver: NSKeyValueObservation?
  private var endObserver: NSObjectProtocol?

  func load(url: URL) {
    cleanupObservers()
    let item = AVPlayerItem(url: url)
    player = AVPlayer(playerItem: item)
    observePlayerStatus()
    observeEndPlayback(item: item)
    let interval = CMTime(seconds: 0.5, preferredTimescale: CMTimeScale(NSEC_PER_SEC))
    timeObserver = player?.addPeriodicTimeObserver(forInterval: interval, queue: .main) { [weak self] time in
      let currentSeconds = time.seconds
      Task { @MainActor [weak self] in
          guard let self else { return }
          let total = self.player?.currentItem?.duration.seconds ?? 0
          let validTotal = (total.isFinite && total > 0) ? total : 0
          self.onTimeUpdate?(currentSeconds, validTotal)
      }
    }
  }

  func play() {
    player?.play()
  }

  func pause() {
    player?.pause()
  }

  func stop() {
    player?.pause()
    cleanupObservers()
    player = nil
  }

  func seek(to seconds: Double) {
    player?.seek(to: CMTime(seconds: seconds, preferredTimescale: 600))
  }

  private func observePlayerStatus() {
    statusObserver = player?.observe(\.timeControlStatus, options: [.new]) { [weak self] player, _ in
      let status = player.timeControlStatus
      Task { @MainActor [weak self] in
        guard let self else { return }
        switch status {
        case .waitingToPlayAtSpecifiedRate:
          self.onStatusChange?(.loading)
        case .playing:
          self.onStatusChange?(.playing)
        case .paused:
          self.onStatusChange?(.pause)
        @unknown default:
          self.onStatusChange?(.idle)
        }
      }
    }
  }

  private func observeEndPlayback(item: AVPlayerItem) {
    endObserver = NotificationCenter.default.addObserver(forName: AVPlayerItem.didPlayToEndTimeNotification , object: item, queue: .main) { [weak self] _ in
      Task { @MainActor [weak self] in
        self?.onPlaybackEnded?()
      }
    }
  }

  private func cleanupObservers() {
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
