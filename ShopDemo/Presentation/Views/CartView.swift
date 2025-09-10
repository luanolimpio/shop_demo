//
//  CartView.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 06/09/25.
//

import SwiftUI

struct CartView: View {
    let cart: Cart?
    @Bindable var viewModel: CartViewModel
    @Bindable var router: NavigationRouter
    
    var body: some View {
        Group {
            if viewModel.isLoading {
                CartShimmerView()
                    .padding(16)
            } else if viewModel.items.isEmpty {
                EmptyStateView(
                    imageSystemName: "cart",
                    title: "Your cart is empty",
                    description: "Add products to start shopping!"
                )
            } else {
                VStack {
                    List {
                        ForEach(viewModel.items) { item in
                            CartItemCardView(
                                item: item,
                                onIncrease: {
                                    viewModel.increaseQuantity(cart: cart!, item: item)
                                },
                                onDecrease: {
                                    viewModel.decreaseQuantity(cart: cart!, item: item)
                                }
                            )
                            .padding(.bottom, 16)
                            .swipeActions(edge: .trailing) {
                                Button(role: .destructive, action: {
                                    viewModel.removeItem(cart: cart!, item: item)
                                }) {
                                    Label("Delete", systemImage: "trash")
                                }
                            }
                            .listRowBackground(Color.clear)
                            .listRowInsets(EdgeInsets())
                            .listRowSeparator(.hidden)
                            .contentShape(Rectangle())
                        }
                    }
                    .listStyle(.plain)

                    HStack {
                        Text("Total:")
                            .font(.title3)
                            .fontWeight(.regular)
                        Spacer()
                        Text(viewModel.totalValue.toCurrency)
                            .font(.title3)
                            .fontWeight(.semibold)
                    }
                    
                    Divider()
                    
                    PrimaryButton(text: "Checkout", maxWidth: .infinity) {
                        
                    }
                    .padding(.top, 12)
                }
                .padding(16)
            }
        }
        .navigationTitle("My cart")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                if !viewModel.items.isEmpty {
                    Button {
                        viewModel.clearCart(cart!)
                    } label: {
                        Image(systemName: "trash")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 22, height: 22)
                            .foregroundColor(.black)
                    }
                }
            }
        }
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button(action: {
                    if !viewModel.isLoading {
                        router.goBack()
                    }
                }) {
                    HStack {
                        Image(systemName: "chevron.left")
                        Text("Back")
                    }
                }
            }
        }
        .onAppear {
            if let cart = cart {
                viewModel.getProducts(for: cart)
            }
        }
        .alert("Error", isPresented: $viewModel.showAlert, actions: {
            Button("OK", role: .cancel) {}
        }, message: {
            Text(viewModel.alertMessage)
        })
    }
}
