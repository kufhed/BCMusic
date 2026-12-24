//
//  Endpoint.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

import Foundation
import Alamofire

enum Endpoint {
  case searchMusic(term: String)
  
  var urlString: String {
    switch self {
    case .searchMusic(let term):
      return "\(AppConfig.baseURL)/search?term=\(term)"
    }
  }

  var method: HTTPMethod {
    switch self {
    case .searchMusic:
      return .get
    }
  }

  var parameters: Parameters? {
    switch self {
    default:
      return nil
    }
  }

  var encoding: ParameterEncoding {
    switch self {
    case .searchMusic:
      return URLEncoding.default
    }
  }
}
