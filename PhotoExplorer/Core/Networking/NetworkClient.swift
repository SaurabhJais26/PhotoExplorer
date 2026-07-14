//
//  NetworkClient.swift
//  PhotoExplorer
//
//  Created by Saurabh Jaiswal on 13/07/26.
//

import Foundation

/// A generic networking client capable of sending any endpoint
/// and decoding any Decodable response.
protocol NetworkClient {

    func send<T: Decodable>(
        _ endpoint: Endpoint
    ) async throws -> T
}
