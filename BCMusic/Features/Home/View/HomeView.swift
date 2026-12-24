//
//  View.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

import SwiftUI

struct HomeView: View {

  @State private var viewModel = HomeViewModel()
  @State private var seachTex = ""

  init(viewModel: HomeViewModel = HomeViewModel()) {
    self.viewModel = viewModel
    self.seachTex = seachTex
  }
  
  var body: some View {
    VStack(alignment: .center, spacing: 0) {
      HStack {
        TextField("Cari Lagu/Artis....",text: $seachTex)
          .onSubmit {
            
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

      List(viewModel.tracks) { track in
        MusicItemView(track: track, musicItemViewState: .playing)
          .contentShape(Rectangle())
          .onTapGesture {
            
          }
          .listRowBackground(Color.clear)
      }
      .navigationTitle("BC Music")
      .scrollContentBackground(.hidden)
    }
    .background(Color(.systemBackground))
    
  }
}

#Preview {
  HomeView(viewModel: HomeViewModel())
}
