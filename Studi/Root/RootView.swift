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

    var body: some View {
        ZStack {
            switch vm.path.last {
            case .onBoarding: OnBoardingView(path: $vm.path)
            case .logIn: LogInView(path: $vm.path)
            case .signUp: SignUpView(path: $vm.path)
            case .forgotPassword: ForgotPasswordView(path: $vm.path)
            case .home: HomeView(path: $vm.path)
            case .courses: CoursesView(path: $vm.path)
            case .search: SearchView(path: $vm.path)
            case .messages: MessagesView(path: $vm.path)
            case .account: AccountView(path: $vm.path)
            default: EmptyView(path: $vm.path)
            }
        }
        .onAppear {
            vm.checkUsersAuthorization(path: &vm.path)
        }
    }
}

#Preview {
    RootView()
}
