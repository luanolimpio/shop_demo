//
//  ProductCardView.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 31/08/25.
//

import SwiftUI

struct ProductCardView: View {
    let product: Product
    let onTap: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            AsyncImage(url: product.imageURL) { phase in
                switch phase {
                case .empty:
                    ShimmerView(height: 180)
                case .success(let image):
                    ZStack {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color(UIColor.systemGroupedBackground))
                            .frame(height: 180)
                            .frame(maxWidth: .infinity)
                        image
                            .resizable()
                            .frame(height: 140)
                            .scaledToFit()
                            .padding()
                    }
                default:
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color(UIColor.systemGroupedBackground))
                        .overlay {
                            Image(systemName: "photo.fill")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 80, height: 80)
                                .foregroundColor(.gray.opacity(0.8))
                                .clipShape(RoundedRectangle(cornerRadius: 8))
                        }
                        .frame(height: 180)
                        .frame(maxWidth: .infinity)
                }
            }
            HStack {
                Text(product.title)
                    .font(.footnote)
                    .fontWeight(.semibold)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
                Spacer()
                HStack(spacing: 4) {
                    Image(systemName: "star.fill")
                        .font(.footnote)
                        .foregroundStyle(.orange)
                    Text(String(product.rate))
                        .font(.footnote)
                }
            }
            .padding(.top, 6)
            Text(product.price.toCurrency)
                .font(.callout)
                .fontWeight(.semibold)
        }
        .onTapGesture(perform: onTap)
    }
}

#Preview {
    let product = Product(
        id: 2,
        title: "Mens Casual Premium Slim Fit T-Shirts",
        price: 22.3,
        description: "Slim-fitting style, contrast raglan long sleeve, three-button henley placket, light weight & soft fabric for breathable and comfortable wearing. And Solid stitched shirts with round neck made for durability and a great fit for casual fashion wear and diehard baseball fans. The Henley style round neckline includes a three-button placket.",
        category: "men's clothing",
        imageURL: URL(string: "https://fakestoreapi.com/img/71-3HjGNDUL._AC_SY879._SX._UX._SY._UY_t.png"),
        rate: 4.1,
        count: 259
    )
    ProductCardView(product: product, onTap: {})
        .padding(16)
}
