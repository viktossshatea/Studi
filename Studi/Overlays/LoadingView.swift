//
//  LoadingView.swift
//  Studi
//
//  Created by  Виктория on 30.01.2026.
//

import SwiftUI

struct LoadingView: View {
    @State private var isAnimating = false
    
    var body: some View {
        ZStack {
            Color.secondaryElements.opacity(0.8)
                .ignoresSafeArea()
            
            VStack(spacing: 50) {
                Circle()
                    .stroke(AngularGradient(
                        gradient: Gradient(colors: [.accent.opacity(0.2), .accent, .accent.opacity(0.5)]), center: .center),
                            style: StrokeStyle(
                                lineWidth: 10,
                                lineCap: .round
                            )
                    )
                    .frame(width: 60, height: 60)
                    .rotationEffect(.degrees(isAnimating ? 0 : 360))
                    .animation(.linear(duration: 1.5).repeatForever(autoreverses: false), value: isAnimating)
                    .onAppear {
                        isAnimating = true
                    }
                
                Text("Loading...")
                    .foregroundStyle(.text)
                    .font(.title2)
                    .frame(width: 250)
                    .multilineTextAlignment(.center)
            }
            .padding(.vertical, 50)
            .background {
                RoundedRectangle(cornerRadius: 12)
                    .fill(.sheet)
            }
        }
    }
}

#Preview {
    LoadingView()
}
