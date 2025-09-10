//
//  EmptyStateView.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 02/09/25.
//

import SwiftUI

struct EmptyStateView: View {
    let imageSystemName: String
    let title: String
    let description: String
    
    var body: some View {
        ContentUnavailableView(
            title,
            systemImage: imageSystemName,
            description: Text(description)
        )
    }
}

#Preview {
    EmptyStateView(
        imageSystemName: "bag",
        title: "No Products Found",
        description: "We couldn't find any products in this category. Please try a different one."
    )
}
