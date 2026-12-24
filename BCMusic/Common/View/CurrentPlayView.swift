//
//  CurrentPlayView.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

import SwiftUI

struct CurrentPlayView: View {
  @Environment(AudioPlayerManager.self) private var audioPlayer

  @State private var isDragging = false
  @State private var dragValue: Double = 0
  var body: some View {
    VStack(spacing: 10) {
      switch audioPlayer.currentState {
      case .loading:
        ProgressView()
      case .error:
        ContentUnavailableView(
            "audio_cant_play",
            systemImage: "music.note.list",
            description: Text("audio_cant_play_desc")
        )
      default:
        HStack(alignment: .center, spacing: 80) {
          Button(action: {
            Task { @MainActor in
              audioPlayer.previous()
            }
          }, label: {
            Image(systemName: "backward.fill")
              .font(.title2)
              .frame(width: 20, height: 20)
          })

          Button(action: {
            Task { @MainActor in
              audioPlayer.togglePlayPause()
            }
          }, label: {
            switch audioPlayer.currentState {
            case .playing:
              Image(systemName: "pause.fill")
                .font(.title2)
                .frame(width: 20, height: 20)
            case .pause:
              Image(systemName: "play.fill")
                .font(.title2)
                .frame(width: 20, height: 20)
            default:
              EmptyView()
            }
          })

          Button(action: {
            Task { @MainActor in
              audioPlayer.next()
            }
          }, label: {
            Image(systemName: "forward.fill")
              .font(.title2)
              .frame(width: 20, height: 20)
          })
        }

        Slider(
          value: Binding(
              get: { isDragging ? dragValue : audioPlayer.currentTime },
              set: { newValue in
                  dragValue = newValue
              }
          ),
          in: 0...max(audioPlayer.duration, 1),
          onEditingChanged: { editing in
              isDragging = editing
              if !editing {
                  audioPlayer.seek(to: dragValue)
              }
          }
        )

        Text("\(audioPlayer.currentTime.formattedTime)")
      }
      
    }
    .padding(.horizontal, 16)
    .padding(.vertical, 20)
    .frame(maxWidth: .infinity)
    .frame(height: 150.0)
    .background(.ultraThinMaterial)
    .accessibilityElement(children: .contain)
    .accessibilityIdentifier(BCMusicAccessibility.miniPlayer.rawValue)
  }
}

#Preview {
    CurrentPlayView()
}
