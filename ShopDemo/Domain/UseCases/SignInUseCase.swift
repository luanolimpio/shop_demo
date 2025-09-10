//
//  SignInUseCase.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 21/08/25.
//

import Foundation

final class SignInUseCase {
    private let repository: AuthRepositoryProtocol
    
    init(repository: AuthRepositoryProtocol) {
        self.repository = repository
    }
    
    func callAsFunction(username: String, password: String) async -> Result<String, NetworkError> {
        return await repository.signIn(username: username, password: password)
    }
}
