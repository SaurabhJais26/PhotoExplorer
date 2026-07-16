//
//  AppContainer+Factory.swift
//  PhotoExplorer
//
//  Created by Saurabh Jaiswal on 16/07/26.
//

import SwiftUI

extension AppContainer {

    @ViewBuilder
    func makeAlbumListView() -> some View {

        AlbumListView(
            container: self,
            viewModel: AlbumViewModel(
                service: albumService
            )
        )
    }

    @ViewBuilder
    func makePhotoGridView(
        album: Album
    ) -> some View {

        PhotoGridView(
            viewModel: PhotoViewModel(
                service: photoService
            ),
            album: album
        )
    }
}
