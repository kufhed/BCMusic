//
//  MusicItemView.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

import SwiftUI

struct MusicItemView: View {
  let track: MusicTrackModel
  var musicItemViewState: MusicItemViewState = .playing

  var body: some View {
    HStack(alignment: .center, spacing: 8.0) {
      AsyncImage(url: URL.init(string: track.artworkUrl100 ?? "")) { phase in
        switch phase {
        case .empty:
          ProgressView()
        case .success(let image):
          image.resizable().scaledToFit()
        case .failure(let error):
          Image(systemName: "music.note").foregroundStyle(.secondary)
        @unknown default:
          Image(systemName: "music.note").foregroundStyle(.secondary)
        }
      }
      .frame(width: 60, height: 60)
      .clipShape(RoundedRectangle(cornerRadius: 8))

      VStack(alignment: .leading, spacing: 2) {
        Text(track.trackName ?? "")
          .font(.system(size: 14, weight: .bold))
        Text(track.artistName ?? "")
          .font(.system(size: 14, weight: .regular))
        Text(track.collectionName ?? "")
          .font(.system(size: 14, weight: .thin))
      }
      .padding(.leading, 8)
      
      Spacer()

      switch musicItemViewState {
      case .playing:
        Image("music_indicator")
          .resizable()
          .scaledToFill()
          .frame(width: 50, height: 30)
      case .idle:
        EmptyView()
      }
    }
    .padding(.horizontal, 0)
    .padding(.vertical, 0)
  }
}


#Preview {
  MusicItemView(track: MusicTrackModel(artworkUrl100: "https://yt3.googleusercontent.com/qVb_uk5JJ-FyTIoESoeL080jtUIIvjdN-aQbRtUTREMMsenXd-txpbgtYaoYi5t3G7h_GBwT79zD5ppkEA=w1425-h1425-l90-rj", trackName: "Negoro Angin", artistName: "Denny Caknan", trackId: 324324234, collectionName: "Negoro Angin"), musicItemViewState: .playing)
}
