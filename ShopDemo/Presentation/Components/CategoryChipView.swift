//
//  CategoryChipView.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 31/08/25.
//

import SwiftUI

struct CategoryChipView: View {
    let name: String
    let isSelected: Bool
    let onTap: () -> Void
    
    var body: some View {
        Text(name)
            .font(.system(size: 16, weight: .semibold))
            .foregroundStyle(isSelected ? .white : .primary.opacity(0.8))
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background {
                if isSelected {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(.blue)
                } else {
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(.gray, lineWidth: 1.5)
                }
            }
            .onTapGesture {
                withAnimation {
                    onTap()
                }
            }
            .frame(minHeight: 36)
    }
}

#Preview {
    HStack {
        CategoryChipView(name: "All", isSelected: true, onTap: {})
        CategoryChipView(name: "Electronics", isSelected: false, onTap: {})
    }
}
