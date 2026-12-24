//
//  NetworkManagerTest.swift
//  BCMusic
//
//  Created by Kukuh Frehadtomo on 24/12/26.
//

import Foundation
import Alamofire
import Testing
@testable import BCMusic

private struct MockResponse: Decodable, Equatable {
    let id: Int
    let title: String
}

@Suite(.serialized)
struct NetworkManagerTest {

  private func makeSUT() -> NetworkManager {
    let config = URLSessionConfiguration.ephemeral
    config.protocolClasses = [MockURLProtocol.self]
    let session = Session(configuration: config)
    return NetworkManager(session: session)
  }

  @Test("Test Decode JSON Success")
  func requestSuccess() async throws {
    let sut = makeSUT()
    let jsonData = """
      {"id": 3423432, "title": "test denny"}
      """.data(using: .utf8)!
    
    MockURLProtocol.requestHandler = { request in
      let response = HTTPURLResponse(url: request.url!, statusCode: 200, httpVersion: nil, headerFields: nil)!
      return (response, jsonData)
    }

    let result: MockResponse = try await sut.request(Endpoint.searchMusic(term: "denny"))
    #expect(result == MockResponse(id: 3423432, title: "test denny"))
  }

  @Test("Test error with invalid url")
  func requestInvalidURL() async throws {
    let sut = makeSUT()
    await #expect(throws: NetworkError.invalidURL) {
      let _: MockResponse = try await sut.request(EndpointMock.invalidUrl)
    }
  }

  @Test("Test error network disconnect")
  func requestWithNetworkDisconnect() async throws {
    let sut = makeSUT()
    MockURLProtocol.requestHandler = { _ in
      throw URLError(.notConnectedToInternet)
    }

    let endpoint = EndpointMock.invalidUrl
    await #expect(throws: NetworkError.networkDisconnected) {
      let _: MockResponse = try await sut.request(EndpointMock.validUrl)
    }
  }

  @Test("Test error with Decode JSON error")
  func requestDecodeError() async {
    let sut = makeSUT()
    let invalidJSON = #"{"wrong_key": true}"#.data(using: .utf8)!

    MockURLProtocol.requestHandler = { request in
      let response = HTTPURLResponse(
          url: request.url!,
          statusCode: 200,
          httpVersion: nil,
          headerFields: nil
      )!
      return (response, invalidJSON)
    }

    await #expect(throws: NetworkError.errorDecodeJSON) {
      let _: MockResponse = try await sut.request(EndpointMock.validUrl)
    }
  }
}
