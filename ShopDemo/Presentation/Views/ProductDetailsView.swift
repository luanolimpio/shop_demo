//
//  ProductDetailsView.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 05/09/25.
//

import SwiftUI

struct ProductDetailsView: View {
    let product: Product
    let onAddToCart: () -> Void
    
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            AsyncImage(url: product.imageURL) { phase in
                switch phase {
                case .empty:
                    ShimmerView(height: 280, cornerRadius: 0)
                case .success(let image):
                    ZStack {
                        Rectangle()
                            .fill(Color(UIColor.systemGroupedBackground))
                            .frame(height: 280)
                            .frame(maxWidth: .infinity)
                        
                        image
                            .resizable()
                            .frame(height: 140)
                            .scaledToFit()
                            .padding(.vertical, 20)
                            .padding(.horizontal, 40)
                            .overlay(alignment: .topLeading) {
                                Image(systemName: "chevron.left")
                                    .fontWeight(.semibold)
                                    .foregroundColor(.gray)
                                    .padding(12)
                                    .background(Circle().fill(.white))
                                    .offset(x: 16, y: -28)
                                    .onTapGesture {
                                        dismiss()
                                    }
                            }
                    }
                default:
                    Rectangle()
                        .fill(Color(UIColor.systemGroupedBackground))
                        .overlay {
                            Image(systemName: "photo.fill")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 80, height: 80)
                                .foregroundColor(.gray.opacity(0.8))
                        }
                        .frame(height: 280)
                        .frame(maxWidth: .infinity)
                }
            }
            
            Group {
                Text(product.title)
                    .font(.title3)
                    .fontWeight(.semibold)
                    .lineLimit(2)
                HStack {
                    HStack(spacing: 4) {
                        Image(systemName: "star.fill")
                            .font(.footnote)
                            .foregroundStyle(.orange)
                        Text(String(product.rate))
                            .font(.callout)
                    }
                    .padding(.vertical, 4)
                    .padding(.horizontal, 8)
                    .background {
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(.gray.opacity(0.4), lineWidth: 1)
                    }
                    Text("\(product.count) reviews")
                        .font(.caption)
                        .foregroundStyle(.gray)
                    
                    Spacer()
                    Text(product.category.firstLetterUppercased())
                        .font(.callout)
                        .padding(.vertical, 4)
                        .padding(.horizontal, 8)
                        .background {
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(.gray.opacity(0.4), lineWidth: 1)
                        }
                }
                Text(product.description)
                    .font(.headline)
                    .fontWeight(.light)
            }
            .padding(.horizontal, 16)
            
            Spacer()
            
            VStack {
                Divider()
                HStack(spacing: 12) {
                    VStack {
                        HStack(spacing: 8) {
                            Text(product.price.toCurrency)
                                .font(.title3)
                                .fontWeight(.semibold)
                            Spacer()
                            PrimaryButton(text: "Add to Cart", maxWidth: .infinity) {
                                dismiss()
                                onAddToCart()
                            }
                        }
                    }
                }
                .padding(.top, 20)
                .padding(.horizontal, 16)
            }
        }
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
    ProductDetailsView(product: product, onAddToCart: {})
}
