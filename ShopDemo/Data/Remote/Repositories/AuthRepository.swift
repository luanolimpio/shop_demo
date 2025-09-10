//
//  AuthRepository.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 21/08/25.
//

import Foundation

final class AuthRepository: BaseRepository, AuthRepositoryProtocol {
    private let datasource: AuthDatasourceProtocol
    
    init(datasource: AuthDatasourceProtocol) {
        self.datasource = datasource
    }
    
    func signIn(username: String, password: String) async -> Result<String, NetworkError> {
        return await handleApiCall {
            let result = try await datasource.signIn(
                username: username,
                password: password
            )
            return result.token
        }
    }
    
    func saveToken(_ token: String) {
        UserDefaults.standard.set(token, forKey: AppConstants.tokenKey)
    }
    
    func getToken() -> String? {
        return UserDefaults.standard.string(forKey: AppConstants.tokenKey)
    }
    
    func clearToken() {
        UserDefaults.standard.removeObject(forKey: AppConstants.tokenKey)
    }
}
