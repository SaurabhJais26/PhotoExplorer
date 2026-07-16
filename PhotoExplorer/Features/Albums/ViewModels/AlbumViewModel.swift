//
//  AlbumViewModel.swift
//  PhotoExplorer
//
//  Created by Saurabh Jaiswal on 15/07/26.
//

import Foundation
import Observation

@Observable
final class AlbumViewModel {

    private let service: AlbumServiceProtocol

    var albums: [Album] = []

    var state: ViewState = .loading

    init(service: AlbumServiceProtocol) {
        self.service = service
    }

    @MainActor
    func loadAlbums() async {

        state = .loading

        do {

            albums = try await service.fetchAlbums()

            state = .loaded

        } catch {

            state = .failed(error.localizedDescription)
        }
    }
}
