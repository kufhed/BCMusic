//
//  MusicItemView.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

import SwiftUI

struct MusicItemView: View {
  let imageUrl: String
  let trackTitle: String
  let trackArtist: String
  let trackAlbum: String
  var musicItemViewState: MusicItemViewState = .playing

  var body: some View {
    HStack(alignment: .center, spacing: 8.0) {
      AsyncImage(url: URL.init(string: imageUrl)) { phase in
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

      VStack(spacing: 2) {
        Text(trackTitle)
          .font(.system(size: 14, weight: .bold))
        Text(trackArtist)
          .font(.system(size: 14, weight: .regular))
        Text(trackAlbum)
          .font(.system(size: 14, weight: .thin))
      }
      .padding(.leading, 8)
      
      Spacer()

      switch musicItemViewState {
      case .playing:
        Image("music_indicator")
          .resizable()
          .scaledToFit()
          .frame(width: 50, height: 30)
      case .idle:
        EmptyView()
      }
    }
    .padding(.horizontal, 24)
    .padding(.vertical, 10)
  }
}


#Preview {
  MusicItemView(imageUrl: "https://yt3.googleusercontent.com/qVb_uk5JJ-FyTIoESoeL080jtUIIvjdN-aQbRtUTREMMsenXd-txpbgtYaoYi5t3G7h_GBwT79zD5ppkEA=w1425-h1425-l90-rj", trackTitle: "Negoro Angin", trackArtist: "Denny Caknan", trackAlbum: "Negoro Angin", musicItemViewState: .playing)
}
