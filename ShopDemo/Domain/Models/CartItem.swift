//
//  CartItem.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 07/09/25.
//

import Foundation

struct CartItem: Identifiable {
    let product: Product
    let quantity: Int
    
    var id: Int { product.id }
    var totalPrice: Double { product.price * Double(quantity) }
}
