//
//  LocalRepository.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 08/09/25.
//

import Foundation

final class LocalRepository: LocalRepositoryProtocol {
    private let datasource: LocalDatasourceProtocol
    
    init(datasource: LocalDatasourceProtocol) {
        self.datasource = datasource
    }
    
    func getCart() -> Cart? {
        return datasource.getCart()?.toModel()
    }
    
    func addNewCart(_ cart: Cart) -> Result<Void, Error> {
        do {
            try datasource.addNewCart(cart.toEntity())
            return .success(())
        } catch {
            return .failure(error)
        }
    }
    
    func updateCart(_ cart: Cart) -> Result<Void, Error> {
        do {
            try datasource.updateCart(cart.toEntity())
            return .success(())
        } catch {
            return .failure(error)
        }
    }
    
    func clearCart() -> Result<Void, Error> {
        do {
            try datasource.clearCart()
            return .success(())
        } catch {
            return .failure(error)
        }
    }
}
