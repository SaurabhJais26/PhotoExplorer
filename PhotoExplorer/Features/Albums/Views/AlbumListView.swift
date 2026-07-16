//
//  AlbumListView.swift
//  PhotoExplorer
//
//  Created by Saurabh Jaiswal on 13/07/26.
//

import SwiftUI

struct AlbumListView: View {
    
    
    @State
    private var viewModel: AlbumViewModel
    private let photoService: PhotoServiceProtocol
    
    @State private var searchText = ""
    
    init(viewModel: AlbumViewModel,
         photoService: PhotoServiceProtocol
    ) {
        _viewModel = State(initialValue: viewModel)
        self.photoService = photoService
    }
    
    private var filteredAlbums: [Album] {
        if searchText.isEmpty {
            return viewModel.albums
        }
        return viewModel.albums.filter {
            $0.title.localizedCaseInsensitiveContains(searchText)
        }
    }
    
    var body: some View {
        
        NavigationStack {
            
            content
                .navigationTitle("Photo Explorer")
                .navigationBarTitleDisplayMode(.large)
        }
        .task {
            if viewModel.albums.isEmpty {
                    await viewModel.loadAlbums()
            }
        }
    }
    
    
    
    @ViewBuilder
    private var content: some View {
        
        switch viewModel.state {
            
        case .initialLoading:
            VStack(spacing: 20) {
                
                ProgressView()
                
                Text("Fetching Albums...")
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            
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
        
        List(filteredAlbums) { album in
            
            NavigationLink {
                
                PhotoGridView(
                    viewModel: PhotoViewModel(
                        service: photoService),
                    album: album
                )
                
            } label: {
                
                AlbumRowView(album: album)
            }
        }
        .listStyle(.plain)
        .refreshable {
            await viewModel.loadAlbums(refresh: true)
        }
        .searchable(
            text: $searchText,
            prompt: "Search Albums"
        )
    }
}


