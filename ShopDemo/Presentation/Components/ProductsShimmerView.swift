//
//  ProductsShimmerView.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 31/08/25.
//

import SwiftUI

struct ProductsShimmerView: View {
    let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
      ]
    
    var body: some View {
        ScrollView(showsIndicators: false) {
            LazyVGrid(columns: columns) {
                ForEach(0..<6) { _ in
                    ShimmerView(height: 220)
                }
            }
        }
    }
}

#Preview {
    ProductsShimmerView()
        .padding(16)
}
