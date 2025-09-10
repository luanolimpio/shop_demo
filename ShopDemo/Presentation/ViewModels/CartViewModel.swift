//
//  CartViewModel.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 06/09/25.
//

import Foundation

@Observable
final class CartViewModel {
    private let getProductByIdUseCase: GetProductByIdUseCase
    private let updateCartUseCase: UpdateCartUseCase
    private let clearCartUseCase: ClearCartUseCase
    
    init(
        getProductByIdUseCase: GetProductByIdUseCase,
        updateCartUseCase: UpdateCartUseCase,
        clearCartUseCase: ClearCartUseCase
    ) {
        self.getProductByIdUseCase = getProductByIdUseCase
        self.updateCartUseCase = updateCartUseCase
        self.clearCartUseCase = clearCartUseCase
    }
    
    var items: [CartItem] = []
    var isLoading = false
    var showAlert = false
    var alertMessage = ""
    
    var totalValue: Double {
        items.reduce(0) { $0 + $1.totalPrice }
    }
    
    @MainActor
    func getProducts(for cart: Cart) {
        isLoading = true
        Task {
            var fetched: [CartItem] = []
            var capturedError: NetworkError?
            
            await withTaskGroup(of: Result<(Product, Int), NetworkError>.self) { group in
                for item in cart.products {
                    group.addTask {
                        let result = await self.getProductByIdUseCase(item.productId)
                        return result.map { ($0, item.quantity) }
                    }
                }
                
                for await result in group {
                    result.handle { (product, quantity) in
                        fetched.append(CartItem(product: product, quantity: quantity))
                    } failure: { error in
                        if capturedError == nil {
                            capturedError = error
                        }
                    }
                }
            }
            
            items = fetched
            isLoading = false
            
            if let error = capturedError {
                alertMessage = error.errorDescription
                showAlert = true
            }
        }
    }
    
    @MainActor
    private func updateCart(
        cart: Cart,
        item: CartItem,
        newQuantity: Int,
        onSuccess: @escaping () -> Void
    ) {
        var products = cart.products
        
        if newQuantity == 0 {
            products.removeAll { $0.productId == item.id }
        } else {
            if let index = products.firstIndex(where: { $0.productId == item.id }) {
                products[index] = CartProduct(
                    productId: products[index].productId,
                    quantity: newQuantity
                )
            }
        }
        
        let updatedCart = Cart(
            id: cart.id,
            date: cart.date,
            products: products
        )
        
        if products.isEmpty {
            clearCart(cart)
            
            return
        }
        
        let result = updateCartUseCase(updatedCart)
        
        result.handle { _ in
            onSuccess()
        } failure: { error in
            alertMessage = error.localizedDescription
            showAlert = true
        }
    }
    
    @MainActor
    func increaseQuantity(cart: Cart, item: CartItem) {
        let newQuantity = item.quantity + 1
        
        updateCart(cart: cart, item: item, newQuantity: newQuantity) {
            self.updateItemInList(item: item, newQuantity: newQuantity)
        }
    }
    
    @MainActor
    func decreaseQuantity(cart: Cart, item: CartItem) {
        guard item.quantity > 1 else { return }
        
        let newQuantity = item.quantity - 1
        
        updateCart(cart: cart, item: item, newQuantity: newQuantity) {
            self.updateItemInList(item: item, newQuantity: newQuantity)
        }
    }
    
    @MainActor
    func removeItem(cart: Cart, item: CartItem) {
        updateCart(cart: cart, item: item, newQuantity: 0) {
            self.items.removeAll { $0.id == item.id }
        }
    }
    
    @MainActor
    func clearCart(_ cart: Cart) {
        let result = clearCartUseCase()
        
        result.handle { _ in
            items.removeAll()
        } failure: { error in
            alertMessage = error.localizedDescription
            showAlert = true
        }
    }
    
    private func updateItemInList(item: CartItem, newQuantity: Int) {
        if let index = items.firstIndex(where: { $0.id == item.id }) {
            items[index] = CartItem(product: item.product, quantity: newQuantity)
        }
    }
}
