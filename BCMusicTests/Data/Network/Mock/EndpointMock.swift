//
//  EndpointMock.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

import Testing
import Alamofire
@testable import BCMusic

enum EndpointMock: EndpointProtocol {

  case invalidUrl
  case validUrl
  
  var urlString: String {
    switch self {
    case .invalidUrl:
      return ""
    case .validUrl:
      return "https://google.com"
    }
  }
  
  var method: HTTPMethod {
    return .get
  }
  
  var parameters: Parameters? {
    return nil
  }
  
  var encoding: ParameterEncoding {
    return URLEncoding.default
  }
  
  
}
