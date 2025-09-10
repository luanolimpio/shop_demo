//
//  AuthDatasource.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 21/08/25.
//

import Foundation

final class AuthDatasource: AuthDatasourceProtocol {
    private let service: NetworkServiceProtocol
    
    init(service: NetworkServiceProtocol) {
        self.service = service
    }
    
    func signIn(username: String, password: String) async throws -> SignInResponseDTO {
        let body = SignInRequestDTO(username: username, password: password)
        return try await service.request(
            endpoint: AppConstants.signInEndpoint,
            method: "POST",
            queryItems: nil,
            body: body
        )
    }
}
