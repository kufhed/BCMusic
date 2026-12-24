//
//  BCMusicApp.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

import SwiftUI

@main
struct BCMusicApp: App {
    var body: some Scene {
        WindowGroup {
          RootView()
        }
        .environment(AudioPlayerManager.shared)
    }
}
