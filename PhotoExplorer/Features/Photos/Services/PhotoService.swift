//
//  PhotoService.swift
//  PhotoExplorer
//
//  Created by Saurabh Jaiswal on 16/07/26.
//

import Foundation

protocol PhotoServiceProtocol {

    func fetchPhotos(
        albumId: Int
    ) async throws -> [Photo]
}

final class PhotoService: PhotoServiceProtocol {

    private let client: NetworkClient

    init(client: NetworkClient) {
        self.client = client
    }

    func fetchPhotos(
        albumId: Int
    ) async throws -> [Photo] {

        try await client.send(
            PhotosEndpoint.photos(albumId: albumId)
        )
    }
}
