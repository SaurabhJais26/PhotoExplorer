//
//  AlbumService.swift
//  PhotoExplorer
//
//  Created by Saurabh Jaiswal on 15/07/26.
//

import Foundation

protocol AlbumServiceProtocol {

    func fetchAlbums() async throws -> [Album]
}


final class AlbumService: AlbumServiceProtocol {

    private let client: NetworkClient

    init(client: NetworkClient) {
        self.client = client
    }

    func fetchAlbums() async throws -> [Album] {

        try await client.send(
            AlbumsEndpoint.getAlbums
        )
    }
}
