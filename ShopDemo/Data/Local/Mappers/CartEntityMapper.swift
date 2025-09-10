//
//  CartEntityMapper.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 08/09/25.
//

import Foundation
import RealmSwift

extension CartEntity {
    func toModel() -> Cart {
        return Cart(
                id: _id.stringValue,
                date: date,
                products: products.map { $0.toModel() }
            )
    }
}

extension CartProductEntity {
    func toModel() -> CartProduct {
        return CartProduct(productId: productId, quantity: quantity)
    }
}

extension Cart {
    func toEntity() -> CartEntity {
        let entity = CartEntity()
        
        if let objectId = try? ObjectId(string: id) {
            entity._id = objectId
        }
        
        entity.date = date
    
        let productEntities = products.map { $0.toEntity() }
        entity.products.append(objectsIn: productEntities)

        return entity
    }
}

extension CartProduct {
    func toEntity() -> CartProductEntity {
        let entity = CartProductEntity()
        entity.productId = productId
        entity.quantity = quantity
        return entity
    }
}
