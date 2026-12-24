//
//  ContentView.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

import SwiftUI

struct RootView: View {
  @Environment(AudioPlayerManager.self) private var audioPlayer
  @State private var router = AppRouter()

  var body: some View {
    VStack(spacing: 0) {
      NavigationStack(path: $router.path) {
        HomeView(viewModel: HomeViewModel())
      }

      if audioPlayer.currentTrack != nil {
        CurrentPlayView().transition(.move(edge: .bottom).combined(with: .opacity))
      }
    }
    .animation(.easeInOut(duration: 0.25), value: audioPlayer.currentTrack != nil)
    .environment(router)
  }
}

#Preview {
    RootView()
}
