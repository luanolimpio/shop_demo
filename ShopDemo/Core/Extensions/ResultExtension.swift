//
//  ResultExtension.swift
//  OtakuMix
//
//  Created by Luan Olimpio on 04/08/25.
//

import Foundation

extension Result {
    func handle(success: (Success) -> Void, failure: (Failure) -> Void) {
        switch self {
        case .success(let value):
            success(value)
        case .failure(let error):
            failure(error)
        }
    }
}
