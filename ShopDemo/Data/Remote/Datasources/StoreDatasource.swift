//
//  StoreDatasource.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 20/08/25.
//

import Foundation

final class StoreDatasource: StoreDatasourceProtocol {
    private let service: NetworkServiceProtocol
    
    init(service: NetworkServiceProtocol) {
        self.service = service
    }
    
    func getCategories() async throws -> [String] {
        return try await service.request(
            endpoint: AppConstants.categoriesEndpoint,
            method: "GET",
            queryItems: nil,
            body: nil
        )
    }
    
    func getProducts() async throws -> [ProductDTO] {
        return try await service.request(
            endpoint: AppConstants.productsEndpoint,
            method: "GET",
            queryItems: nil,
            body: nil
        )
    }
    
    func getProductsByCategory(_ category: String) async throws -> [ProductDTO] {
        return try await service.request(
            endpoint: "\(AppConstants.productsByCategoryEndpoint)/\(category)",
            method: "GET",
            queryItems: nil,
            body: nil
        )
    }
    
    func getProductById(_ id: Int) async throws -> ProductDTO {
        return try await service.request(
            endpoint: "\(AppConstants.productsEndpoint)/\(id)",
            method: "GET",
            queryItems: nil,
            body: nil
        )
    }
}
