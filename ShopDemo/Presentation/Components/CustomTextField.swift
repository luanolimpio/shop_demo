//
//  CustomTextField.swift
//  ShopDemo
//
//  Created by Luan Olimpio on 27/08/25.
//

import SwiftUI

struct CustomTextField: View {
    let hint: String
    let iconSystemName: String
    let keyboardType: UIKeyboardType
    let isSecure: Bool
    @Binding var value: String
    
    @State private var showPassword: Bool = false
    
    init(
        hint: String,
        iconSystemName: String,
        keyboardType: UIKeyboardType = .default,
        isSecure: Bool = false,
        value: Binding<String>
    ) {
        self.hint = hint
        self.iconSystemName = iconSystemName
        self.keyboardType = keyboardType
        self.isSecure = isSecure
        self._value = value
    }
    
    
    var body: some View {
        HStack {
            Image(systemName: iconSystemName)
                .font(.body)
                .foregroundStyle(.gray.opacity(0.6))
            if isSecure {
                if showPassword {
                    TextField(hint, text: $value)
                        .keyboardType(keyboardType)
                        .autocapitalization(.none)
                        .textInputAutocapitalization(.never)
                        .disableAutocorrection(true)
                        .font(.body)
                } else {
                    SecureField(hint, text: $value)
                        .keyboardType(keyboardType)
                        .textInputAutocapitalization(.never)
                        .disableAutocorrection(true)
                        .font(.body)
                }
                Image(systemName: showPassword ? "eye.slash" : "eye")
                    .font(.body)
                    .foregroundStyle(.gray.opacity(0.6))
                    .onTapGesture {
                        showPassword.toggle()
                    }
            } else {
                TextField(hint, text: $value)
                    .keyboardType(keyboardType)
                    .autocapitalization(.none)
                    .textInputAutocapitalization(.never)
                    .disableAutocorrection(true)
                    .font(.body)
            }
    
        }
        .padding(12)
        .overlay {
            RoundedRectangle(cornerRadius: 12)
                .stroke(.secondary, lineWidth: 0.2)
        }
    }
}

#Preview {
    CustomTextField(
        hint: "Enter your email",
        iconSystemName: "envelope",
        keyboardType: .emailAddress,
        value: .constant("")
    )
    .padding()
}
