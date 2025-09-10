//
//  GetProductsUseCase.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 22/08/25.
//

import Foundation

final class GetProductsUseCase {
    private let repository: StoreRepositoryProtocol
    
    init(repository: StoreRepositoryProtocol) {
        self.repository = repository
    }
    
    func callAsFunction() async -> Result<[Product], NetworkError> {
        return await repository.getProducts()
    }
}
