//
//  PhotoViewModel.swift
//  PhotoExplorer
//
//  Created by Saurabh Jaiswal on 16/07/26.
//

import Foundation
import Observation

@Observable
final class PhotoViewModel {

    private let service: PhotoServiceProtocol

    var photos: [Photo] = []
    var state: ViewState = .initialLoading

    init(service: PhotoServiceProtocol) {
        self.service = service
    }

    @MainActor
    func loadPhotos(albumId: Int) async {

        state = .initialLoading

        do {

            photos = try await service.fetchPhotos(
                albumId: albumId
            )

            state = .loaded

        } catch is CancellationError {

            return

        } catch {

            state = .failed(error.localizedDescription)
        }
    }
}
