//
//  GetProductsByCategoryUseCase.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 22/08/25.
//

import Foundation

final class GetProductsByCategoryUseCase {
    private let repository: StoreRepositoryProtocol
    
    init(repository: StoreRepositoryProtocol) {
        self.repository = repository
    }
    
    func callAsFunction(_ category: String) async -> Result<[Product], NetworkError> {
        return await repository.getProductsByCategory(category)
    }
}
