//
//  ProgressLineView.swift
//  Studi
//
//  Created by  Виктория on 31.01.2026.
//

import SwiftUI

struct ProgressLineView: View {
    let progress: CGFloat
    
    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                Capsule()
                    .fill(.restrict.opacity(0.1))
                    .frame(height: 5)
                
                Rectangle()
                    .fill(
                        LinearGradient(colors: [.restrict.opacity(0.2), .restrict], startPoint: .leading, endPoint: .trailing)
                    )
                    .frame(width: geo.size.width * progress, height: 5)
                    .clipShape(
                        .rect(
                            topLeadingRadius: 8,
                            bottomLeadingRadius: 8
                        )
                    )
                    
            }
        }
        .frame(height: 5)
    }
}

#Preview {
    ProgressLineView(progress: 0.7)
}
