//
//  AppConfig.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

import Foundation

struct AppConfig {
  static let baseURL: URL = {
    guard let urlString = Bundle.main.object(forInfoDictionaryKey: "BaseURL") as? String,
      let url = URL(string: urlString) else {
      return URL(string: "")!
    }

    return url
  }()
}
