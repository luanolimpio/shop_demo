//
//  GetProductByIdUseCase.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 06/09/25.
//

import Foundation

final class GetProductByIdUseCase {
    private let repository: StoreRepositoryProtocol
    
    init(repository: StoreRepositoryProtocol) {
        self.repository = repository
    }
    
    func callAsFunction(_ id: Int) async -> Result<Product, NetworkError> {
        return await repository.getProductById(id)
    }
}
