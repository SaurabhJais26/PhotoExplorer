//
//  Endpoint.swift
//  PhotoExplorer
//
//  Created by Saurabh Jaiswal on 13/07/26.
//

import Foundation

protocol Endpoint {

    /// API path (e.g. "/albums")
    var path: String { get }

    /// HTTP method
    var method: HTTPMethod { get }

    /// Request headers
    var headers: [String: String]? { get }

    /// Request body
    var body: Data? { get }

    /// Query parameters
    var queryItems: [URLQueryItem]? { get }
}
