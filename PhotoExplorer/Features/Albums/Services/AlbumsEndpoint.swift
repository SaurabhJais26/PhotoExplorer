//
//  AlbumsEndpoint.swift
//  PhotoExplorer
//
//  Created by Saurabh Jaiswal on 15/07/26.
//

import Foundation

enum AlbumsEndpoint: Endpoint {

    case getAlbums

    var path: String {
        switch self {
        case .getAlbums:
            return "/albums"
        }
    }

    var method: HTTPMethod {
        .get
    }

    var headers: [String : String]? {
        nil
    }

    var body: Data? {
        nil
    }

    var queryItems: [URLQueryItem]? {
        nil
    }
}
