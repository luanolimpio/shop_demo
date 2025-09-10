//
//  ErrorStateView.swift
//  OtakuMix
//
//  Created by Luan Olimpio on 31/08/25.
//

import SwiftUI

struct ErrorStateView: View {
    let message: String
    let onRetry: () -> Void
    
    var body: some View {
        ContentUnavailableView {
                  Label(message, systemImage: "exclamationmark.circle")
              } description: {

              } actions: {
                  PrimaryButton(
                    text: "Retry",
                    maxWidth: .infinity,
                    onTap: onRetry
                  )
                  .padding(.top, 16)
              }
    }
}

#Preview {
    ErrorStateView(
        message: NetworkError.unknown.errorDescription,
        onRetry: {}
    )
}
