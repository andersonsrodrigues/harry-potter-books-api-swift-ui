//
//  APIServiceError.swift
//  HarryPotterBooks
//
//  Created by Anderson Rodrigues on 18/08/25.
//

import Foundation

enum APIServiceError: Error {
        case invalidURL
        case noData
        case decodingError(Error)
        case serverError(statusCode: Int, data: Data?)
        case networkError(Error)
}

extension APIServiceError: LocalizedError {
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "URL declared was invalid"
        case .noData:
            return "No data found from server"
        case .decodingError(let error):
            return "Failed to decode the response: \(error.localizedDescription)"
        case .serverError(let statusCode, _):
            return "Server response with error | Code: \(statusCode))"
        case .networkError(let error):
            return "Error internet connection: \(error.localizedDescription)"
        }
    }
}
