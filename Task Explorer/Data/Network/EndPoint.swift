//
//  EndPoint.swift
//  Task Explorer
//
//  Created by Alvin Reyvaldo on 20/05/26.
//

import Foundation

enum HTTPMethod: String {
    case get = "GET"
}

struct EndPoint {
    let path: String
    let method: HTTPMethod
    let queryItems: [URLQueryItem]
    
    private static let baseURL = "https://jsonplaceholder.typicode.com"
    
    func makeURL() throws -> URL {
        var components = URLComponents(string: EndPoint.baseURL)
        components?.path = path
        
        if !queryItems.isEmpty {
            components?.queryItems = queryItems
        }
        
        guard let url = components?.url else {
            throw NetworkError.invalidURL
        }
        return url
    }
}

extension EndPoint {
    static var tasks: EndPoint {
        EndPoint(path: "/todos", method: .get, queryItems: [])
    }
}
