//
//  StoreRepositoryProtocol.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 20/08/25.
//

import Foundation

protocol StoreRepositoryProtocol {
    func getCategories() async -> Result<[String], NetworkError>
    func getProducts() async -> Result<[Product], NetworkError>
    func getProductsByCategory(_ category: String) async -> Result<[Product], NetworkError>
    func getProductById(_ id: Int) async -> Result<Product, NetworkError>
}
