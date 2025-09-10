//
//  SignInView.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 22/08/25.
//

import SwiftUI

struct SignInView: View {
    @Bindable var viewModel: SignInViewModel
    @Bindable var router: NavigationRouter
    
    var body: some View {
        ZStack {
            VStack(alignment: .leading) {
                Text("Sign In")
                    .font(.system(.title2, design: .rounded))
                    .fontWeight(.semibold)
                    .padding(.bottom, 4)
                Text("Welcome back you've been missed")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .padding(.bottom, 16)
                Text("Username")
                    .font(.body)
                CustomTextField(
                    hint: "Enter your username",
                    iconSystemName: "person",
                    value: $viewModel.username
                )
                .padding(.bottom, 16)
                Text("Password")
                    .font(.body)
                CustomTextField(
                    hint: "Enter your password",
                    iconSystemName: "lock",
                    isSecure: true,
                    value: $viewModel.password
                )
                .padding(.bottom, 16)
                PrimaryButton(text: "Sign In", maxWidth: .infinity) {
                    viewModel.signIn()
                }
                .padding(.bottom, 16)

                Spacer()
            }
            .padding(16)
            
            if viewModel.isLoading {
                LoadingView()
            }
        }
        .navigationBarBackButtonHidden(true)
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
        .alert("Error", isPresented: $viewModel.showAlert, actions: {
            Button("OK", role: .cancel) {}
        }, message: {
            Text(viewModel.alertMessage)
        })
        .onChange(of: viewModel.isSignedIn) { _, newValue in
            if newValue {
                router.goBack()
            }
        }
    }
}
