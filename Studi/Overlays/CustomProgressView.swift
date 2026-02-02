//
//  CustomProgressView.swift
//  Studi
//
//  Created by  Виктория on 01.02.2026.
//

import SwiftUI

struct CustomProgressView: View {
    @Environment(\.colorScheme) var colorScheme
    let progress: CGFloat
    
    var body: some View {
        ZStack {
            Circle()
                .stroke(colorScheme == .dark ? .white : .secondaryElements,
                        style: StrokeStyle(
                            lineWidth: 5,
                            lineCap: .round))
                .rotationEffect(.degrees(-90))
                .frame(width: 20)
            
            
            Circle()
                .trim(from: 0, to: progress)
                .stroke(
                    AngularGradient(colors: [.restrict.opacity(0.1), .restrict.opacity(0.8), .restrict.opacity(0.9), .restrict],
                                    center: .center,
                                    startAngle: .degrees(0),
                                    endAngle: .degrees(360 * progress)),
                    style: StrokeStyle(lineWidth: 5, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))
                .frame(width: 20)
        }
    }
}

#Preview {
    CustomProgressView(progress: 0.8)
}
