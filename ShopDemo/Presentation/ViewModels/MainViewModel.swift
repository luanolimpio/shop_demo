//
//  HomeViewModel.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 31/08/25.
//

import Foundation
import RealmSwift

enum ResourceState<T> {
    case initial
    case loading
    case success(T)
    case failure(String)
}

@Observable
final class MainViewModel {
    private let getCategoriesUseCase: GetCategoriesUseCase
    private let getProductsUseCase: GetProductsUseCase
    private let getProductsByCategoryUseCase: GetProductsByCategoryUseCase
    private let isLoggedInUseCase: IsLoggedInUseCase
    private let getCartUseCase: GetCartUseCase
    private let addNewCartUseCase: AddNewCartUseCase
    private let updateCartUseCase: UpdateCartUseCase
    private let clearCartUseCase: ClearCartUseCase
    private let clearAuthTokenUseCase: ClearAuthTokenUseCase
    
    init(
        getCategoriesUseCase: GetCategoriesUseCase,
        getProductsUseCase: GetProductsUseCase,
        getProductsByCategoryUseCase: GetProductsByCategoryUseCase,
        isLoggedInUseCase: IsLoggedInUseCase,
        getCartUseCase: GetCartUseCase,
        addNewCartUseCase: AddNewCartUseCase,
        updateCartUseCase: UpdateCartUseCase,
        clearCartUseCase: ClearCartUseCase,
        clearAuthTokenUseCase: ClearAuthTokenUseCase
    ) {
        self.getCategoriesUseCase = getCategoriesUseCase
        self.getProductsUseCase = getProductsUseCase
        self.getProductsByCategoryUseCase = getProductsByCategoryUseCase
        self.isLoggedInUseCase = isLoggedInUseCase
        self.getCartUseCase = getCartUseCase
        self.addNewCartUseCase = addNewCartUseCase
        self.updateCartUseCase = updateCartUseCase
        self.clearCartUseCase = clearCartUseCase
        self.clearAuthTokenUseCase = clearAuthTokenUseCase
    }
    
    var categoriesState: ResourceState<[String]> = .initial
    var productsState: ResourceState<[Product]> = .initial
    var selectedCategory = "All"
    var filteredProducts: [Product] = []
    var selectedProduct: Product? = nil
    var cart: Cart? = nil
    var showAlert = false
    var alertMessage = ""
    var isLoggedIn = false
    
    private var isInitialized = false
    
    var mostRatedProduct: Product? {
        if case .success(let products) = productsState {
            if let mostRatedProduct = products.filter({ $0.category == "women's clothing" }).max(by: { $0.rate < $1.rate }) {
                return mostRatedProduct
            }
            return nil
        }
        return nil
    }
    
    var errorMessage: String? {
        if case .failure(let error) = categoriesState,
           case .failure(_) = productsState {
            return error
        }
        return nil
    }
    
    @MainActor
    func initialize() {
         isLoggedIn = isLoggedInUseCase()
         getCart()
         guard !isInitialized else { return }
         isInitialized = true
         getCategories()
         getProducts()
     }
    
    @MainActor
    func getCategories() {
        categoriesState = .loading
        Task {
            let result = await getCategoriesUseCase()
            result.handle { data in
                categoriesState = .success(data)
            } failure: { error in
                categoriesState = .failure(error.errorDescription)
            }
        }
    }
    
    @MainActor
    func getProducts() {
        productsState = .loading
        Task {
            let result = await getProductsUseCase()
            result.handle { data in
                productsState = .success(data)
                filterProductsByCategory()
            } failure: { error in
                productsState = .failure(error.errorDescription)
            }
        }
    }
    
    @MainActor
    func getCart() {
        cart = getCartUseCase()
    }
    
    @MainActor
    func addToCart(_ product: Product) {
        let result: Result<Void, Error>
        let cartProduct = CartProduct(productId: product.id, quantity: 1)
        
        if let existingCart = cart {
            var products = existingCart.products
            
            products.append(cartProduct)
            
            let updatedCart = Cart(
                id: existingCart.id,
                date: existingCart.date,
                products: products
            )
            
            result = updateCartUseCase(updatedCart)
        } else {
            let newCart = Cart(
                id: ObjectId().stringValue,
                date: Date(),
                products: [cartProduct]
            )
            
            result = addNewCartUseCase(newCart)
        }
        
        result.handle { _ in
            getCart()
        } failure: { error in
            alertMessage = error.localizedDescription
            showAlert = true
        }
    }
    
    func filterProductsByCategory() {
        if case .success(let products) = productsState {
            filteredProducts = selectedCategory == "All" ? products : products.filter({ $0.category == selectedCategory })
        }
    }
    
    @MainActor
    func logout() {
        clearAuthTokenUseCase()
        let _ = clearCartUseCase()
        getCart()
        isLoggedIn = false
    }
}
