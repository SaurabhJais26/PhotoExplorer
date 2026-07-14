//
//  URLSessionNetworkClient.swift
//  PhotoExplorer
//
//  Created by Saurabh Jaiswal on 13/07/26.
//

import Foundation

final class URLSessionNetworkClient: NetworkClient {
    
    private let session: URLSession
    
    init(session: URLSession = .shared) {
        self.session = session
    }
    
    
    func send<T: Decodable>(_ endpoint: Endpoint) async throws -> T {
        
        let request = try buildRequest(from: endpoint)
        
        let (data, response) = try await session.data(for: request)
        
        try validate(response)
        
        do {
            
            return try JSONDecoder().decode(
                T.self,
                from: data
            )
            
        } catch {
            
            throw NetworkError.decodingFailed
        }
    }
    
    
    private func buildRequest(from endpoint: Endpoint) throws -> URLRequest {
        
        guard var components = URLComponents(
            url: APIConfiguration.baseURL,
            resolvingAgainstBaseURL: false
        ) else {
            
            throw NetworkError.invalidURL
        }
        
        components.path = endpoint.path
        components.queryItems = endpoint.queryItems
        
        guard let url = components.url else {
            throw NetworkError.invalidURL
        }
        
        var request = URLRequest(url: url)
        
        request.httpMethod = endpoint.method.rawValue
        
        request.httpBody = endpoint.body
        
        endpoint.headers?.forEach {
            request.setValue(
                $0.value,
                forHTTPHeaderField: $0.key
            )
        }
        
        return request
    }
    
    
    private func validate(_ response: URLResponse) throws {

        guard let httpResponse = response as? HTTPURLResponse else {

            throw NetworkError.invalidResponse
        }

        guard 200...299 ~= httpResponse.statusCode else {

            throw NetworkError.invalidStatusCode(
                httpResponse.statusCode
            )
        }
    }
    
}
