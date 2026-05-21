//
//  NetworkError.swift
//  Task Explorer
//
//  Created by Alvin Reyvaldo on 20/05/26.
//

import Foundation

enum NetworkError: Error, Equatable, LocalizedError {
    case invalidURL
    case noConnection
    case requestFailed(statusCode: Int)
    case decodingFailed
    case unknown
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Something went wrong building the request."
        case .noConnection:
            return "No internet connection. Please check your network and try again."
        case .requestFailed(let statusCode):
            return "The server responded with an error (\(statusCode)). Please try again."
        case .decodingFailed:
            return "We couldn't read the data from the server."
        case .unknown:
            return "An unexpected error occurred. Please try again."
        }
    }
}
