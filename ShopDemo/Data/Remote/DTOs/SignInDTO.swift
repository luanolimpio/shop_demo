//
//  SignInDTO.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 21/08/25.
//

import Foundation

struct SignInRequestDTO: Encodable {
    let username: String
    let password: String
}

struct SignInResponseDTO: Decodable {
    let token: String
}
