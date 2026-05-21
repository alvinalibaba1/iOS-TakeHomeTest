//
//  MockHTTPClient.swift
//  Task ExplorerTests
//
//  Created by Alvin Reyvaldo on 20/05/26.
//

import Foundation
@testable import Task_Explorer

final class MockHTTPClient: HTTPClient {
    var result: Result<[TaskDTO], Error> = .success([])

    func request<T: Decodable>(_ endpoint: EndPoint) async throws -> T {
        let dtos = try result.get()
        guard let typed = dtos as? T else {
            throw NetworkError.decodingFailed
        }
        return typed
    }
}
