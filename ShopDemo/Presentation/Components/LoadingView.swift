//
//  LoadingView.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 06/09/25.
//

import SwiftUI

struct LoadingView: View {
    var body: some View {
        ZStack {
            Color.black.opacity(0.4)
                .ignoresSafeArea()
            ProgressView()
                .tint(.white)
                .scaleEffect(2.0)
        }
    }
}

#Preview {
    LoadingView()
}
