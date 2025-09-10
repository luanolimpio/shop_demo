//
//  ProductHeaderView.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 31/08/25.
//

import SwiftUI

struct ProductBannerView: View {
    let product: Product
    let onAddToCart: () -> Void
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 12)
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [Color.blue.opacity(0.6), Color.blue.opacity(0.8)]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .shadow(radius: 4)
            
            HStack(spacing: 12) {
                VStack(alignment: .leading, spacing: 12) {
                    Text("Top Rated")
                        .font(.system(size: 24, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                    
                    Text(product.title)
                        .font(.system(size: 14, weight: .medium, design: .rounded))
                        .foregroundColor(.white.opacity(0.9))
                        .lineLimit(2)
                        .multilineTextAlignment(.leading)
                        .fixedSize(horizontal: false, vertical: true)
                        .frame(maxWidth: 180, alignment: .leading)
                    
                    Spacer()
                    
                    Button(action: onAddToCart) {
                        Text("Add to Cart")
                            .font(.system(.callout, design: .rounded))
                            .fontWeight(.semibold)
                            .foregroundColor(.blue)
                            .padding(.horizontal, 18)
                            .padding(.vertical, 10)
                            .background(.white)
                            .cornerRadius(12)
                            .shadow(radius: 2)
                    }
                }
                .padding(.leading, 16)
                .padding(.vertical, 20)
                
                Spacer()
                
                AsyncImage(url: product.imageURL) { phase in
                    if case .success(let image) = phase {
                        image
                            .resizable()
                            .scaledToFit()
                            .frame(height: 140)
                            .shadow(radius: 6)
                    } else {
                        ProgressView()
                            .tint(.white)
                            .scaleEffect(1.2)
                            .padding()
                    }
                }
                .padding(.trailing, 12)
            }
        }
        .frame(height: 160)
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
    ProductBannerView(product: product, onAddToCart: {})
        .padding(16)
}
