//
//  EmptyView.swift
//  Studi
//
//  Created by  Виктория on 31.01.2026.
//

import SwiftUI

struct EmptyView: View {
    @Binding var path: [Destination]
    
    var body: some View {
        ZStack {
            Color.launchBackground
                .ignoresSafeArea()
            Text("Return later <3")
                .font(.largeTitle)
                .foregroundStyle(.restrict)
            BottomNavigationBarView(path: $path)
        }
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    @Previewable @State var path = [Destination]()
    EmptyView(path: $path)
}
