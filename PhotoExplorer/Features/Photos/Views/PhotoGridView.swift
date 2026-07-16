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
    
    private let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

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
                photoGrid
                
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
        .navigationBarTitleDisplayMode(.inline)
        .task {
            
            if viewModel.photos.isEmpty {
                
                await viewModel.loadPhotos(
                    albumId: album.id
                )
            }
        }
    }
    
    private var photoGrid: some View {

        ScrollView {

            LazyVGrid(
                columns: columns,
                spacing: 16
            ) {

                ForEach(viewModel.photos) { photo in

                    PhotoCard(photo: photo)
                }
            }
            .padding()
        }
    }
}
