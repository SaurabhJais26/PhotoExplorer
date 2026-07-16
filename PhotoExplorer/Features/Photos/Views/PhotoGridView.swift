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

        Text(album.title)
            .navigationTitle("Photos")
            .task {

                await viewModel.loadPhotos(
                    albumId: album.id
                )
            }
    }
}
