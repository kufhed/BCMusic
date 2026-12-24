//
//  NetworkManagerMock.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

import Foundation
@testable import BCMusic

final class NetworkManagerMock: NetworkManagerProtocol {
  var result: Result<Any, Error>?
  private(set) var receivedEndpoint: EndpointProtocol?
  private(set) var requestCalledCount = 0

  func request<T: Decodable>(_ endpoint: EndpointProtocol) async throws -> T {
    requestCalledCount += 1
    receivedEndpoint = endpoint

    guard let result else {
      throw NetworkError.unknownError
    }

    switch result {
    case .success(let value):
      guard let typedValue = value as? T else {
          throw NetworkError.errorDecodeJSON
      }

      return typedValue
    case .failure(let error):
      throw error
    }
  }
}
