//
//  AccountView.swift
//  Studi
//
//  Created by  Виктория on 01.02.2026.
//

import SwiftUI

struct AccountView: View {
    @Binding var path: [Destination]
    
    var body: some View {
        ZStack {
            Color.launchBackground
                .ignoresSafeArea()
            VStack(spacing: 50) {
                Text("Account Page is developing")
                    .font(.largeTitle)
                    .foregroundStyle(.restrict)
                    .multilineTextAlignment(.center)
                
                Text("Return later <3")
                    .font(.largeTitle)
                    .foregroundStyle(.restrict)
            }
            .padding()
            BottomNavigationBarView(path: $path)
        }
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    @Previewable @State var path = [Destination]()
    AccountView(path: $path)
}
