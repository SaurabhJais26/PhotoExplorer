//
//  ErrorView.swift
//  PhotoExplorer
//
//  Created by Saurabh Jaiswal on 15/07/26.
//

import SwiftUI

struct ErrorView: View {

    let message: String

    let retryAction: () -> Void

    var body: some View {

        VStack(spacing: 20) {

            Image(systemName: "wifi.exclamationmark")
                .font(.system(size: 60))

            Text(message)
                .multilineTextAlignment(.center)

            Button("Retry") {
                retryAction()
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}
