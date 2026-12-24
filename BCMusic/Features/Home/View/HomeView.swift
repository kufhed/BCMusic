//
//  View.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

import SwiftUI

struct HomeView: View {

  @State private var viewModel: HomeViewModel
  @State private var searchText = ""

  init(viewModel: HomeViewModel) {
    self.viewModel = viewModel
    self.searchText = searchText
  }
  
  var body: some View {
    VStack(alignment: .center, spacing: 0) {
      HStack {
        TextField("Cari Lagu/Artis....",text: $searchText)
          .onSubmit {
            Task {
              await viewModel.fetchMusicList(term: searchText)
            }
          }
          .padding(.leading, 24)
          .padding(.vertical, 10)
          .contentShape(Rectangle())
          .background(Color(.systemBackground))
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
          EmptyView()
        case .loading:
          List(0..<5, id: \.self) { _ in
            MusicItemView(track: MusicTrackModel(), musicItemViewState: .idle)
              .listRowBackground(Color.clear)
          }
          .listStyle(.plain)
          .scrollContentBackground(.hidden)
          .redacted(reason: .placeholder)
        case .success(let tracks):
          List(tracks) { track in
            MusicItemView(track: track, musicItemViewState: .playing)
              .listRowBackground(Color.clear)
          }
          .listStyle(.plain)
          .scrollContentBackground(.hidden)
        case .empty:
          ContentUnavailableView("Lagu Tidak Ditemukan", systemImage: "magnifyingglass")
        case .failed(let error):
          ContentUnavailableView("Terjadi Kesalahan", systemImage: "exclamationmark.triangle", description: Text(error.localizedDescription))
        }
      }
      .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    .background(Color(.systemBackground))
    .navigationTitle("BC Music")
    
  }
}

#Preview {
  HomeView(viewModel: HomeViewModel())
}
