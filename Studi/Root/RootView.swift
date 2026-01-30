//
//  RootView.swift
//  Studi
//
//  Created by  Виктория on 27.01.2026.
//

import SwiftUI
import Combine

struct RootView: View {
    @StateObject var vm = RootViewModel()
    @EnvironmentObject var onBoardingVM: OnBoardingViewModel
    @State var path = NavigationPath()

    var body: some View {
        NavigationStack(path: $path) {
            OnBoardingView(path: $path)
                .environmentObject(onBoardingVM)
                .navigationDestination(for: Destination.self) { destination in
                    switch destination {
                    case .logIn: LogInView(path: $path)
                    case .signUp: SignUpView(path: $path)
                    case .forgotPassword: ForgotPasswordView(path: $path)
                    }
                }
        }
    }
}

#Preview {
    RootView()
        .environmentObject(OnBoardingViewModel())
}
