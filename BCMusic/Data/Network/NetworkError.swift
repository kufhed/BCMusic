//
//  NetworkError.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

import Foundation
enum NetworkError: Error, Equatable {
  case invalidURL
  case noData
  case errorDecodeJSON
  case unknownError
  case networkDisconnected

  func showDescription() -> String {
    switch self {
    case .invalidURL:
      return String(localized: "invalid_url_error")
    case .noData:
      return String(localized: "invalid_url_error")
    case .errorDecodeJSON:
      return String(localized: "invalid_url_error")
    case .unknownError:
      return String(localized: "Something Wrong")
    case .networkDisconnected:
      return String(localized: "no_network")
    }
  }
}
