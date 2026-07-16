//
//  PhotoExplorerApp.swift
//  PhotoExplorer
//
//  Created by Saurabh Jaiswal on 13/07/26.
//

import SwiftUI

@main
struct PhotoExplorerApp: App {

    var body: some Scene {

        WindowGroup {

            AlbumListView(
                viewModel: AlbumViewModel(
                    service: AlbumService(
                        client: URLSessionNetworkClient()
                    )
                )
            )
        }
    }
}
