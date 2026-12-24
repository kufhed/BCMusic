//
//  NetworkManager.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

import Foundation
import Alamofire

protocol NetworkManagerProtocol {
  func request<T: Decodable>(_ endpoint: Endpoint) async throws -> T
}

enum NetworkError: Error, Equatable {
  case invalidURL
  case noData
  case errorDecodeJSON
  case unknownError
  case networkDisconnected
}

class NetworkManager: NetworkManagerProtocol {
  private let session = Session()
  
  func request<T: Decodable>(_ endpoint: Endpoint) async throws -> T {
      guard let url = URL(string: endpoint.urlString) else {
          throw NetworkError.invalidURL
      }

      return try await withCheckedThrowingContinuation { continuation in
          self.session.request(url, method: endpoint.method, parameters: endpoint.parameters, encoding: endpoint.encoding)
           .responseDecodable(of: T.self, completionHandler: { response in
             switch response.result {
             case .success(let object):
                 continuation.resume(returning: object)
             case .failure(let error):
               if let urlError = error.asAFError?.underlyingError as? URLError,
                  [URLError.Code.notConnectedToInternet,
                              .networkConnectionLost,
                   .timedOut].contains(urlError.code) {
                   continuation.resume(throwing: NetworkError.networkDisconnected)
                 return
               }

               var networkError: NetworkError = .invalidURL
               switch error {
               case .invalidURL:
                 networkError = .invalidURL
               case .responseValidationFailed:
                 networkError = .errorDecodeJSON
               case .responseSerializationFailed:
                 networkError = .errorDecodeJSON
               default:
                 networkError = .unknownError
               }

                 continuation.resume(throwing: networkError)
             }
           })
      }
  }
}
