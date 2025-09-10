//
//  AppConstants.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 20/08/25.
//

import Foundation

enum AppConstants {
    static let baseURL = "https://fakestoreapi.com"
    static let signInEndpoint = "/auth/login"
    static let categoriesEndpoint = "/products/categories"
    static let productsEndpoint = "/products"
    static let productsByCategoryEndpoint = "/products/category"
    static let tokenKey = "authToken"
}
