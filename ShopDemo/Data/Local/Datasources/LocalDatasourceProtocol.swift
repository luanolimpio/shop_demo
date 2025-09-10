//
//  LocalDatasourceProtocol.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 08/09/25.
//

import Foundation

protocol LocalDatasourceProtocol {
    func getCart() -> CartEntity?
    func addNewCart(_ cart: CartEntity) throws
    func updateCart(_ cart: CartEntity) throws
    func clearCart() throws
}
