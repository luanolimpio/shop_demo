//
//  HomeView.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 31/08/25.
//

import SwiftUI

struct MainView: View {
    @Bindable var viewModel: MainViewModel
    @Bindable var router: NavigationRouter
    
    let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
      ]
    
    var body: some View {
        NavigationStack(path: $router.path) {
            Group {
                if let error = viewModel.errorMessage {
                    ErrorStateView(message: error) {
                        viewModel.getCategories()
                        viewModel.getProducts()
                        viewModel.getCart()
                    }
                } else {
                    ScrollView(showsIndicators: false) {
                        VStack(spacing: 22) {
                            banner()
                                .padding(.top, 32)
                            categories()
                                .padding(.top, 8)
                            products()
                        }
                        .navigationTitle("ShopDemo")
                        .navigationBarTitleDisplayMode(.inline)
                        .toolbar {
                            if viewModel.isLoggedIn {
                                ToolbarItem(placement: .topBarLeading) {
                                    Menu {
                                        Button("Logout", action: {
                                            viewModel.logout()
                                        })
                                    } label: {
                                        Image(systemName: "line.3.horizontal")
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 22, height: 22)
                                            .foregroundColor(.black)
                                    }
                                }
                            }
                        }
                        .toolbar {
                            ToolbarItem(placement: .topBarTrailing) {
                                Button(action: {
                                    router.navigate(to: AppRoute.cart)
                                }) {
                                    ZStack {
                                        Circle()
                                            .stroke(.gray.opacity(0.3), lineWidth: 1)
                                            .frame(width: 40, height: 40)
                                       
                                        Image(systemName: "cart")
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 22, height: 22)
                                            .foregroundColor(.black)
                                            .overlay(alignment: .topTrailing) {
                                                if let cart = viewModel.cart {
                                                    Text("\(cart.products.count)")
                                                        .font(.footnote)
                                                        .fontWeight(.bold)
                                                        .foregroundColor(.white)
                                                        .padding(6)
                                                        .background(Circle().fill(.blue))
                                                        .offset(x: 14, y: -14)
                                                }
                                            }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            .navigationDestination(for: AppRoute.self) { route in
                switch route {
                case .cart:
                    CartView(
                        cart: viewModel.cart,
                        viewModel: DIContainer.shared.container.resolve(CartViewModel.self)!,
                        router: router
                    )
                case .signIn:
                    SignInView(
                        viewModel: DIContainer.shared.container.resolve(SignInViewModel.self)!,
                        router: router
                    )
                }
            }
            .sheet(item: $viewModel.selectedProduct, content: { product in
                ProductDetailsView(
                    product: product,
                    onAddToCart: {
                        guard viewModel.isLoggedIn else {
                            router.navigate(to: AppRoute.signIn)
                            return
                        }
                        
                        viewModel.addToCart(product)
                    }
                )
            })
            .onAppear {
                viewModel.initialize()
            }
        }
    }
    
    @ViewBuilder
    private func banner() -> some View {
        switch viewModel.productsState {
        case .loading:
            ShimmerView(height: 160)
                .padding(.horizontal, 16)
        case .success(_):
            if let mostRatedProduct = viewModel.mostRatedProduct {
                ProductBannerView(
                    product: mostRatedProduct,
                    onAddToCart: {
                        guard viewModel.isLoggedIn else {
                            router.navigate(to: AppRoute.signIn)
                            return
                        }
                        
                        viewModel.addToCart(mostRatedProduct)
                    }
                )
                .padding(.horizontal, 16)
            } else {
                EmptyView()
            }
        default:
            EmptyView()
        }
    }
    
    @ViewBuilder
    private func categories() -> some View {
        switch viewModel.categoriesState {
        case .loading:
            CategoriesShimmerView()
        case .success(let categories):
            VStack(alignment: .leading, spacing: 16) {
                Text("Categories")
                    .font(.system(.title3, design: .rounded))
                    .fontWeight(.semibold)
                    .padding(.horizontal, 16)
                ScrollView(.horizontal, showsIndicators: false) {
                    LazyHStack {
                        CategoryChipView(
                            name: "All",
                            isSelected: viewModel.selectedCategory == "All"
                        ) {
                            viewModel.selectedCategory = "All"
                            viewModel.filterProductsByCategory()
                        }
                        .padding(.leading, 16)
                        ForEach(categories, id: \.self) { category in
                            CategoryChipView(
                                name: category.firstLetterUppercased(),
                                isSelected: viewModel.selectedCategory == category
                            ) {
                                viewModel.selectedCategory = category
                                viewModel.filterProductsByCategory()
                            }
                            .padding(.trailing, category == categories.last ? 16 : 0)
                        }
                    }
                }
            }
        default:
            EmptyView()
        }
    }
    
    @ViewBuilder
    private func products() -> some View {
        switch viewModel.productsState {
        case .loading:
            ProductsShimmerView()
                .padding(.horizontal, 16)
        case .success(_):
            if !viewModel.filteredProducts.isEmpty {
                ScrollView(showsIndicators: false) {
                    LazyVGrid(columns: columns, spacing: 16) {
                        ForEach(viewModel.filteredProducts) { product in
                            ProductCardView(product: product) {
                                viewModel.selectedProduct = product
                            }
                        }
                    }
                    .padding(.horizontal, 16)
                }
            } else {
                EmptyStateView(
                    imageSystemName: "bag",
                    title: "No Products Found",
                    description: "We couldn't find any products in this category. Please try a different one."
                )
            }
        default:
            EmptyView()
        }
    }
}
