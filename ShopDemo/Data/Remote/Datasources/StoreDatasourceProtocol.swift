//
//  StoreDatasourceProtocol.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 20/08/25.
//

import Foundation

protocol StoreDatasourceProtocol {
    func getCategories() async throws -> [String]
    func getProducts() async throws -> [ProductDTO]
    func getProductsByCategory(_ category: String) async throws -> [ProductDTO]
    func getProductById(_ id: Int) async throws -> ProductDTO
}
