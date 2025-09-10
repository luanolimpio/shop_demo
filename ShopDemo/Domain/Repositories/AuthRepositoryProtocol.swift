//
//  AuthRepositoryProtocol.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 21/08/25.
//

import Foundation

protocol AuthRepositoryProtocol {
    func signIn(username: String, password: String) async -> Result<String, NetworkError>
    func saveToken(_ token: String)
    func getToken() -> String?
    func clearToken()
}
