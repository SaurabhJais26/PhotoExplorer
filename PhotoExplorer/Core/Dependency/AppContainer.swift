//
//  AppContainer.swift
//  PhotoExplorer
//
//  Created by Saurabh Jaiswal on 16/07/26.
//

import Foundation

@MainActor
final class AppContainer {

    let networkClient: NetworkClient

    let albumService: AlbumServiceProtocol
    
    let photoService: PhotoServiceProtocol

    init() {

        let networkClient = URLSessionNetworkClient()

        self.networkClient = networkClient

        self.albumService = AlbumService(
            client: networkClient
        )
        
        self.photoService = PhotoService(
            client: networkClient
        )
    }
}
