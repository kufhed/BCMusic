//
//  AudioPlayerEngineMock.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

import Testing
import Foundation
@testable import BCMusic

@MainActor
final class AudioPlayerEngineMock: AudioPlayerEngineProtocol {
  var onTimeUpdate: ((Double, Double) -> Void)?
  
  var onStatusChange: ((BCMusic.CurrentPlayViewState) -> Void)?
  
  var onPlaybackEnded: (() -> Void)?
  
  func load(url: URL) {
    
  }
  
  func play() {
    
  }
  
  func pause() {
    
  }
  
  func stop() {
    
  }
  
  func seek(to seconds: Double) {
    
  }
  
  
}
