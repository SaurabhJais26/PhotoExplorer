//
//  ViewState.swift
//  PhotoExplorer
//
//  Created by Saurabh Jaiswal on 15/07/26.
//

import Foundation


enum ViewState {

    /// First launch
    case initialLoading

    /// Data successfully loaded
    case loaded

    /// Something went wrong
    case failed(String)
}
