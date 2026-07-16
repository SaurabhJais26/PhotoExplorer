//
//  AlbumRowView.swift
//  PhotoExplorer
//
//  Created by Saurabh Jaiswal on 16/07/26.
//

import SwiftUI

struct AlbumRowView: View {

    let album: Album

    var body: some View {

        HStack(alignment: .top, spacing: 16) {

            Image(systemName: "opticaldisc.fill")
                .font(.system(size: 28))
                .foregroundStyle(.orange)

            VStack(alignment: .leading, spacing: 8) {

                Text(album.title.capitalized)
                    .font(.headline)

                Text("Album #\(album.id)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Text("Created by User \(album.userId)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundStyle(.gray)
        }
        .padding()
        .background(Color(.systemBackground))
        .clipShape(
            RoundedRectangle(cornerRadius: 16)
        )
        .overlay {
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color(.systemGray5))
        }
    }
}
