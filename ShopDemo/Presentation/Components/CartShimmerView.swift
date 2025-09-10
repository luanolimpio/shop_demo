//
//  CartShimmerView.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 07/09/25.
//

import SwiftUI

struct CartShimmerView: View {
    var body: some View {
        VStack {
            ForEach(0..<3) { index in
                ShimmerView(height: 120)
                    .padding(.bottom, 16)
            }
            Spacer()
            ShimmerView(height: 40)
                .padding(.bottom, 12)
            Divider()
            ShimmerView(height: 60)
                .padding(.top, 12)
        }
    }
}

#Preview {
    CartShimmerView()
        .padding(16)
}
