//
//  CartProductCardView.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 07/09/25.
//

import SwiftUI

struct CartItemCardView: View {
    let item: CartItem
    let onIncrease: () -> Void
    let onDecrease: () -> Void
    
    var body: some View {
        HStack(alignment: .top) {
            AsyncImage(url: item.product.imageURL) { phase in
                switch phase {
                case .empty:
                    ShimmerView(height: 120)
                case .success(let image):
                    ZStack {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color(UIColor.systemGroupedBackground))
                            .frame(height: 120)
                            .frame(maxWidth: .infinity)
                        image
                            .resizable()
                            .frame(height: 100)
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
                        .frame(height: 120)
                        .frame(maxWidth: .infinity)
                }
            }
            VStack(alignment: .leading) {
                Text(item.product.title)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .lineLimit(1)
                Text(item.product.description)
                    .font(.footnote)
                    .fontWeight(.light)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
                Spacer()
                HStack {
                    Text(item.product.price.toCurrency)
                        .font(.headline)
                        .fontWeight(.semibold)
                    
                    Spacer()
                    
                    HStack(spacing: 8) {
                        Button(action: onDecrease) {
                            Image(systemName: "minus")
                                .font(.callout)
                                .foregroundColor(.gray)
                                .frame(width: 32, height: 32)
                                .background {
                                    RoundedRectangle(cornerRadius: 6)
                                        .stroke(.gray, lineWidth: 1)
                                }
                        }
                        .buttonStyle(.plain)
                        
                        Text(String(item.quantity))
                            .font(.subheadline)
                            .fontWeight(.bold)
                            .frame(minWidth: 18)
                        
                        Button(action: onIncrease) {
                            Image(systemName: "plus")
                                .font(.callout)
                                .foregroundColor(.blue)
                                .frame(width: 32, height: 32)
                                .background {
                                    RoundedRectangle(cornerRadius: 6)
                                        .stroke(.blue, lineWidth: 1)
                                }
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.trailing, 4)
            }
            .padding(.vertical, 12)
        }
        .frame(height: 120)
    }
}

#Preview {
    let item = CartItem(
        product: Product(
        id: 2,
        title: "Mens Casual Premium Slim Fit T-Shirts",
        price: 22.3,
        description: "Slim-fitting style, contrast raglan long sleeve, three-button henley placket, light weight & soft fabric for breathable and comfortable wearing. And Solid stitched shirts with round neck made for durability and a great fit for casual fashion wear and diehard baseball fans. The Henley style round neckline includes a three-button placket.",
        category: "men's clothing",
        imageURL: URL(string: "https://fakestoreapi.com/img/71-3HjGNDUL._AC_SY879._SX._UX._SY._UY_t.png"),
        rate: 4.1,
        count: 259
        ),
        quantity: 1
    )
    CartItemCardView(item: item, onIncrease: {} , onDecrease: {})
        .padding(16)
}
