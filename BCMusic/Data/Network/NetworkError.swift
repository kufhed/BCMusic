//
//  NetworkError.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

enum NetworkError: Error, Equatable {
  case invalidURL
  case noData
  case errorDecodeJSON
  case unknownError
  case networkDisconnected

  func showDescription() -> String {
    switch self {
    case .invalidURL:
      return "Sistem Tidak dikenal"
    case .noData:
      return "Data Tidak Tersedia"
    case .errorDecodeJSON:
      return "Terjadi Kesalahan Data"
    case .unknownError:
      return "Terjadi Kesalahan"
    case .networkDisconnected:
      return "Jaringan Bermasalah, Silakan Coba lagi"
    }
  }
}
