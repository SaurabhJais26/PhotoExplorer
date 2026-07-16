//
//  Photos.swift
//  PhotoExplorer
//
//  Created by Saurabh Jaiswal on 16/07/26.
//

import Foundation

struct Photo: Decodable, Identifiable {
    let albumId: Int
    let id: Int
    let title: String
    let url: String
    let thumbnailUrl: String
}
