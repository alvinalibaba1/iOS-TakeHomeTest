//
//  StubURLProtocol.swift
//  Task ExplorerTests
//
//  Created by Alvin Reyvaldo on 20/05/26.
//

import Foundation

final class StubURLProtocol: URLProtocol {
    struct Stub {
        let data: Data?
        let response: HTTPURLResponse?
        let error: Error?
    }

    nonisolated(unsafe) static var stub: Stub?

    override class func canInit(with request: URLRequest) -> Bool { true }
    override class func canonicalRequest(for request: URLRequest) -> URLRequest { request }

    override func startLoading() {
        guard let stub = StubURLProtocol.stub else {
            client?.urlProtocolDidFinishLoading(self)
            return
        }
        if let error = stub.error {
            client?.urlProtocol(self, didFailWithError: error)
        } else {
            if let response = stub.response {
                client?.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)
            }
            if let data = stub.data {
                client?.urlProtocol(self, didLoad: data)
            }
            client?.urlProtocolDidFinishLoading(self)
        }
    }

    override func stopLoading() {}
}
