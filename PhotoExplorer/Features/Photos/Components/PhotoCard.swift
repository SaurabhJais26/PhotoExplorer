//
//  PhotoCard.swift
//  PhotoExplorer
//
//  Created by Saurabh Jaiswal on 16/07/26.
//

import SwiftUI

struct PhotoCard: View {
    
    let photo: Photo
    
    var body: some View {
        
        VStack(alignment: .leading) {
            
            AsyncImage(
                url: URL(string: photo.thumbnailUrl)
            ) { image in
                
                image
                    .resizable()
                    .scaledToFill()
                
            } placeholder: {
                
                ProgressView()
            }
            .frame(height: 150)
            .frame(maxWidth: .infinity)
            .clipped()
            .clipShape(
                RoundedRectangle(cornerRadius: 12)
            )
            
            Text(photo.title)
                .font(.caption)
                .lineLimit(2)
        }
    }
}
