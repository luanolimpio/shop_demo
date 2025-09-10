//
//  StoreRepository.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 20/08/25.
//

import Foundation

final class StoreRepository: BaseRepository, StoreRepositoryProtocol {
    private let datasource: StoreDatasourceProtocol
    
    init(datasource: StoreDatasourceProtocol) {
        self.datasource = datasource
    }
    
    func getCategories() async -> Result<[String], NetworkError> {
        return await handleApiCall {
            let result = try await datasource.getCategories()
            return result
        }
    }
    
    func getProducts() async -> Result<[Product], NetworkError> {
        return await handleApiCall {
            let result = try await datasource.getProducts()
            return result.map({ $0.toModel() })
        }
    }
    
    func getProductsByCategory(_ category: String) async -> Result<[Product], NetworkError> {
        return await handleApiCall {
            let result = try await datasource.getProductsByCategory(category)
            return result.map({ $0.toModel() })
        }
    }
    
    func getProductById(_ id: Int) async -> Result<Product, NetworkError> {
        return await handleApiCall {
            let result = try await datasource.getProductById(id)
            return result.toModel()
        }
    }
}
