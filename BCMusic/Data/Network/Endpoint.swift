//
//  Endpoint.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

import Foundation
import Alamofire

enum Endpoint {
  case pokemons(offset: Int, limit: Int)
  case pokemon(id: String)
  
  var urlString: String {
    switch self {
    case .pokemons:
      return "\(AppConfig.baseURL)/pokemon/"
    case .pokemon(let id):
      return "\(AppConfig.baseURL)/pokemon/\(id)/"
    }
  }

  var method: HTTPMethod {
    switch self {
    case .pokemons, .pokemon:
      return .get
    }
  }

  var parameters: Parameters? {
    switch self {
    case .pokemons(let offset, let limit):
      let parameters = ["offset": offset, "limit": limit]
      return parameters
    default:
      return nil
    }
  }

  var encoding: ParameterEncoding {
    switch self {
    case .pokemons:
      return URLEncoding.default
    case .pokemon:
      return URLEncoding.default
    }
  }
}
