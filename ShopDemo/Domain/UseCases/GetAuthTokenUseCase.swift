//
//  GetAuthTokenUseCase.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 06/09/25.
//

import Foundation

final class GetAuthTokenUseCase {
    private let repository: AuthRepositoryProtocol
    
    init(repository: AuthRepositoryProtocol) {
        self.repository = repository
    }
    
    func callAsFunction() -> String? {
        return repository.getToken()
    }
}
