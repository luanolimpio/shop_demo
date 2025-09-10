//
//  Cart.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 20/08/25.
//

import Foundation

struct Cart: Identifiable {
    let id: String
    let date: Date?
    let products: [CartProduct]
}

struct CartProduct {
    let productId: Int
    let quantity: Int
}
