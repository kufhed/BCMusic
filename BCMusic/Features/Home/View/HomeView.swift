//
//  View.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

import SwiftUI

struct HomeView: View {
  @Environment(AudioPlayerManager.self) private var audioPlayer
  @State private var viewModel: HomeViewModel
  @State private var searchText = ""

  init(viewModel: HomeViewModel) {
    self.viewModel = viewModel
  }
  
  var body: some View {
    VStack(alignment: .center, spacing: 0) {
      HStack {
        TextField("search_placeholder",text: $searchText)
          .onSubmit {
            Task {
              await viewModel.fetchMusicList(term: searchText)
            }
          }
          .padding(.leading, 24)
          .padding(.vertical, 10)
          .contentShape(Rectangle())
          .background(Color(.systemBackground))
          .accessibilityIdentifier(BCMusicAccessibility.searchTexField.rawValue)
      }
      .background(Color(.systemBackground))
      .overlay(
        RoundedRectangle(cornerRadius: 10)
          .stroke(Color.gray.opacity(0.4), lineWidth: 1)
      )
      .padding(.horizontal, 24)
      
      VStack {
        switch viewModel.homeMusicFetchState {
        case .idle:
          ContentUnavailableView(
              "empty_placeholder_title",
              systemImage: "music.note.list",
              description: Text("empty_placeholder_description")
          )
        case .loading:
          List(0..<5, id: \.self) { _ in
            MusicItemView(track: viewModel.createDummyTrack(), musicItemViewState: .idle)
              .listRowBackground(Color.clear)
          }
          .listStyle(.plain)
          .scrollContentBackground(.hidden)
          .redacted(reason: .placeholder)
        case .success(let tracks):
          List(tracks) { track in
            Button(action: {
              audioPlayer.play(track: track, in: tracks)
            }, label: {
              MusicItemView(track: track, musicItemViewState: audioPlayer.currentTrack?.trackId == track.trackId ? .playing: .idle)
                .listRowBackground(Color.clear)
            })
          }
          .listStyle(.plain)
          .scrollContentBackground(.hidden)
        case .empty:
          ContentUnavailableView(
              "search_empty_title",
              systemImage: "music.note.list",
              description: Text("search_empty_description")
          )
        case .failed(let error):
          ContentUnavailableView(
              "search_error_title",
              systemImage: "wifi.slash",
              description: Text(error.showDescription())
          )
        }
      }
      .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    .background(Color(.systemBackground))
    .navigationTitle("app_title")
    
  }
}

#Preview {
  HomeView(viewModel: HomeViewModel())
}
