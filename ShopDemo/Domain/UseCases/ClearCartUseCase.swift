//
//  ClearCartUseCase.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 08/09/25.
//

import Foundation

final class ClearCartUseCase {
    private let repository: LocalRepositoryProtocol
    
    init(repository: LocalRepositoryProtocol) {
        self.repository = repository
    }
    
    func callAsFunction() -> Result<Void, Error> {
        return repository.clearCart()
    }
}
