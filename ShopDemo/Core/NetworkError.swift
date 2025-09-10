//
//  NetworkError.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 20/08/25.
//

import Foundation

enum NetworkError: Error {
    case badURL
    case noInternet
    case timeout
    case unknown
    
    var errorDescription: String {
        switch self {
        case .badURL:
            return "Invalid URL."
        case .noInternet:
            return "Please check your network connection."
        case .timeout:
            return "The request timed out."
        default:
            return "Something went wrong. Please try again."
        }
    }
}
