//
//  PhotosEndpoint.swift
//  PhotoExplorer
//
//  Created by Saurabh Jaiswal on 16/07/26.
//

import Foundation

enum PhotosEndpoint: Endpoint {

    case photos(albumId: Int)

    var path: String {
        "/photos"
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

        switch self {

        case .photos(let albumId):

            return [
                URLQueryItem(
                    name: "albumId",
                    value: "\(albumId)"
                )
            ]
        }
    }
}
