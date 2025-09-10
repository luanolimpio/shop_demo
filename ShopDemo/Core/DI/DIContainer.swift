//
//  DIContainer.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 22/08/25.
//

import Foundation
import Swinject
import RealmSwift

final class DIContainer {
    static let shared = DIContainer()
    let container: Container
    
    private init() {
        container = Container()
        
        container.register(NavigationRouter.self) { _ in
            NavigationRouter()
        }.inObjectScope(.container)
        
        container.register(NetworkServiceProtocol.self) { _ in
            NetworkService()
        }.inObjectScope(.container)
        
        container.register(Realm.self) { _ in
             let config = Realm.Configuration(schemaVersion: 1)
             Realm.Configuration.defaultConfiguration = config
             return try! Realm()
         }
        
        container.register(AuthDatasourceProtocol.self) { r in
            AuthDatasource(service: r.resolve(NetworkServiceProtocol.self)!)
        }.inObjectScope(.container)
        
        container.register(StoreDatasourceProtocol.self) { r in
            StoreDatasource(service: r.resolve(NetworkServiceProtocol.self)!)
        }.inObjectScope(.container)
        
        container.register(LocalDatasourceProtocol.self) { r in
            LocalDatasource(realm: r.resolve(Realm.self)!)
        }.inObjectScope(.container)
        
        container.register(AuthRepositoryProtocol.self) { r in
            AuthRepository(datasource: r.resolve(AuthDatasourceProtocol.self)!)
        }.inObjectScope(.container)
        
        container.register(StoreRepositoryProtocol.self) { r in
            StoreRepository(datasource: r.resolve(StoreDatasourceProtocol.self)!)
        }.inObjectScope(.container)
        
        container.register(LocalRepositoryProtocol.self) { r in
            LocalRepository(datasource: r.resolve(LocalDatasourceProtocol.self)!)
        }.inObjectScope(.container)
        
        container.register(SignInUseCase.self) { r in
            SignInUseCase(repository: r.resolve(AuthRepositoryProtocol.self)!)
        }.inObjectScope(.container)
        
        container.register(SaveAuthTokenUseCase.self) { r in
            SaveAuthTokenUseCase(repository: r.resolve(AuthRepositoryProtocol.self)!)
        }.inObjectScope(.container)
        
        container.register(GetAuthTokenUseCase.self) { r in
            GetAuthTokenUseCase(repository: r.resolve(AuthRepositoryProtocol.self)!)
        }.inObjectScope(.container)
        
        container.register(IsLoggedInUseCase.self) { r in
            IsLoggedInUseCase(repository: r.resolve(AuthRepositoryProtocol.self)!)
        }.inObjectScope(.container)
        
        container.register(ClearAuthTokenUseCase.self) { r in
            ClearAuthTokenUseCase(repository: r.resolve(AuthRepositoryProtocol.self)!)
        }.inObjectScope(.container)
        
        container.register(GetCategoriesUseCase.self) { r in
            GetCategoriesUseCase(repository: r.resolve(StoreRepositoryProtocol.self)!)
        }.inObjectScope(.container)
        
        container.register(GetProductsUseCase.self) { r in
            GetProductsUseCase(repository: r.resolve(StoreRepositoryProtocol.self)!)
        }.inObjectScope(.container)
        
        container.register(GetProductsByCategoryUseCase.self) { r in
            GetProductsByCategoryUseCase(repository: r.resolve(StoreRepositoryProtocol.self)!)
        }.inObjectScope(.container)
        
        container.register(GetProductByIdUseCase.self) { r in
            GetProductByIdUseCase(repository: r.resolve(StoreRepositoryProtocol.self)!)
        }.inObjectScope(.container)
        
        container.register(GetCartUseCase.self) { r in
            GetCartUseCase(repository: r.resolve(LocalRepositoryProtocol.self)!)
        }.inObjectScope(.container)
        
        container.register(AddNewCartUseCase.self) { r in
            AddNewCartUseCase(repository: r.resolve(LocalRepositoryProtocol.self)!)
        }.inObjectScope(.container)
        
        container.register(UpdateCartUseCase.self) { r in
            UpdateCartUseCase(repository: r.resolve(LocalRepositoryProtocol.self)!)
        }.inObjectScope(.container)
        
        container.register(ClearCartUseCase.self) { r in
            ClearCartUseCase(repository: r.resolve(LocalRepositoryProtocol.self)!)
        }.inObjectScope(.container)
        
        container.register(MainViewModel.self) { r in
            MainViewModel(
                getCategoriesUseCase: r.resolve(GetCategoriesUseCase.self)!,
                getProductsUseCase: r.resolve(GetProductsUseCase.self)!,
                getProductsByCategoryUseCase: r.resolve(GetProductsByCategoryUseCase.self)!,
                isLoggedInUseCase: r.resolve(IsLoggedInUseCase.self)!,
                getCartUseCase: r.resolve(GetCartUseCase.self)!,
                addNewCartUseCase: r.resolve(AddNewCartUseCase.self)!,
                updateCartUseCase: r.resolve(UpdateCartUseCase.self)!,
                clearCartUseCase: r.resolve(ClearCartUseCase.self)!,
                clearAuthTokenUseCase: r.resolve(ClearAuthTokenUseCase.self)!
            )
        }.inObjectScope(.transient)
        
        container.register(SignInViewModel.self) { r in
            SignInViewModel(
                signInUseCase: r.resolve(SignInUseCase.self)!,
                saveAuthTokenUseCase: r.resolve(SaveAuthTokenUseCase.self)!
            )
        }.inObjectScope(.transient)
        
        container.register(CartViewModel.self) { r in
            CartViewModel(
                getProductByIdUseCase: r.resolve(GetProductByIdUseCase.self)!,
                updateCartUseCase: r.resolve(UpdateCartUseCase.self)!,
                clearCartUseCase: r.resolve(ClearCartUseCase.self)!
            )
        }.inObjectScope(.transient)
    }
}
