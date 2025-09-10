//
//  CategoriesShimmerView.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 31/08/25.
//

import SwiftUI

struct CategoriesShimmerView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            ShimmerView(width: 160, height: 30, cornerRadius: 6)
                .padding(.horizontal, 16)
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(0..<5) { index in
                        ShimmerView(width: 120, height: 40)
                            .padding(.leading, index == 0 ? 16 : 0)
                            .padding(.trailing, index == 4 ? 16 : 0)
                    }
                }
            }
        }
    }
}

#Preview {
    CategoriesShimmerView()
}
