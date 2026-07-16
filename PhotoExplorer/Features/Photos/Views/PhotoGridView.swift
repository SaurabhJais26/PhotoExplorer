//
//  PhotoGridView.swift
//  PhotoExplorer
//
//  Created by Saurabh Jaiswal on 16/07/26.
//

import SwiftUI

struct PhotoGridView: View {

    @State private var viewModel: PhotoViewModel

    let album: Album

    init(
        viewModel: PhotoViewModel,
        album: Album
    ) {
        _viewModel = State(initialValue: viewModel)
        self.album = album
    }

    var body: some View {

        Group {
            switch viewModel.state {
            case .initialLoading:
                ProgressView()
                
            case .loaded:
                Text("Loaded \(viewModel.photos.count) photos")
                
            case .failed(let message):
                ErrorView(
                    message: message,
                    retryAction: {
                        Task {
                            await viewModel.loadPhotos(
                                albumId: album.id
                            )
                        }
                    }
                )
                
            }
        }
        .navigationTitle("Photos")
        .task {
            
            if viewModel.photos.isEmpty {
                
                await viewModel.loadPhotos(
                    albumId: album.id
                )
            }
        }
    }
}
