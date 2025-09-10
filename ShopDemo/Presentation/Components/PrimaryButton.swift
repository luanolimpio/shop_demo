//
//  PrimaryButton.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 27/08/25.
//

import SwiftUI

struct PrimaryButton: View {
    let text: String
    let maxWidth: CGFloat?
    let onTap: () -> Void
    
    init(
        text: String,
        maxWidth: CGFloat? = nil,
        onTap: @escaping () -> Void
    ) {
        self.text = text
        self.maxWidth = maxWidth
        self.onTap = onTap
    }
    var body: some View {
        Button(action: onTap) {
            Text(text)
                .font(.headline)
                .frame(maxWidth: maxWidth)
                .padding(12)
                .background(.blue)
                .foregroundStyle(.white)
                .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }
}

#Preview {
    PrimaryButton(
        text: "Sign in",
        maxWidth: .infinity,
        onTap: {}
    )
    .padding()
}
