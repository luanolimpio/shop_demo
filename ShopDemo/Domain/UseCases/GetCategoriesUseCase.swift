//
//  GetCategoriesUseCase.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 22/08/25.
//

import Foundation

final class GetCategoriesUseCase {
    private let repository: StoreRepositoryProtocol
    
    init(repository: StoreRepositoryProtocol) {
        self.repository = repository
    }
    
    func callAsFunction() async -> Result<[String], NetworkError> {
        return await repository.getCategories()
    }
}
