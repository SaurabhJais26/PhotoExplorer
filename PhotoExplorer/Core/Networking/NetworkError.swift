//
//  NetworkError.swift
//  PhotoExplorer
//
//  Created by Saurabh Jaiswal on 13/07/26.
//

import Foundation

enum NetworkError: LocalizedError {

    case invalidURL
    case invalidResponse
    case invalidStatusCode(Int)
    case decodingFailed
    case noInternet
    case unknown(Error)

    var errorDescription: String? {

        switch self {

        case .invalidURL:
            return "The request URL is invalid."

        case .invalidResponse:
            return "Invalid response received from the server."

        case .invalidStatusCode(let code):
            return "Server returned status code \(code)."

        case .decodingFailed:
            return "Unable to decode server response."

        case .noInternet:
            return "No internet connection."

        case .unknown(let error):
            return error.localizedDescription
        }
    }
}
