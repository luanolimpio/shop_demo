//
//  UpdateCartUseCase.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 22/08/25.
//

import Foundation

final class UpdateCartUseCase {
    private let repository: LocalRepositoryProtocol
    
    init(repository: LocalRepositoryProtocol) {
        self.repository = repository
    }
    
    func callAsFunction(_ cart: Cart) -> Result<Void, Error> {
        return repository.updateCart(cart)
    }
}
