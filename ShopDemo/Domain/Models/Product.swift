//
//  Product.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 20/08/25.
//

import Foundation

struct Product: Identifiable {
    let id: Int
    let title: String
    let price: Double
    let description: String
    let category: String
    let imageURL: URL?
    let rate: Double
    let count: Int
}
