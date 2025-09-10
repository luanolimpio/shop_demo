//
//  NetworkServiceProtocol.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 20/08/25.
//

import Foundation

protocol NetworkServiceProtocol {
    func request<T: Decodable>(
        endpoint: String,
        method: String,
        queryItems: [URLQueryItem]?,
        body: (any Encodable)?
    ) async throws -> T
}
