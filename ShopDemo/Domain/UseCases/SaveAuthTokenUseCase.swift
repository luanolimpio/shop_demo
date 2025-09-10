//
//  SaveAuthTokenUseCase.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 06/09/25.
//

import Foundation

final class SaveAuthTokenUseCase {
    private let repository: AuthRepositoryProtocol
    
    init(repository: AuthRepositoryProtocol) {
        self.repository = repository
    }
    
    func callAsFunction(_ token: String) {
        repository.saveToken(token)
    }
}
