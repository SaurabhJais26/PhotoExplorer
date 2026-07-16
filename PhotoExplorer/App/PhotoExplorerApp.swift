//
//  PhotoExplorerApp.swift
//  PhotoExplorer
//
//  Created by Saurabh Jaiswal on 13/07/26.
//

import SwiftUI

@main
struct PhotoExplorerApp: App {
    
    @State
    private var container = AppContainer()

    var body: some Scene {

        WindowGroup {
            AlbumListView(
                viewModel: AlbumViewModel(
                    service: container.albumService
                ),
                photoService: container.photoService
            )
        }
    }
}
