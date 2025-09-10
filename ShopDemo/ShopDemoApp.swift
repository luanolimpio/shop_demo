//
//  ShopDemoApp.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 20/08/25.
//

import SwiftUI

@main
struct ShopDemoApp: App {
    var body: some Scene {
        WindowGroup {
            MainView(
                viewModel: DIContainer.shared.container.resolve(MainViewModel.self)!,
                router: DIContainer.shared.container.resolve(NavigationRouter.self)!
            )
        }
    }
}
