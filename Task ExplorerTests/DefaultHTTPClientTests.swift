//
//  DefaultHTTPClientTests.swift
//  Task ExplorerTests
//
//  Created by Alvin Reyvaldo on 20/05/26.
//

import Testing
import Foundation
@testable import Task_Explorer

@Suite(.serialized)
struct DefaultHTTPClientTests {

    private func makeSUT() -> DefaultHTTPClient {
        let config = URLSessionConfiguration.ephemeral
        config.protocolClasses = [StubURLProtocol.self]
        return DefaultHTTPClient(session: URLSession(configuration: config))
    }

    private func httpResponse(_ statusCode: Int) -> HTTPURLResponse {
        HTTPURLResponse(
            url: URL(string: "https://jsonplaceholder.typicode.com/todos")!,
            statusCode: statusCode,
            httpVersion: nil,
            headerFields: nil
        )!
    }

    @Test
    func request_withValidJSON_decodesResponse() async throws {
        let json = Data("""
        [{ "id": 1, "title": "Task A", "completed": false }]
        """.utf8)
        StubURLProtocol.stub = .init(data: json, response: httpResponse(200), error: nil)

        let dtos: [TaskDTO] = try await makeSUT().request(.tasks)

        #expect(dtos.count == 1)
        #expect(dtos.first?.title == "Task A")
        #expect(dtos.first?.completed == false)
    }

    @Test
    func request_withServerError_throwsRequestFailed() async {
        StubURLProtocol.stub = .init(data: Data("{}".utf8), response: httpResponse(500), error: nil)

        await #expect(throws: NetworkError.requestFailed(statusCode: 500)) {
            let _: [TaskDTO] = try await makeSUT().request(.tasks)
        }
    }

    @Test
    func request_withMalformedJSON_throwsDecodingFailed() async {
        StubURLProtocol.stub = .init(data: Data("not json".utf8), response: httpResponse(200), error: nil)

        await #expect(throws: NetworkError.decodingFailed) {
            let _: [TaskDTO] = try await makeSUT().request(.tasks)
        }
    }
}
