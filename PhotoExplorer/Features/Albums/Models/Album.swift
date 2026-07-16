//
//  Album.swift
//  PhotoExplorer
//
//  Created by Saurabh Jaiswal on 15/07/26.
//

import Foundation

struct Album: Decodable, Identifiable {

    let userId: Int
    let id: Int
    let title: String
}
