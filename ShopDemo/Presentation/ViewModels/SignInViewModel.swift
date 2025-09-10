//
//  SignInViewModel.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 22/08/25.
//

import Foundation

@Observable
final class SignInViewModel {
    private let signInUseCase: SignInUseCase
    private let saveAuthTokenUseCase: SaveAuthTokenUseCase
    
    init(signInUseCase: SignInUseCase, saveAuthTokenUseCase: SaveAuthTokenUseCase) {
        self.signInUseCase = signInUseCase
        self.saveAuthTokenUseCase = saveAuthTokenUseCase
    }
    
    var username = ""
    var password = ""
    var showAlert = false
    var alertMessage = ""
    var isLoading = false
    var isSignedIn = false
    
    private func validateFields() -> Bool {
        guard !username.trimmingCharacters(in: .whitespaces).isEmpty else {
            alertMessage = "Username is required"
            showAlert = true
            return false
        }
        
        guard !password.trimmingCharacters(in: .whitespaces).isEmpty else {
            alertMessage = "Password is required"
            showAlert = true
            return false
        }
        
        return true
    }
    
    @MainActor
    func signIn() {
        guard validateFields() else { return }
        isLoading = true
        Task {
            let result = await signInUseCase(username: username, password: password)
            result.handle { token in
                isLoading = false
                saveAuthTokenUseCase(token)
                isSignedIn = true
            } failure: { error in
                alertMessage = error.errorDescription
                showAlert = true
                isLoading = false
            }
        }
    }
}
