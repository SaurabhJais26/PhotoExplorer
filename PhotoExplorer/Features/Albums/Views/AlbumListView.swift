//
//  ContentView.swift
//  PhotoExplorer
//
//  Created by Saurabh Jaiswal on 13/07/26.
//

import SwiftUI

struct AlbumListView: View {

    @State private var viewModel: AlbumViewModel

    init(viewModel: AlbumViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {

        NavigationStack {

            content
                .navigationTitle("Albums")
        }
        .task {
            await viewModel.loadAlbums()
        }
    }
    
    
    
    @ViewBuilder
    private var content: some View {

        switch viewModel.state {

        case .loading:
            ProgressView("Loading Albums...")

        case .loaded:
            albumList

        case .failed(let message):
            ErrorView(
                message: message,
                retryAction: {
                    Task {
                        await viewModel.loadAlbums()
                    }
                }
            )
        }
    }
    
    
    
    private var albumList: some View {

        List(viewModel.albums) { album in

            VStack(alignment: .leading, spacing: 8) {

                Text(album.title)
                    .font(.headline)

                Text("Album ID: \(album.id)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }
}


