//
//  HomeViewModel.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

import SwiftUI

@Observable
final class HomeViewModel {
  var tracks: [MusicTrackModel] = [MusicTrackModel(artworkUrl100: "https://yt3.googleusercontent.com/qVb_uk5JJ-FyTIoESoeL080jtUIIvjdN-aQbRtUTREMMsenXd-txpbgtYaoYi5t3G7h_GBwT79zD5ppkEA=w1425-h1425-l90-rj", trackName: "Furiosa: A Mad Max Saga", artistName: "George Miller", trackId: 1738751464, collectionName: "末日先鋒 - 五部電影套裝"), MusicTrackModel(artworkUrl100: "https://is1-ssl.mzstatic.com/image/thumb/Video211/v4/5e/44/ad/5e44ade6-833b-61ac-3872-4a6c2a6d6369/04ff429f-4a78-403c-9e4f-53d2cdda91e5_fid785558_WB_oiid961294_REG_Furiosa_A_Mad_Max_Saga_EN_EN_2000x3000_FSLSRP3.lsr/100x100bb.jpg", trackName: "Furiosa: A Mad Max Saga", artistName: "George Miller", trackId: 1738751464, collectionName: "末日先鋒 - 五部電影套裝"), MusicTrackModel(artworkUrl100: "https://yt3.googleusercontent.com/qVb_uk5JJ-FyTIoESoeL080jtUIIvjdN-aQbRtUTREMMsenXd-txpbgtYaoYi5t3G7h_GBwT79zD5ppkEA=w1425-h1425-l90-rj", trackName: "Furiosa: A Mad Max Saga", artistName: "George Miller", trackId: 1738751464, collectionName: "末日先鋒 - 五部電影套裝"), MusicTrackModel(artworkUrl100: "https://is1-ssl.mzstatic.com/image/thumb/Video211/v4/5e/44/ad/5e44ade6-833b-61ac-3872-4a6c2a6d6369/04ff429f-4a78-403c-9e4f-53d2cdda91e5_fid785558_WB_oiid961294_REG_Furiosa_A_Mad_Max_Saga_EN_EN_2000x3000_FSLSRP3.lsr/100x100bb.jpg", trackName: "Furiosa: A Mad Max Saga", artistName: "George Miller", trackId: 1738751464, collectionName: "末日先鋒 - 五部電影套裝"), MusicTrackModel(artworkUrl100: "https://yt3.googleusercontent.com/qVb_uk5JJ-FyTIoESoeL080jtUIIvjdN-aQbRtUTREMMsenXd-txpbgtYaoYi5t3G7h_GBwT79zD5ppkEA=w1425-h1425-l90-rj", trackName: "Furiosa: A Mad Max Saga", artistName: "George Miller", trackId: 1738751464, collectionName: "末日先鋒 - 五部電影套裝")]
  private let searchMusicUseCase: SearchMusicUseCaseProtocol
  var homeMusicFetchState: HomeMusicFetchState = .idle
  
  init(searchMusicUseCase: SearchMusicUseCaseProtocol = SearchMusicUseCase()) {
    self.searchMusicUseCase = searchMusicUseCase
  }

  func fetchMusicList(term: String) async {
    homeMusicFetchState = .loading
    do {
      let response = try await searchMusicUseCase.searchMusic(term: term)
      if (response.resultCount ?? 0) > 0 {
        tracks = response.results ?? []
        homeMusicFetchState = .success(musicTracks: tracks)
      } else {
        homeMusicFetchState = .empty
      }
    } catch {
      guard let error = error as? NetworkError else {
        homeMusicFetchState = .failed(error: .unknownError)
        return
      }

      homeMusicFetchState = .failed(error: error)
    }
  }

}
