//
//  NavigationRouter.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 31/08/25.
//

import Foundation
import SwiftUI

@Observable
final class NavigationRouter {
    var path = NavigationPath()
    
    func navigate(to route: AppRoute) {
        path.append(route)
    }
    
    func goBack() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }
    
    func resetToRoot() {
        path = NavigationPath()
    }
}
