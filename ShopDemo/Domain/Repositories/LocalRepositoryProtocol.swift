//
//  LocalRepositoryProtocol.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 08/09/25.
//

import Foundation

protocol LocalRepositoryProtocol {
    func getCart() -> Cart?
    func addNewCart(_ cart: Cart) -> Result<Void, Error>
    func updateCart(_ cart: Cart) -> Result<Void, Error>
    func clearCart() -> Result<Void, Error>
}
