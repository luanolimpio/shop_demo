//
//  LocalDatasource.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 08/09/25.
//

import Foundation
import RealmSwift

final class LocalDatasource: LocalDatasourceProtocol {
    private let realm: Realm
    
    init(realm: Realm) {
        self.realm = realm
    }
    
    func getCart() -> CartEntity? {
        return realm.objects(CartEntity.self).first
    }
    
    func addNewCart(_ cart: CartEntity) throws {
        try realm.write {
            realm.add(cart)
        }
    }
    
    func updateCart(_ cart: CartEntity) throws {
        try realm.write {
            realm.add(cart, update: .modified)
        }
    }
    
    func clearCart() throws {
        let items = realm.objects(CartEntity.self)
        try realm.write {
            realm.delete(items)
        }
    }
}
