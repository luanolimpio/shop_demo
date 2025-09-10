//
//  IsLoggedInUseCase.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 06/09/25.
//

import Foundation

final class IsLoggedInUseCase {
    private let repository: AuthRepositoryProtocol
    
    init(repository: AuthRepositoryProtocol) {
        self.repository = repository
    }
    
    func callAsFunction() -> Bool {
        return repository.getToken() != nil
    }
}
