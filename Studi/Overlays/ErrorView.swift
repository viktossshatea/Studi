//
//  ErrorView.swift
//  Studi
//
//  Created by  Виктория on 30.01.2026.
//

import SwiftUI

struct ErrorView: View {
    let error: APIError
    let onDismiss: () -> Void
    
    var body: some View {
        ZStack {
            Color.secondaryElements.opacity(0.8)
                .ignoresSafeArea()
            
            VStack(spacing: 40) {
                Image(systemName: "multiply")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 90, height: 90)
                    .foregroundStyle(.restrict)
                
                Text(error.message)
                    .foregroundStyle(.text)
                    .font(.title2)
                    .frame(width: 250)
                    .multilineTextAlignment(.center)
                
                Button {
                    onDismiss()
                } label: {
                    Text("Dissmiss")
                        .frame(maxWidth: 200)
                        .frame(height: 50)
                }
                .buttonStyle(.borderedProminent)
                .tint(.restrict)
                .buttonBorderShape(.roundedRectangle(radius: 12))
            }
            .padding(.top, 40)
            .padding(.bottom)
            .background {
                RoundedRectangle(cornerRadius: 12)
                    .fill(.sheet)
            }
        }
    }
}

#Preview {
    ErrorView(error: .invalidURL) {
    }
}
