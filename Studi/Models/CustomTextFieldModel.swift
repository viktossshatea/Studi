//
//  CustomTextFieldModel.swift
//  Studi
//
//  Created by  Виктория on 28.01.2026.
//

import Foundation
import SwiftUI

struct CustomTextField: View {
    let placeholder: LocalizedStringKey
    @Binding var text: String
    @State var isSecure = false
    @State var showPassword = false
    
    var body: some View {
        if isSecure {
            ZStack(alignment: .leading) {
                if text.isEmpty {
                    Text(placeholder)
                        .tint(.secondaryText.opacity(0.5))
                        .foregroundStyle(.secondaryText.opacity(0.5))
                        .padding()
                }
                
                if showPassword {
                    TextField("", text: $text)
                        .tint(.text)
                        .foregroundStyle(.text)
                        .padding()
                } else {
                    SecureField("", text: $text)
                        .tint(.text)
                        .foregroundStyle(.text)
                        .padding()
                }
                
                HStack {
                    Spacer()
                    withAnimation {
                        Button {
                            showPassword.toggle()
                        } label: {
                            Image(systemName: showPassword ? "eye.slash" : "eye")
                                .foregroundStyle(.secondaryText)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding()
            }
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(.secondaryText)
            )
            
        } else {
            
            ZStack(alignment: .leading) {
                if text.isEmpty {
                    Text(placeholder)
                        .tint(.secondaryText.opacity(0.5))
                        .foregroundStyle(.secondaryText.opacity(0.5))
                        .padding()
                }
                
                TextField("", text: $text)
                    .tint(.text)
                    .foregroundStyle(.text)
                    .padding()
            }
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(.secondaryText)
            )
        }
        
    }
}

#Preview {
    CustomTextField(placeholder: "Email", text: .constant(""))
}
