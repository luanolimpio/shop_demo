//
//  AuthDatasourceProtocol.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 21/08/25.
//

import Foundation

protocol AuthDatasourceProtocol {
    func signIn(username: String, password: String) async throws -> SignInResponseDTO
}
