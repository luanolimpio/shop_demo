//
//  DoubleExtension.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 02/09/25.
//

import Foundation

extension Double {
    var toCurrency: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.locale = Locale(identifier: "en_US")
        
        return formatter.string(from: NSNumber(value: self)) ?? "$0.00"
    }
}
