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
    
    var state: ViewState = .initialLoading
    var isRefreshing = false
    
    init(service: AlbumServiceProtocol) {
        self.service = service
    }
    
    @MainActor
    func loadAlbums(refresh: Bool = false) async {
        
        if refresh {
            isRefreshing = true
        } else {
            state = .initialLoading
        }
        
        defer {
            isRefreshing = false
        }
        
        do {
            albums = try await service.fetchAlbums()
            
            guard !Task.isCancelled else {
                return
            }
            
            self.albums = albums
            state = .loaded
            
        } catch is CancellationError {
            return
            // Ignore task cancellation
        }
        
        catch {
            guard !Task.isCancelled else {
                return
            }
            
            state = .failed(error.localizedDescription)
        }
    }
}
