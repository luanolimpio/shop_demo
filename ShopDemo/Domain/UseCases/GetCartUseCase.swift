//
//  GetCartUseCase.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 08/09/25.
//

import Foundation

final class GetCartUseCase {
    private let repository: LocalRepositoryProtocol
    
    init(repository: LocalRepositoryProtocol) {
        self.repository = repository
    }
    
    func callAsFunction() -> Cart? {
        return repository.getCart()
    }
}
