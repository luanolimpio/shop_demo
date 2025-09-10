//
//  ProductMapperExtension.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 20/08/25.
//

import Foundation

extension ProductDTO {
    func toModel() -> Product {
        return Product(
            id: id,
            title: title,
            price: price,
            description: description,
            category: category,
            imageURL: URL(string: image),
            rate: rating.rate,
            count: rating.count
        )
    }
}
