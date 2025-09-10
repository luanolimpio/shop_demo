//
//  CartEntity.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 08/09/25.
//

import Foundation
import RealmSwift

class CartEntity: Object {
    @Persisted(primaryKey: true) var _id: ObjectId
    @Persisted var date: Date?
    @Persisted var products = List<CartProductEntity>()
}

class CartProductEntity: Object {
    @Persisted var productId: Int
    @Persisted var quantity: Int
}
